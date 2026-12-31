# B09: printk, logging and the shell

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below. Where a long output is shortened on screen, a grey "... N more
lines ..." note stands for the lines left out.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

**On your computer, in the simulator** (`Ctrl+C` stops a program)

```bash
west build -p always -b native_sim lessons/B09-logging-shell/log_basics -t run
```

You should see, among other lines:

```text
printk: just the text
<inf> app: information: running on native_sim/native
<dbg> sensor.sensor_read: raw 1013, 253 tenths of a degree
<inf> app: reading 3: 25.9 C
```

```bash
west build -p always -b native_sim lessons/B09-logging-shell/log_burst -t run
```

You should see, among other lines:

```text
<inf> burst: message 1 of 100
<inf> burst: message 100 of 100
<inf> burst: after the burst
```

```bash
west build -p always -b native_sim lessons/B09-logging-shell/shell_blink -t run
```

You should see, among other lines:

```text
uart connected to pseudotty
<inf> app: blinking every 1000 ms
```

**Type in the shell yourself.** With `--uart_stdinout` the shell uses the terminal you have, instead of a second
one of its own (`Ctrl+C` stops the program):

```bash
west build -p always -b native_sim lessons/B09-logging-shell/shell_blink
build/zephyr/zephyr.exe --uart_stdinout
```

Type at its prompt, for example:

```text
log enable inf app
blink
blink 200
log status
```

You should see, among other lines:

```text
period: 1000 ms
period now 200 ms
gpio_emul
```

Here each line shows twice, and the Tab key does nothing: your terminal sends whole lines. For Tab and colours,
start the program without `--uart_stdinout`. It names its own terminal (`uart connected to pseudotty:
/dev/pts/1`); open that in a second terminal on your computer. `docker ps` shows the container's `NAME`, and
`Ctrl+]` leaves:

```sh
docker exec -it NAME python3 -m serial.tools.miniterm --raw /dev/pts/1 115200
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/B09-logging-shell/log_basics
west build -p always -b nucleo_f401re lessons/B09-logging-shell/log_burst
west build -p always -b nucleo_f401re lessons/B09-logging-shell/shell_blink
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

**For the ESP32-DevKitC** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b esp32_devkitc/esp32/procpu lessons/B09-logging-shell/log_basics
west build -p always -b esp32_devkitc/esp32/procpu lessons/B09-logging-shell/log_burst
west build -p always -b esp32_devkitc/esp32/procpu lessons/B09-logging-shell/shell_blink
```

On Linux, plug the board in, start the container with its port, and build in it as above:

```sh
docker run -it --rm -v .:/work --device /dev/ttyUSB0 westwind
```

Then, in the container, put the program on the board:

```sh
west flash
```

On Windows and Mac, build as above, then flash from your own system with
esptool (your port instead of `COM3`; [Put a program on a
board](../../README.md#put-a-program-on-a-board) says more):

```sh
esptool --port COM3 write-flash 0x1000 build/zephyr/zephyr.bin
```

**Without building anything:**
[B09-logging-shell.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B09-logging-shell.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B09-logging-shell
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

Three apps, each one a folder that builds on its own:

| Path | What it is |
|------|------------|
| `log_basics/` | printk next to the logging subsystem: `src/main.c` is the module `app`, registered at `LOG_LEVEL_INF`, with one message per level (its `LOG_DBG` is left out); `src/sensor.c` is the module `sensor`, a pretend sensor (no hardware), at the level Kconfig gives it. `prj.conf`: `CONFIG_LOG=y`, `CONFIG_SENSOR_LOG_LEVEL_DBG=y` |
| `log_basics/Kconfig` | `module = SENSOR`, `module-str = sensor` and Zephyr's `subsys/logging/Kconfig.template.log_config`: the choice `CONFIG_SENSOR_LOG_LEVEL_OFF` ... `_DBG`, `_DEFAULT` and the number `CONFIG_SENSOR_LOG_LEVEL` |
| `log_burst/` | a hundred `LOG_INF` calls in a row, with no pause. `prj.conf`: `CONFIG_LOG=y` |
| `shell_blink/` | a blinking LED (`led0`) with a debug message at every toggle, and a shell command of its own, `blink [ms]` (`SHELL_CMD_ARG_REGISTER`, one mandatory and one optional argument). `prj.conf`: `CONFIG_GPIO`, `CONFIG_LOG`, `CONFIG_SHELL`, `CONFIG_LOG_CMDS` (the shell's `log` command, off by default: without it the shell answers `log: command not found`) |
| `shell_blink/boards/esp32_devkitc_esp32_procpu.overlay` | B07's LED on GPIO 2 as `led0`: the ESP32-DevKitC has no LED of its own |
| `experiments/deferred.conf` | `CONFIG_LOG_MODE_DEFERRED=y`, for native_sim (immediate by default) |
| `experiments/bigger_buffer.conf` | deferred, with `CONFIG_LOG_BUFFER_SIZE=4096` (1024 by default) |
| `terminal.py` | prints what a terminal shows for a captured shell session: applies the shell's cursor commands (`ESC[nD`, `ESC[J`...), drops colours |
| `firmware.toml` | the builds `tools/build_lesson.py` checks (the nine that must pass) |
| `capture.sh` | makes the logs and generated files below |

native_sim and the Nucleo need no overlay: both board files have `led0`
(native_sim's on the emulated GPIO controller).

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (tag v4.5.0, Apache-2.0 as their
headers say):

- `subsys/logging/Kconfig.template.log_config`: "Max compiled-in log level
  for $(module-str)", the choice and the number 0 to 4.
- `subsys/logging/Kconfig.mode`: the choice `LOG_MODE`, `default
  LOG_MODE_IMMEDIATE if ARCH_POSIX`, otherwise `LOG_MODE_DEFERRED`, and the
  two help texts (deferred: "the least impact on the application";
  immediate: "time consuming operations are performed in the context of
  the log entry (e.g. high priority interrupt)").
- `subsys/logging/Kconfig.processing`: `LOG_PRINTK` ("printk messages are
  redirected to the logging subsystem", default y), `LOG_MODE_OVERFLOW`
  ("Drop oldest message when full"), `LOG_BLOCK_IN_THREAD`,
  `LOG_PROCESS_THREAD_PRIORITY` (K_LOWEST_APPLICATION_THREAD_PRIO when not
  set), `LOG_BUFFER_SIZE` (default 1024).
- `subsys/logging/Kconfig.filtering` (`LOG_DEFAULT_LEVEL`, default 3,
  `LOG_RUNTIME_FILTERING`), `subsys/logging/Kconfig.misc` (`LOG_CMDS`, no
  default).
- `include/zephyr/logging/log.h`: the comment on `LOG_MODULE_REGISTER`
  (`LOG_MODULE_DECLARE` in a module's other files).
- `subsys/logging/log_output.c`: the time stamp format and the
  "--- N messages dropped ---" line.
- `include/zephyr/shell/shell.h` (`SHELL_CMD_ARG_REGISTER`: mandatory
  arguments include the command's name), `subsys/shell/backends/Kconfig.backends`,
  `subsys/shell/modules/kernel_service/Kconfig`, `drivers/serial/Kconfig.native_pty`
  (`UART_NATIVE_PTY_0_ON_OWN_PTY` by default; `UART_NATIVE_PTY_0_ON_STDINOUT`
  "good enough for automated testing, or when feeding from a file/pipe").
- `kernel/timeout.c`: a relative timeout gets one more tick unless the CPU
  is at a tick edge, so `k_msleep(1000)` on native_sim (100 ticks a second)
  wakes after 1.010 s.
- `arch/posix/core/thread.c`: "we use as stack a normal pthreads stack and
  therefore we ignore the stack size": the stack figures of `kernel thread
  list` mean little on native_sim.
- `boards/native/native_sim/native_sim.dts`, `boards/st/nucleo_f401re/nucleo_f401re.dts`,
  `boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts`: the console and
  shell UART (`zephyr,console`, `zephyr,shell-uart`), native_sim's `led0`.

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from
`/opt/zephyrproject`, with the app mounted under its own name,
`experiments/` as `/opt/zephyrproject/experiments` and the build folder as
`/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. Build logs are the output with the terminal colour
codes removed, nothing else changed. A native_sim program runs on a
terminal (`docker run -t`) for a few simulated seconds
(`zephyr.exe --stop_at=N`; native_sim keeps to real time); the carriage
returns and colour codes are removed.

The shell sessions are typed by a script into the program's standard
input (`zephyr.exe --uart_stdinout`), with pauses between the commands;
`\t` is the Tab key. `logs/shell_*.raw.txt` is what came out,
`logs/shell_*.run.txt` what a terminal shows (`terminal.py`).

| Command (from `/opt/zephyrproject`) | Output kept here |
|---------|------------------|
| `west build -b native_sim log_basics`, then run 4 s | `logs/basics_native_sim.log`, `logs/basics_native_sim.run.txt`, `generated/basics_native_sim/` |
| `west build -b native_sim log_burst`, then run 1 s | `logs/burst_native_sim.log`, `logs/burst_native_sim.run.txt` |
| `west build -b native_sim log_burst -- -DEXTRA_CONF_FILE=../experiments/deferred.conf`, then run 2 s | `logs/burst_deferred_native_sim.log`, `logs/burst_deferred_native_sim.run.txt`, `generated/burst_deferred_native_sim/` |
| `west build -b native_sim log_burst -- -DEXTRA_CONF_FILE=../experiments/bigger_buffer.conf`, then run 2 s | `logs/burst_bigger_native_sim.log`, `logs/burst_bigger_native_sim.run.txt` |
| `west build -b native_sim shell_blink`, then 12 s with the session: `help`, `blink`, `log enable inf app`, `bl` Tab `200`, `log enable dbg app`, `log enable inf app`, `log status`, `kernel ` Tab `thread list`, `device list`, `blink fast` | `logs/shell_native_sim.log`, `logs/shell_native_sim.raw.txt`, `logs/shell_native_sim.run.txt`, `generated/shell_native_sim/` |
| `west build -b native_sim shell_blink -- -DEXTRA_CONF_FILE=../experiments/deferred.conf`, then 3 s: `log enable inf app`, `kernel thread list` | `logs/shell_deferred_native_sim.log`, `logs/shell_deferred_native_sim.raw.txt`, `logs/shell_deferred_native_sim.run.txt` |
| `west build -b nucleo_f401re log_basics` (and `log_burst`, `shell_blink`) | `logs/basics_nucleo_f401re.log`, `logs/burst_nucleo_f401re.log`, `logs/shell_nucleo_f401re.log`, `generated/basics_nucleo_f401re/`, `generated/shell_nucleo_f401re/` |
| `west build -b esp32_devkitc/esp32/procpu log_basics` (and the other two) | `logs/basics_esp32.log`, `logs/burst_esp32.log`, `logs/shell_esp32.log`, `generated/basics_esp32/`, `generated/shell_esp32/` |

- `generated/*/config-log.txt` are the logging and shell lines of the
  build's `.config` (`CONFIG_LOG_MODE*`, `CONFIG_LOG_BUFFER_SIZE`,
  `CONFIG_LOG_CMDS`, `CONFIG_SHELL`, `CONFIG_SENSOR_LOG_LEVEL*`...) as
  `grep -n` prints them, with their line numbers.
- The deferred burst starts at message 70: `--- 71 messages dropped ---`
  counts the boot banner (printk goes through the logger), "before the
  burst" and messages 1 to 69. With the 4 KB buffer nothing is dropped.
- The first debug line of `shell_blink` ("LED on" at 0 ms) does not appear
  in the session; the first one shown is "LED off" at 1010 ms. The video
  does not rely on it.
