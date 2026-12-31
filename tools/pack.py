"""The finished programs of a lesson for the two boards, in one zip file to download.

    python3 tools/pack.py lessons/B03-first-flash      makes programs/B03-first-flash.zip
    python3 tools/pack.py --page programs build-12     writes the text of the download page

Takes what tools/build_lesson.py has built (build-lessons/). GitHub does both after a change and puts the
files up for download (.github/workflows/build.yml). In a zip file, for each program: the .bin and, for the
NUCLEO-F401RE, the .hex, which go onto the board, and the .elf for a debugger. A program with MCUboot is
more than one file in its build; here they are joined into one. README.txt says how to put them on a board,
and the folder licences has the licences of everything that is in them.

A program that would not start is not packed: each one for the ESP32 has to start in Espressif's emulator,
and each one for the NUCLEO-F401RE has to begin as that chip wants it (it has no emulator here).
"""

import io
import json
import os
import re
import socket
import subprocess
import sys
import tempfile
import time
import tomllib
import zipfile
from pathlib import Path

HOME = "https://github.com/West-Wind-Lab/course"
NUCLEO, ESP32 = "nucleo_f401re", "esp32_devkitc/esp32/procpu"
BOARDS = {NUCLEO: "NUCLEO-F401RE", ESP32: "ESP32-DevKitC"}
FLASH, RAM = range(0x08000000, 0x08080000), range(0x20000000, 0x20018001)  # the STM32F401RE's
START = 0x1000  # in the ESP32's flash: where the chip looks for its first program
ALIVE = re.compile(rb"Booting Zephyr OS|\[\d\d:\d\d:\d\d\.\d{3},\d{3}\] |uart:~\$ ")  # its greeting, a line of its log, its shell
BUILT, OUT = Path("build-lessons"), Path("programs")

TEXT = """{title}
The finished programs, ready for your board

They are built from the code of this lesson{commit}, with Zephyr 4.5.0. What each one does, and
what it needs besides the board, is in the README there:
{home}/tree/main/lessons/{lesson}

A program takes the place of the one that is on your board now.
"""
ON_NUCLEO = """

NUCLEO-F401RE: {names}

  Copy the .bin file of a program onto the small USB drive that the board shows. Or open its
  .hex file in STM32CubeProgrammer, connect, and download it:
  https://www.st.com/en/development-tools/stm32cubeprog.html
"""
ON_ESP32 = """

ESP32-DevKitC: {names}

  The .bin file of a program goes to the address 0x1000 of the flash. With esptool (your port
  instead of COM3, on Linux /dev/ttyUSB0):

    pip install esptool
    esptool --port COM3 write-flash 0x1000 ESP32-DevKitC/{first}.bin

  Or without installing anything, in Chrome or Edge: https://espressif.github.io/esptool-js/
  Connect, write 0x1000 as the flash address, choose the .bin file, and program it.
"""
AFTER = """

What a program prints comes through the same cable: open the board's port in a serial terminal,
with 115200 baud. The .elf files are the same programs with the names of their functions and
variables, for a debugger (GDB).
"""
OWN_WIFI = """
Not here: {names}. The name and the password of your Wi-Fi are built into
it, so you have to build it yourself. The lesson's README says how.
"""
LICENCES = """
The folder licences has the licences of Zephyr and of all other code in these programs.
"""

PAGE = """Every lesson's programs, finished, for a NUCLEO-F401RE and an ESP32-DevKitC: nothing to install and nothing to
build. Download the zip file of a lesson and open its `README.txt`: it says how to put a program on your board.
In each file are the `.bin`, the `.hex` (for the Nucleo) and the `.elf` of every program.

| Lesson | NUCLEO-F401RE | ESP32-DevKitC |
|---|---|---|
{rows}

GitHub built them from the code in this repository. The simulator's programs are not among them, nor are those
with the name and the password of your Wi-Fi in them: the README of each lesson says how to build these.
"""


def programs(lesson: Path) -> tuple[list[tuple[str, str, Path]], list[str]]:
    """From the lesson's firmware.toml: (board, name, build folder) of each program for a board, and the
    names of those that somebody's own Wi-Fi is built into."""
    found, own = [], []
    for build in tomllib.loads((lesson / "firmware.toml").read_text()).get("build", []):
        if build["board"] not in BOARDS:
            continue
        folder = build.get("name") or f"{build['app']}-{build['board'].replace('/', '_')}"
        name = re.sub(r"-(nucleo|esp32)\w*$", "", folder)
        if any("wifi.conf" in a for a in build.get("args", [])):
            own.append(f"{name} for the {BOARDS[build['board']]}")
        else:
            found.append((build["board"], name, BUILT / lesson.name / folder))
    return found, own


def images(build: Path) -> list[tuple[str, dict[str, Path], int]]:
    """What a build puts on the board, in this order: (its name, its files, its address in the ESP32's
    flash), as west flash itself reads it. One, or with MCUboot several."""
    import yaml  # is in the image; the text of the page is written without it
    plan = build / "domains.yaml"
    parts = []
    for name in yaml.safe_load(plan.read_text())["flash_order"] if plan.exists() else [""]:
        made = build / name / "zephyr"
        about = yaml.safe_load((made / "runners.yaml").read_text())
        files = {kind: made / about["config"][f"{kind}_file"] for kind in ("elf", "hex", "bin")
                 if f"{kind}_file" in about["config"]}
        at = [int(a.partition("=")[2], 0) for a in about["args"].get("esp32", []) if a.startswith("--esp-app-address=")]
        parts.append((name, files, at[0] if at else 0))
    return parts


def for_esp32(parts: list[tuple[int, bytes]]) -> bytes:
    """One file for the address 0x1000: each part at its place, and the 0xff of empty flash between them."""
    whole = bytearray()
    for at, data in sorted(parts):
        gap = at - START - len(whole)
        if gap < 0:
            raise SystemExit(f"pack: two parts at one place, near {at:#x}")
        whole += b"\xff" * gap + data
    if whole[:1] != b"\xe9":  # what every program for this chip begins with
        raise SystemExit("pack: the ESP32 would not start this")
    return bytes(whole)


def floats_on(door: Path) -> None:
    """Switch the emulated chip's floating-point unit on, through QEMU's door for debuggers, and let the chip go.
    A real one starts with it on: Zephyr 4.5 has no line that does it, and its Wi-Fi library calculates with it."""
    with socket.socket(socket.AF_UNIX) as line:
        line.settimeout(20)
        for wait in range(200):
            try:
                line.connect(str(door))
                break
            except (FileNotFoundError, ConnectionRefusedError):  # QEMU has not opened it yet
                time.sleep(0.1)
        for text in (b"P89=ff000000", b"D"):  # register 137, CPENABLE: all on. Then go on, without a debugger
            line.sendall(b"$%b#%02x" % (text, sum(text) % 256))
            answer = b""
            while b"#" not in answer:
                answer += line.recv(100) or b"#"
            if b"OK" not in answer:
                raise SystemExit("pack: the emulator did not switch the floating-point unit on")


def starts(image: bytes) -> bool:
    """Does Zephyr start from this file, written to 0x1000 of an emulated ESP32's empty flash? It has a minute."""
    with tempfile.TemporaryDirectory() as folder:
        flash, chip, port, door = (Path(folder) / name for name in ("flash", "chip", "port", "door"))
        flash.write_bytes((b"\xff" * START + image).ljust(4 << 20, b"\xff"))
        about = bytearray(124)
        about[13], about[22] = 0x80, 0x10  # a chip of revision 3, as in Zephyr's cmake/emu/espressif_qemu/efuse.cmake
        chip.write_bytes(about)
        board = subprocess.Popen(
            [f"{os.environ['ESPRESSIF_QEMU_PATH']}/qemu-system-xtensa", "-nographic", "-machine", "esp32", "-monitor", "none",
             "-drive", f"file={flash},if=mtd,format=raw", "-drive", f"file={chip},if=none,format=raw,id=efuse",
             "-global", "driver=nvram.esp32.efuse,property=drive,value=efuse", "-serial", f"file:{port}",
             "-S", "-gdb", f"unix:{door},server=on,wait=off"],
            stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        try:
            floats_on(door)
            for _ in range(300):
                if port.exists() and ALIVE.search(port.read_bytes()):
                    return True
                if board.poll() is not None:
                    return False
                time.sleep(0.2)
            return False
        finally:
            board.kill()
            board.wait()


def for_nucleo(files: list[Path]) -> tuple[str, bytes]:
    """The .hex and the .bin of a program, from the .hex files of its parts. The board's USB drive takes only a
    program that begins with a place in the RAM and one in the flash (ST's release note RN0093)."""
    from intelhex import IntelHex
    whole = IntelHex()
    for file in files:
        whole.merge(IntelHex(str(file)), overlap="error")
    if whole.minaddr() != FLASH.start or whole.maxaddr() not in FLASH:
        raise SystemExit(f"pack: {files[0]}: not in the flash: {whole.minaddr():#x} to {whole.maxaddr():#x}")
    image = whole.tobinstr()  # 0xff between the parts
    stack, reset = (int.from_bytes(image[k:k + 4], "little") for k in (0, 4))
    if stack not in RAM or reset not in FLASH:
        raise SystemExit(f"pack: {files[0]}: the board would not start this ({stack:#x}, {reset:#x})")
    if len(files) == 1:  # as Zephyr wrote it
        return files[0].read_text(), image
    text = io.StringIO()
    whole.write_hex_file(text)
    return text.getvalue(), image


def licences(builds: list[Path]) -> dict[str, str]:
    """What is in these programs, and under which licence: the licence texts of Zephyr, of each of its
    modules and of the C library, and a list of the source files."""
    root = Path(os.environ["ZEPHYR_BASE"]).parent
    folders, sources, tools = set(), set(), set()
    for build in builds:
        for entry in json.loads((build / "compile_commands.json").read_text()):
            tools.add(Path(entry["command"].split()[0]).parent.parent)
            sources.add(Path(os.path.normpath(entry["file"])))
            folders.update(Path(os.path.normpath(p)) for p in re.findall(r"(?:-I|-isystem )(/\S+)", entry["command"]))
    modules = {next((p for p in (f, *f.parents) if (p / "zephyr" / "module.yml").exists() or p == root / "zephyr"), None)
               for f in folders | {s.parent for s in sources} if f.is_relative_to(root)} - {None}
    texts = {}
    for name, folder in [("course", Path()), *((m.name, m) for m in modules), *(("picolibc", t / "share/licenses/picolibc") for t in tools)]:
        for file in [*folder.glob("*"), *folder.glob("zephyr/blobs/license.txt")]:
            if file.is_file() and re.match(r"LICEN[CS]E|COPYING(?!\.GPL)|COPYRIGHTS|NOTICE", file.name, re.I):
                texts[f"{name}/{'blobs-' if 'blobs' in file.parts else ''}{file.name}"] = file.read_text(errors="replace")
    rows = []
    for file in sorted(s for s in sources if s.is_relative_to(root) and s.exists()):
        head = file.read_text(errors="replace")[:4000]
        licence = re.search(r"SPDX-License-Identifier:\s*(.+?)\s*(?:\*/)?$", head, flags=re.M)
        owner = re.search(r"SPDX-FileCopyrightText:\s*(.+?)\s*(?:\*/)?$", head, flags=re.M) or re.search(
            r"((?:Copyright|\(c\)) .+?)\s*(?:\*/)?$", head, flags=re.M | re.I)
        rows.append(f"{file.relative_to(root)}\n    {licence[1] if licence else 'see the licence of its module'}; "
                    f"{owner[1] if owner else 'no name in the file'}\n")
    texts["SOURCES.txt"] = "The source files of these programs, besides the lesson's own:\n\n" + "".join(rows)
    return texts


def pack(lesson: Path) -> None:
    """programs/<lesson>.zip, if the lesson has a program for a board."""
    found, own = programs(lesson)
    if not found:
        print(f"   {lesson.name}: no program to download")
        return
    title = (lesson / "README.md").read_text().splitlines()[0].lstrip("# ")
    commit = os.environ.get("GITHUB_SHA", "")[:7]
    text = TEXT.format(title=title, commit=f" (commit {commit})" if commit else "", home=HOME, lesson=lesson.name)
    files: dict[str, bytes | str] = {}
    builds = []
    for board, name, build in found:
        parts = images(build)
        if board == NUCLEO:
            files[f"{BOARDS[board]}/{name}.hex"], files[f"{BOARDS[board]}/{name}.bin"] = for_nucleo([p["hex"] for _, p, _ in parts])
        else:
            image = files[f"{BOARDS[board]}/{name}.bin"] = for_esp32([(at, p["bin"].read_bytes()) for _, p, at in parts])
            if "ESPRESSIF_QEMU_PATH" in os.environ and not starts(image):
                raise SystemExit(f"pack: {lesson.name}: {name} does not start on an emulated ESP32")
        for part, made, _ in parts:  # the program's own .elf has its name, MCUboot's has "-mcuboot" after it
            more = f"-{part}" if part and part != build_app(lesson, build) else ""
            files[f"{BOARDS[board]}/{name}{more}.elf"] = made["elf"].read_bytes()
            builds.append(build / part)
    for board, how in ((NUCLEO, ON_NUCLEO), (ESP32, ON_ESP32)):
        names = [name for b, name, _ in found if b == board]
        if names:
            text += how.format(names=", ".join(names), first=names[0])
    text += AFTER + (OWN_WIFI.format(names=" and ".join(own)) if own else "") + LICENCES
    OUT.mkdir(exist_ok=True)
    with zipfile.ZipFile(OUT / f"{lesson.name}.zip", "w", zipfile.ZIP_DEFLATED, compresslevel=9) as out:
        out.writestr("README.txt", text)
        for name, data in files.items():
            out.writestr(name, data)
        for name, data in licences(builds).items():
            out.writestr(f"licences/{name}", data)
    size = (OUT / f"{lesson.name}.zip").stat().st_size
    print(f"   {OUT}/{lesson.name}.zip: {len(found)} program{'s' * (len(found) > 1)} for the boards, {size / 1e6:.1f} MB")


def build_app(lesson: Path, build: Path) -> str:
    """The name of the program itself among the parts of a build with MCUboot: its folder's name."""
    for b in tomllib.loads((lesson / "firmware.toml").read_text())["build"]:
        if build.name in (b.get("name"), f"{b['app']}-{b['board'].replace('/', '_')}"):
            return Path(b["app"]).name
    return ""


def page(folder: Path, tag: str) -> str:
    """The text beside the downloads: a row for each zip file in `folder`, in the course's order."""
    rows = []
    for file in sorted(folder.glob("*.zip"), key=lambda f: ("BIA".index(f.name[0]), f.name)):
        with zipfile.ZipFile(file) as inside:
            title = inside.read("README.txt").decode().partition("\n")[0]
            there = {board: sorted(Path(n).stem for n in inside.namelist() if re.fullmatch(rf"{board}/.+\.bin", n))
                     for board in BOARDS.values()}
        rows.append(f"| [{title}]({HOME}/releases/download/{tag}/{file.name}) | "
                    + " | ".join(", ".join(names) or "-" for names in there.values()) + " |")
    return PAGE.format(rows="\n".join(rows))


def main() -> int:
    if len(sys.argv) == 4 and sys.argv[1] == "--page":
        print(page(Path(sys.argv[2]), sys.argv[3]))
    elif len(sys.argv) == 2 and (Path(sys.argv[1]) / "firmware.toml").exists():
        pack(Path(sys.argv[1]))
    else:
        print(__doc__)
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
