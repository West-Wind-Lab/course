# A03: From reset to main

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, on an emulated Cortex-M3.** Build the program, list what runs before `main()`, and watch it
(`Ctrl+A`, then `X`, stops it):

```bash
west build -p always -b mps2/an385 lessons/A03-from-reset-to-main/boot
west build -t initlevels
west build -t run
```

Then the session of the video: the first command starts the emulated board again, which waits for GDB, GDB goes
from the first instruction to `main()`, and the last command stops the board:

```bash
west build -t debugserver < /dev/null > /tmp/server.txt 2>&1 &
sleep 3
$ZEPHYR_SDK_INSTALL_DIR/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi-gdb -q -batch -x lessons/A03-from-reset-to-main/session.gdb build/zephyr/zephyr.elf
kill %1
```

You should see, among other lines:

```text
main: 4 calls before me
lucky: 7
== before_kernel
calls: 4
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/A03-from-reset-to-main/boot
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/A03-from-reset-to-main/boot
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
[A03-from-reset-to-main.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A03-from-reset-to-main.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/A03-from-reset-to-main
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `boot/` | one function at four init levels, and a list the linker makes (`lights.ld`, `red.c`, `green.c`) |
| `session.gdb` | the debugger's session, from the first instruction to main |
| `count.gdb` | counts the instructions before main |
| `zephyr/` | Zephyr's own files the video shows (copied by capture.sh) |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` and `zephyr/` |

| Log | What it is |
|-----|------------|
| `run.log` | the program on the emulated Arm board |
| `gdb.log` | what GDB printed; `== name` lines come from session.gdb |
| `count.log` | the instructions before main, our own prints included |
| `initlevels.log` | `west build -t initlevels` for the emulated board |
| `initlevels-f401.log` | the same for the Nucleo |
| `map.log` | the init calls and the lights in the linker map |

To try it:

    west build -b mps2/an385 boot
    west build -t run
    west build -t initlevels

The runs are real, on an emulated Cortex-M3 (QEMU). QEMU's memory starts at
zero; on a real chip it holds anything after power-up. The programs for the
Nucleo and the ESP32 were built, not run. The ESP32 starts differently (its
own ROM code and a loader first), and then runs the same z_cstart().
