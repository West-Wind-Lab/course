# B06: Kconfig, switching features on

What is on screen in the video is what is here. Zephyr 4.5.0 (tag v4.5.0), the
Docker image of this repo (`westwind`).

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, in the simulator** (`Ctrl+C` stops a program)

```bash
west build -p always -b native_sim lessons/B06-kconfig/switches -t run
```

You should see, among other lines:

```text
logging on, default level 3
thread analyzer off
<inf> app: an info message
```

```bash
west build -p always -b native_sim/native lessons/B06-kconfig/switches -t run -- -DEXTRA_CONF_FILE=debug.conf
```

You should see, among other lines:

```text
logging on, default level 4
thread analyzer off
<inf> app: an info message
<dbg> app.main: a debug message
```

```bash
west build -p always -b native_sim/native/64 lessons/B06-kconfig/switches -t run -- -DCONFIG_LOG=n
```

You should see, among other lines:

```text
logging off
thread analyzer off
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/B06-kconfig/switches
west build -p always -b nucleo_f401re/stm32f401xe lessons/B06-kconfig/switches -- -DEXTRA_CONF_FILE=debug.conf
```

On Linux, plug the board in, start the container with its port, and build in it as above:

```sh
docker run -it --rm -v .:/work --device /dev/bus/usb westwind
```

Then, in the container, put the program on the board:

```sh
west flash -r openocd
```

On Windows and Mac, build as above, then flash `build/zephyr/zephyr.hex` from
your own system with STM32CubeProgrammer ([Put a program on a
board](../../README.md#put-a-program-on-a-board) says more).

**Without building anything:**
[B06-kconfig.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B06-kconfig.zip)
has the finished program for the NUCLEO-F401RE, and a text that says how to
put it on the board ([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B06-kconfig
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The app

| Path | What it is |
|------|------------|
| `switches/` | written for this video: an app whose output changes with Kconfig options only |
| `switches/prj.conf` | `CONFIG_LOG=y` |
| `switches/debug.conf` | an extra fragment: `CONFIG_LOG_DEFAULT_LEVEL=4` (sticks everywhere) and `CONFIG_THREAD_ANALYZER=y` (does not stick on native_sim: it depends on `!ARCH_POSIX`) |

Build it as in the video, from the app folder:

    west build -b native_sim
    west build -p -b native_sim -- -DEXTRA_CONF_FILE=debug.conf
    west build -p -b nucleo_f401re -- -DEXTRA_CONF_FILE=debug.conf

`python3 tools/build_lesson.py lessons/B06-kconfig` builds the five
combinations in `firmware.toml` and checks what the native_sim builds print.
Last run, 2026-12-17: 5 of 5 pass.

## Upstream files, copied unchanged from v4.5.0 (Apache-2.0)

| Path here | Zephyr path |
|-----------|-------------|
| `zephyr/subsys/logging/Kconfig` | `subsys/logging/Kconfig` (`config LOG` at line 6, `if LOG` at 13, `endif # LOG` at 105) |
| `zephyr/subsys/logging/Kconfig.filtering` | `subsys/logging/Kconfig.filtering` (`LOG_DEFAULT_LEVEL` at line 37) |
| `zephyr/subsys/debug/thread_analyzer/Kconfig` | `subsys/debug/thread_analyzer/Kconfig` (`depends on !ARCH_POSIX` at line 8) |
| `zephyr/arch/Kconfig` | `arch/Kconfig` (`config ARCH_POSIX` at line 213, no prompt) |
| `zephyr/boards/st/nucleo_f401re/nucleo_f401re_defconfig` | the Nucleo's defconfig |
| `zephyr/boards/native/native_sim/native_sim_defconfig` | native_sim's defconfig |

## Captured output (`captured/`)

Real output of real builds of `switches/` in the Docker image, 2026-12-17.
Paths in them start with `/work` (the repo inside the container) and
`/opt/zephyrproject` (the workspace); the video shortens long paths with `...`
and shows the build folder as `build/`, as a default `west build` names it.
The video breaks the Kconfig warning into lines at its three parts (the build
wraps it at 100 columns); the words are unchanged.

| File | What it is |
|------|------------|
| `native_sim.out` | `zephyr.exe` output, prj.conf only (the last line, `Stopped at 3.000s`, comes from `--stop_at`, and is not shown) |
| `native_sim-debug.out` | the same with debug.conf |
| `native_sim-debug.build.txt` | the whole `west build` output with debug.conf: 149 lines, the Kconfig warning at lines 18 to 23 |
| `native_sim-debug.config`, `native_sim-debug.autoconf.h` | its `build/zephyr/.config` (1223 lines) and `autoconf.h` |
| `native_sim-debug.kconfig-trace.md` | its `west build -t traceconfig` output (`ARCH_POSIX` selected by `SOC_POSIX`, `SOC_POSIX` by `BOARD_NATIVE_SIM`) |
| `nucleo_f401re-debug.build.txt`, `nucleo_f401re-debug.config` | the Nucleo build with debug.conf: no warning, `.config` of 1475 lines |
| `nucleo_f401re-debug.kconfig-trace.md`, `nucleo_f401re-traceconfig.txt` | its trace, and the output of `west build -t traceconfig` |
| `greps.txt` | the `grep` commands shown on screen, run on the two build folders, with their output |
| `typo-debug.conf`, `typo.build.txt` | debug.conf with `THREAD_ANALYSER` (a typo), and the build that stops with `error: Aborting due to Kconfig warnings` |
| `warning-as-error.build.txt` | the native_sim build with debug.conf and `-DKCONFIG_WARNING_AS_ERROR=y`: `error: Aborting due to Kconfig warnings (--warning-as-error)` |
| `native_sim-menuconfig-log-off.out` | output after switching Logging off as menuconfig does (load `.config`, set `LOG=n`, write `.config`: `tools/menusave.py`) and running `west build` again |
| `native_sim-pristine.out` | output after `west build -p -b native_sim` on that folder: logging is back on |
| `menuconfig-native_sim.txt`, `menuconfig-native_sim-menus.txt`, `menuconfig-native_sim-debug.txt` | menuconfig's screen text for the prj.conf build and the debug.conf build: menu lines, jump-to matches and symbol information pages, printed by Zephyr's own `menuconfig.py` functions (`_node_str`, `_info_str`, `_name_and_val_str`) without curses (`tools/menutext.py`, `tools/menutext2.py`) |
| `menuconfig-dialogs.txt` | menuconfig's fixed texts: the key help lines, the int input dialog title and range, the out-of-range error, the jump-to and information page titles (`tools/menutext3.py`, from `menuconfig.py`) |
| `menuconfig-save.txt` | what saving the `.config` printed in `tools/menusave.py` (`Configuration saved to ...`) |

Checked on the side, not shown as files: a `boards/native_sim.conf` in the
app is merged right after `prj.conf`; adding a comment to `prj.conf` after
a menuconfig change makes the next build regenerate `.config` and drop the
change; `west build -p` without `-b` fails when no board is configured, so
the video's pristine commands repeat `-b`.

## Not captured

menuconfig itself (an interactive curses program) is drawn in the video from
the text above. The thread analyzer's report on the Nucleo needs a real board:
record `west flash` and the serial console.
