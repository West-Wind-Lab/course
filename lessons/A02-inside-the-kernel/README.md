# A02: Inside the kernel

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, on an emulated Cortex-M3.** Build the two threads and watch them (`Ctrl+A`, then `X`, stops
them):

```bash
west build -p always -b mps2/an385 lessons/A02-inside-the-kernel/two
west build -t run
```

Then the session of the video: the first command starts the emulated board again, which waits for GDB, GDB
stops it in the middle of a thread switch, and the last command ends it:

```bash
west build -t debugserver < /dev/null > /tmp/server.txt 2>&1 &
sleep 3
$ZEPHYR_SDK_INSTALL_DIR/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi-gdb -q -batch -x lessons/A02-inside-the-kernel/session.gdb build/zephyr/zephyr.elf
kill %1
```

You should see, among other lines:

```text
waiter: woke up
waiter_id: state 0x02
waiter_id: state 0x80
== back
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/A02-inside-the-kernel/two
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/A02-inside-the-kernel/two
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
[A02-inside-the-kernel.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A02-inside-the-kernel.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/A02-inside-the-kernel
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `two/` | two threads and one semaphore |
| `session.gdb` | the debugger's session: one thread switch, step by step |
| `zephyr/` | the kernel's own files the video shows (copied by capture.sh) |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` and `zephyr/` |

| Log | What it is |
|-----|------------|
| `run.log` | the two threads on the emulated Arm board |
| `gdb.log` | what GDB printed; `== name` lines come from session.gdb |
| `esp32.log` | how many registers the ESP32's processor has |

To try it, in two terminals:

    west build -b mps2/an385 two
    qemu-system-arm -cpu cortex-m3 -machine mps2-an385 -nographic -serial null \
      -monitor none -kernel build/zephyr/zephyr.elf -S -gdb tcp::1234
    arm-zephyr-eabi-gdb -x session.gdb build/zephyr/zephyr.elf

The session is real, on an emulated Cortex-M3 (QEMU). The Nucleo's Cortex-M4
uses the same file, swap_helper.S; the programs for the Nucleo and the ESP32
were built, not run.
