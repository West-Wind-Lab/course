# A05: User mode and the MPU

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, on an emulated Cortex-M3.** The house without the wall, then with it (`user.conf`), where the
clumsy guest is stopped before it breaks anything:

```bash
west build -p always -b mps2/an385 lessons/A05-user-mode-mpu/house
timeout 5 west build -t run < /dev/null
west build -p always -b mps2/an385 lessons/A05-user-mode-mpu/house -- -DEXTRA_CONF_FILE=user.conf
timeout 5 west build -t run < /dev/null
```

You should see, among other lines:

```text
house: wind -1, bell 0, visits 1
MPU FAULT
house: clumsy has to go
house: wind 42, bell 0, visits 1
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/A05-user-mode-mpu/house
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/A05-user-mode-mpu/house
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
[A05-user-mode-mpu.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A05-user-mode-mpu.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/A05-user-mode-mpu
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `house/` | the house (`main.c`), its guests (`guests.c`) and its own system call (`fan.c`, `fan.h`) |
| `house/user.conf` | switches user mode on |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `open.log` | the program without user mode, on the emulated Arm board |
| `wall.log` | the same program with user.conf |
| `who.log` | the fault's two addresses: the variable, and the line of code |
| `size-open.log`, `size-wall.log` | the linker's memory table of both builds for the Nucleo |
| `esp32.log` | Kconfig's answer to user.conf on the ESP32 |

To try it:

    west build -b mps2/an385 house -- -DEXTRA_CONF_FILE=user.conf
    west build -t run

The runs are real, on an emulated Cortex-M3 with an MPU (QEMU). The programs
for the Nucleo and the ESP32 were built, not run.

The fatal error handler here is kept short: it looks only at the current
thread. A fault inside an interrupt that happens to arrive during a user
thread would be blamed on that thread. A product should check for that too,
or reboot.
