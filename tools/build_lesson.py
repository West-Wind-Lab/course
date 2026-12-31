"""Build a lesson's programs with Zephyr, and check what it prints.

    python3 tools/build_lesson.py lessons/B01-zephyr-big-picture

Runs in the image of docker/, or in a Zephyr 4.5 workspace. Reads the list of
builds from lessons/<lesson>/firmware.toml:

    [[build]]
    app = "hello_world"                  # a folder in the lesson
    board = "native_sim"                 # a Zephyr board target
    args = ["-DEXTRA_DTC_OVERLAY_FILE=led.overlay"]   # optional, after --
    name = "hello-logging-off"           # optional: tells apart builds of
                                         # one app and board with other args
    sysbuild = true                      # optional: with the images its
                                         # sysbuild.conf adds (MCUboot)
    expect = ["Hello World! native_sim/native"]       # optional, native_sim
                                                      # only: lines it prints
    peer = "talk-native_sim"             # optional, native_sim only: the
                                         # name of an earlier build that runs
                                         # first, joined to this one by a
                                         # pseudo-terminal (the lesson's pair.sh)
    peer_expect = ["got \"ping 5\""]      # optional: lines the peer prints
    input = ["i2c scan i2c@100"]          # optional, native_sim only: shell
                                         # commands piped to the program, a
                                         # few tenths of a second apart (its
                                         # console must be on stdin: see
                                         # CONFIG_UART_NATIVE_PTY_0_ON_STDINOUT)
    seconds = 6                          # optional, native_sim only: how long
                                         # it runs (default RUN_SECONDS)
    run_args = ["--flash_in_ram"]        # optional, native_sim only: more
                                         # options for the program

Each build goes to build-lessons/<lesson>/<app>-<board>/ (a / in the board
becomes _), with its log next to it as <app>-<board>.log. A native_sim build with
`expect` is run for a few simulated seconds and must print every line; one
with `peer` runs with that build through the lesson's pair.sh, and both
must print their lines.
Exits non-zero if any build or check fails.
"""

import re
import shutil
import subprocess
import sys
import time
import tomllib
from pathlib import Path

RUN_SECONDS = 3  # simulated time a native_sim program runs for


def run_native(exe: Path, lines: list[str] | None = None, seconds: float = RUN_SECONDS,
               args: list[str] | None = None) -> str:
    """The program's output after `seconds` of simulated time; `lines` are
    typed into its shell one by one (native_sim keeps to real time); `args`
    are more options for the program."""
    cmd = [str(exe), f"--stop_at={seconds}", *(args or [])]
    if not lines:
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
        return result.stdout
    proc = subprocess.Popen(cmd, stdin=subprocess.PIPE,
                            stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True)
    time.sleep(0.5)  # the shell's prompt comes after boot
    for line in lines:
        proc.stdin.write(line + "\r\n")
        proc.stdin.flush()
        time.sleep(0.3)
    out, _ = proc.communicate(timeout=60)
    return out


def run_pair(video: Path, peer: Path, exe_dir: Path) -> tuple[str, str]:
    """The output of two programs joined by a pseudo-terminal: the peer's and
    this build's, from the lesson's pair.sh (the peer runs one second longer)."""
    subprocess.run(["bash", str(video / "pair.sh"), str(peer), str(exe_dir),
                    str(RUN_SECONDS)], check=True, timeout=60)
    def read(build: Path) -> str:  # without the terminal's colour codes
        return re.sub(r"\x1b\[[0-9;]*m", "", (build / "run.txt").read_text())
    return read(peer), read(exe_dir)


def main() -> int:
    sys.stdout.reconfigure(line_buffering=True)
    if len(sys.argv) != 2:
        print(__doc__.splitlines()[0])
        return 2
    video = Path(sys.argv[1])
    spec = video / "firmware.toml"
    if not spec.exists():
        print(f"firmware: no {spec}")
        return 2
    builds = tomllib.loads(spec.read_text()).get("build", [])
    out_root = Path("build-lessons") / video.name
    results = []
    for b in builds:
        app, board = b["app"], b["board"]
        # `name` tells apart two builds of one app for one board (other args)
        name = b.get("name") or f"{app}-{board.replace('/', '_')}"
        out = out_root / name
        if out.exists() and not (out / "build.ninja").exists():
            shutil.rmtree(out)  # left by a failed configure; -p auto would not redo it
        out.mkdir(parents=True, exist_ok=True)
        log = out.parent / f"{name}.log"
        cmd = ["west", "build", "-p", "auto", "-b", board, "-d", str(out),
               str(video / app)]
        if b.get("sysbuild"):
            cmd.insert(2, "--sysbuild")
        if b.get("args"):
            cmd += ["--", *(a.replace("=/work/", f"={Path.cwd()}/") for a in b["args"])]
        print(f"== {app} for {board}")
        with log.open("w") as f:
            done = subprocess.run(cmd, stdout=f, stderr=subprocess.STDOUT)
        if done.returncode != 0:
            print(f"   FAILED, last lines of {log}:")
            print("\n".join("   | " + line for line in log.read_text().splitlines()[-25:]))
            results.append((name, "build failed"))
            continue
        status = "built"
        if b.get("peer"):
            peer_printed, printed = run_pair(video, out_root / b["peer"], out)
            print("\n".join("   > " + line for line in printed.splitlines()[:8]))
            missing = [line for line in b.get("expect", []) if line not in printed]
            missing += [f"{b['peer']}: {line}" for line in b.get("peer_expect", [])
                        if line not in peer_printed]
            if missing:
                print(f"   MISSING in the output: {missing}")
                status = "output wrong"
            else:
                status = "built, output checked with its peer"
        elif b.get("expect"):
            printed = run_native(out / "zephyr" / "zephyr.exe", b.get("input"),
                                 b.get("seconds", RUN_SECONDS), b.get("run_args"))
            shown = printed.splitlines()[:8]
            print("\n".join("   > " + line for line in shown))
            missing = [line for line in b["expect"] if line not in printed]
            if missing:
                print(f"   MISSING in its output: {missing}")
                status = "output wrong"
            else:
                status = "built, output checked"
        print(f"   {status}")
        results.append((name, status))

    print()
    for name, status in results:
        print(f"   {name:48} {status}")
    failed = [r for r in results if not r[1].startswith("built")]
    print(f"-- build_lesson: {len(results) - len(failed)}/{len(results)} OK ({out_root}/)")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
