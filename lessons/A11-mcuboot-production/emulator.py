"""An emulated ESP32 and its serial port, for capture.sh (lesson A11).

    emulator.py FLASH_IMAGE EFUSE_IMAGE LOG_DIR STEP...

Espressif's QEMU runs on a copy of FLASH_IMAGE and writes to it, so an update
is still there after "off". QEMU's serial port goes through a pseudo terminal
made here: what the board prints is kept, and smpmgr opens the terminal like
a USB port. The steps, in order:

    wait:TEXT       until the board has printed TEXT (at most 10 minutes)
    save:NAME       what it printed since the last save, in LOG_DIR/NAME.log
    smp:NAME:ARGS   smpmgr ARGS, its output in LOG_DIR/NAME.log
    send:ARGS       smpmgr ARGS, without waiting for its end
    off             the power off, and on again
    cut:NAME:IMAGE:N,N...   while the bootloader swaps IMAGE into slot 0,
                    the power off when N of the blocks that differ (4 KB
                    each) are new, and on again; for each N. Written to
                    LOG_DIR/NAME.log
"""

import os
import pty
import re
import shutil
import socket
import subprocess
import sys
import termios
import threading
import time
import tty

QEMU = os.environ["ESPRESSIF_QEMU_PATH"] + "/qemu-system-xtensa"
PORT = 5555
# smpmgr gives up when the answer to the first piece of a new program takes more
# than 40 s. The board reads its whole second slot before it answers, and an
# emulated one may need longer than that. This is smpmgr with more patience:
SMPMGR = [sys.executable, "-c", """
from functools import partialmethod
from smpclient import SMPClient
from smpmgr.main import app
SMPClient.upload = partialmethod(SMPClient.upload, first_timeout_s=900.0)
app()
"""]


class Board:
    def __init__(self, flash: str, efuse: str):
        self.flash, self.efuse = flash, efuse
        self.printed = bytearray()
        self.master, self.slave = pty.openpty()
        tty.setraw(self.slave)
        self.tty = os.ttyname(self.slave)
        self.link: socket.socket | None = None
        threading.Thread(target=self.to_board, daemon=True).start()
        self.on()

    def on(self) -> None:
        self.qemu = subprocess.Popen(
            [QEMU, "-nographic", "-machine", "esp32", "-monitor", "none",
             "-drive", f"file={self.flash},if=mtd,format=raw",
             "-drive", f"file={self.efuse},if=none,format=raw,id=efuse",
             "-global", "driver=nvram.esp32.efuse,property=drive,value=efuse",
             "-serial", f"tcp:127.0.0.1:{PORT},server=on,wait=on"],
            stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        for _ in range(100):
            try:
                self.link = socket.create_connection(("127.0.0.1", PORT))
                break
            except OSError:
                time.sleep(0.1)
        else:
            sys.exit("the emulator did not start")
        threading.Thread(target=self.from_board, args=(self.link,), daemon=True).start()

    def off(self) -> None:
        self.qemu.terminate()
        self.qemu.wait()

    def to_board(self) -> None:
        while True:
            data = os.read(self.master, 4096)
            try:
                if self.link:
                    self.link.sendall(data)
            except OSError:
                pass

    def from_board(self, link: socket.socket) -> None:
        while True:
            try:
                data = link.recv(4096)
            except OSError:
                return
            if not data:
                return
            self.printed += data
            os.write(self.master, data)

    def text(self) -> str:
        """What it printed, without MCUmgr's own lines (they start with a
        control character)."""
        lines = self.printed.decode(errors="replace").replace("\r", "").split("\n")
        return "\n".join(t for t in lines if t and t[0] not in "\x04\x06") + "\n"

    def wait(self, text: str) -> None:
        end = time.time() + 600
        while text not in self.text():
            if time.time() > end:
                sys.exit(f"the board did not print {text!r}:\n{self.text()[-2000:]}")
            time.sleep(0.2)
        time.sleep(1.0)  # the rest of its lines

    def smp(self, args: list[str]) -> str:
        termios.tcflush(self.slave, termios.TCIFLUSH)
        started = time.time()
        done = subprocess.run([*SMPMGR, "--port", self.tty, "--timeout", "120", *args],
                              capture_output=True, text=True, timeout=3600,
                              env={**os.environ, "COLUMNS": "100", "TERM": "dumb", "NO_COLOR": "1"})
        out = re.sub(r"\x1b\[[0-9;?]*[a-zA-Z]", "", done.stdout + done.stderr)
        out = "\n".join(t.split("\r")[-1].rstrip() for t in out.replace("\r\n", "\n").split("\n"))
        if done.returncode:
            sys.exit(f"smpmgr {' '.join(args)}: exit {done.returncode}\n{out[-2000:]}")
        print(f"   smpmgr {args[0]} {args[1].split('/')[-1]}: {time.time() - started:.0f} s")
        return out


SLOT0, BLOCK = 0x20000, 4096


def cuts(board: Board, image: str, after: list[int]) -> str:
    """Kills the emulator in the middle of the swap, again and again. Only the
    blocks count that are different in the two versions."""
    def flash(blocks: int) -> list[bytes]:
        with open(board.flash, "rb") as f:
            f.seek(SLOT0)
            return [f.read(BLOCK) for _ in range(blocks)]

    data = open(image, "rb").read()
    data += b"\xff" * (-len(data) % BLOCK)
    new = [data[i:i + BLOCK] for i in range(0, len(data), BLOCK)]
    old = flash(len(new))
    changed = [i for i, (a, b) in enumerate(zip(old, new)) if a != b]

    def copied() -> int:
        now = flash(len(new))
        return sum(now[i] == new[i] for i in changed)

    lines = [f"{len(changed)} of {len(new)} blocks are different in the new version"]
    for n in after:
        end = time.time() + 3600
        while (now := copied()) < n:
            if time.time() > end:
                sys.exit(f"the swap stopped at {now} of {len(changed)}:\n{board.text()[-600:]}")
            time.sleep(0.001)
        board.qemu.kill()
        board.qemu.wait()
        lines.append(f"power off: {copied()} of {len(changed)} new")
        board.printed.clear()
        board.on()
    return "\n".join(lines) + "\n"


def main() -> None:
    flash, efuse, logs, *steps = sys.argv[1:]
    copy = "/tmp/board-flash.bin"
    shutil.copyfile(flash, copy)
    board = Board(copy, efuse)
    try:
        for step in steps:
            what, _, rest = step.partition(":")
            if what == "wait":
                board.wait(rest)
            elif what == "save":
                with open(f"{logs}/{rest}.log", "w") as f:
                    f.write(board.text())
                board.printed.clear()
            elif what == "send":  # as smp, but do not wait for the end
                args = rest.split()
                termios.tcflush(board.slave, termios.TCIFLUSH)
                subprocess.Popen([*SMPMGR, "--port", board.tty, "--timeout", "120", *args],
                                 stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            elif what == "smp":
                name, _, args = rest.partition(":")
                text = board.smp(args.split())
                with open(f"{logs}/{name}.log", "w") as f:
                    f.write(text)
            elif what == "cut":
                name, image, after = rest.split(":")
                text = cuts(board, image, [int(n) for n in after.split(",")])
                with open(f"{logs}/{name}.log", "w") as f:
                    f.write(text)
            elif what == "off":
                board.off()
                board.on()
            else:
                sys.exit(f"unknown step {step!r}")
    finally:
        board.off()


main()
