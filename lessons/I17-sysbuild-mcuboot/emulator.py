"""An emulated ESP32 and its serial port, for capture.sh (lesson I17).

    emulator.py FLASH_IMAGE EFUSE_IMAGE LOG_DIR STEP...

Espressif's QEMU runs on a copy of FLASH_IMAGE and writes to it, so an update
is still there after "off". QEMU's serial port goes through a pseudo terminal
made here: what the board prints is kept, and smpmgr opens the terminal like
a USB port. The steps, in order:

    wait:TEXT       until the board has printed TEXT (at most 10 minutes)
    save:NAME       what it printed since the last save, in LOG_DIR/NAME.log
    smp:NAME:ARGS   smpmgr ARGS, its output in LOG_DIR/NAME.log
    off             the power off, and on again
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
            elif what == "smp":
                name, _, args = rest.partition(":")
                text = board.smp(args.split())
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
