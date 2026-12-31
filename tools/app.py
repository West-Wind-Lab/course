"""Build, run or flash the program that a file belongs to: what VS Code's tasks do (.vscode/tasks.json).

    python3 tools/app.py build BOARD FILE     builds it, in the folder build
    python3 tools/app.py run BOARD FILE       runs what was built, if BOARD is a simulated one
    python3 tools/app.py flash BOARD FILE     puts what was built on the board

for example: python3 tools/app.py build native_sim lessons/B02-install-zephyr/hello_world/src/main.c
The options of a lesson's program come from the lesson's firmware.toml. Every command is written out, so that you
can type it yourself.
"""

import os
import shlex
import subprocess
import sys
import tomllib
from pathlib import Path

SIMULATOR, SIMULATED = "native_sim", ("native_sim", "qemu_", "mps2")
STOPS = "This board is emulated: Ctrl+A, then X, stops it."
BUILT = """It is built. To put it on the board: Terminal > Run Task... > Flash."""
NO_PORT = """There is no board to be seen from here. On Linux, .devcontainer/devcontainer.json has a line that gives your
ports to the container. On Windows and Mac, flash from your own system: README.md, "Put a program on a board"."""
NO_BOARD = """The {name} is not to be seen. Is it plugged in, with a cable that carries data? Some only charge."""
LOCKED = """The board is there, but this container may not write to {port}. README.md, "Everything in VS Code",
says what to do on a Linux computer, once."""
DEV, USB = Path("/dev"), Path("/sys/bus/usb/devices")


def program(file: Path) -> Path | None:
    """The folder of the program that `file` belongs to: the first one above it whose CMakeLists.txt asks for Zephyr."""
    for folder in file.parents:
        make = folder / "CMakeLists.txt"
        if make.exists() and "find_package(Zephyr" in make.read_text():
            return folder
    return None


def listed(app: Path) -> list[dict]:
    """The entries for this program in the firmware.toml of its lesson; none for a program of your own."""
    for folder in app.parents:
        spec = folder / "firmware.toml"
        if spec.exists():
            return [b for b in tomllib.loads(spec.read_text()).get("build", []) if folder / b["app"] == app]
    return []


def narrow() -> bool:
    """Do programs of 32 bits run here, as the simulator makes them? Not where the processor itself is emulated for this
    container, as on a Mac with an Apple chip: there the simulator has to be the one of 64 bits."""
    try:
        return subprocess.run(["/lib32/ld-linux.so.2", "--version"], capture_output=True).returncode == 0
    except OSError:
        return False


def chosen(board: str, app: Path) -> dict:
    """The entry of firmware.toml for `board`; {} if the program is not made for it. A program of your own has no entries
    and is built for every board. "The simulator" is whichever simulated board a program is made for: native_sim, or an
    emulated one."""
    builds = listed(app) or [{"board": board}]
    fits = [b for b in builds if b["board"] == board]
    if not fits and board == SIMULATOR:
        fits = [b for b in builds if b["board"].startswith(SIMULATED)]
    build = dict(fits[0]) if fits else {}
    if build.get("board") == SIMULATOR and not narrow():  # its files for native_sim have to be named then
        build["board"] = "native_sim/native/64"
        own = {"-DEXTRA_DTC_OVERLAY_FILE": "boards/native_sim.overlay", "-DEXTRA_CONF_FILE": "boards/native_sim.conf"}
        args = dict(a.split("=", 1) for a in build.get("args", []))
        for name, file in own.items():
            if (app / file).exists():
                args[name] = ";".join(filter(None, (file, args.get(name))))
        build["args"] = [f"{name}={value}" for name, value in args.items()]
    return build


def debugger() -> Path | None:
    """The Nucleo's debugger, the ST-LINK, among the computer's USB devices: maker 0483, a product that begins with 37."""
    for maker in USB.glob("*/idVendor"):
        about = {name: (maker.parent / name).read_text().strip() for name in ("idVendor", "idProduct", "busnum", "devnum")}
        if about["idVendor"] == "0483" and about["idProduct"].startswith("37"):
            return DEV / "bus" / "usb" / about["busnum"].zfill(3) / about["devnum"].zfill(3)
    return None


def command(what: str, board: str, app: Path) -> list[str] | str:
    """The command for "build", "run" or "flash", or a sentence that says why there is none."""
    build = chosen(board, app)
    if not build:
        made_for = ", ".join(dict.fromkeys(b["board"] for b in listed(app)))
        return f"{app} is not made for {'the simulator' if board == SIMULATOR else board}. It is made for: {made_for}"
    board = build["board"]
    simulated = board.startswith(SIMULATED)
    if what == "build":
        more = ["--", *(a.replace("=/work/", f"={Path.cwd()}/") for a in build["args"])] if build.get("args") else []
        return ["west", "build", "-p", "auto", *(["--sysbuild"] if build.get("sysbuild") else []), "-b", board, str(app), *more]
    if what == "run":
        if not simulated:
            return BUILT
        # a program with options, or one that you type to
        if board.startswith(SIMULATOR) and (build.get("run_args") or build.get("input")):
            return ["build/zephyr/zephyr.exe", *build.get("run_args", [])]
        return ["west", "build", "-t", "run"]
    if simulated:
        return f"{board} is a simulated board: there is nothing to flash. Ctrl+Shift+B builds and runs it."
    # The Nucleo is written through USB, the ESP32 through its serial port
    nucleo = board == "nucleo_f401re"
    port = debugger() if nucleo else min(DEV.glob("ttyUSB*"), default=None)
    if port is None or not port.exists():
        return NO_BOARD.format(name="NUCLEO-F401RE" if nucleo else "ESP32") if (DEV / "bus" / "usb").is_dir() else NO_PORT
    if not os.access(port, os.R_OK | os.W_OK):
        return LOCKED.format(port=port)
    return ["west", "flash", *(["-r", "openocd"] if nucleo else [])]  # OpenOCD is in the container


def main() -> int:
    if len(sys.argv) != 4 or sys.argv[1] not in ("build", "run", "flash"):
        print(__doc__)
        return 2
    what, board, file = sys.argv[1], sys.argv[2], Path(sys.argv[3])
    app = program(file)
    if app is None:
        print(f"{file} is not in a program. Open one of a program's files, such as src/main.c, and try again.")
        return 2
    todo = command(what, board, app)
    if isinstance(todo, str):
        print(todo)
        return 0 if todo == BUILT else 2
    # west starts afresh for another program or board. For other options, and after a failed start, it has to be told
    made, order = Path("build/app.txt"), shlex.join(todo)
    if what == "build" and not (made.exists() and made.read_text() == order):
        todo[todo.index("auto")] = "always"
    print(f"\033[1m$ {shlex.join(todo)}\033[0m", flush=True)
    if what == "run" and not chosen(board, app)["board"].startswith(SIMULATOR):
        print(STOPS, flush=True)
    try:
        failed = subprocess.run(todo).returncode
    except KeyboardInterrupt:  # Ctrl+C ends a simulated program
        failed = 0
    if what == "build" and Path("build/build.ninja").exists():
        made.write_text(order)
    return failed


if __name__ == "__main__":
    sys.exit(main())
