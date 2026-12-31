# B17: Step through it

What the video shows in a terminal is in `logs/`. Two display changes: GDB
read its commands from a file and marks each with a "+", shown as "(gdb) ";
and the folders before a source file's name are left out.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, on an emulated Cortex-M3.** Build the program with the bug and watch it (`Ctrl+A`, then `X`,
stops it):

```bash
west build -p always -b qemu_cortex_m3 lessons/B17-step-through/average
west build -t run
```

Then the session of the video, played again by GDB. The first command starts the emulated board again, which
waits for GDB, and the last one stops it:

```bash
west build -t debugserver < /dev/null > /tmp/server.txt 2>&1 &
sleep 3
$ZEPHYR_SDK_INSTALL_DIR/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi-gdb -q -batch -x lessons/B17-step-through/session.gdb build/zephyr/zephyr.elf
kill %1
```

You should see, among other lines:

```text
Breakpoint 1, average
Hardware watchpoint
```

To type the commands yourself, start the board again, leave out `-batch` and `-x lessons/B17-step-through/session.gdb`, and
begin with `target remote :1234`. Stop the board (`kill %1`) before you start another one: a build folder runs
one at a time.

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/B17-step-through/average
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

**For the ESP32-DevKitC**

```bash
west build -p always -b esp32_devkitc/esp32/procpu lessons/B17-step-through/average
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
[B17-step-through.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B17-step-through.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B17-step-through
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `average/` | a program with a bug on purpose: `average()` adds to `sum` and never sets it back to zero, so round two gives twice the average and round three three times |
| `session.gdb` | the debugging session, as GDB commands |
| `firmware.toml` | native_sim (built and run), the Nucleo and the ESP32 (built) |
| `capture.sh` | makes `logs/`: the run, the session through QEMU's GDB server, the fixed program, and `west flash` / `west debug` for the Nucleo with no board connected (the container has no USB) |

To follow along without a board, in two terminals:

```
west build -b qemu_cortex_m3 average
west build -t debugserver
```
```
arm-zephyr-eabi-gdb build/zephyr/zephyr.elf      # from the Zephyr SDK
(gdb) target remote :1234
```

On a Nucleo: `west build -b nucleo_f401re average`, then `west debug`; the
commands after that are the same. This session was not run on a Nucleo.
`west flash` alone uses ST's CubeProgrammer for that board
(`logs/flash-default.txt`); `west debug` uses OpenOCD.
