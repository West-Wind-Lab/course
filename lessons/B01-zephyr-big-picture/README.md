# B01: Zephyr RTOS, the big picture

What is on screen in the video is what is here.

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
west build -p always -b native_sim lessons/B01-zephyr-big-picture/hello_world -t run
```

You should see, among other lines:

```text
*** Booting Zephyr OS build v4.5.0 ***
Hello World! native_sim/native
```

```bash
west build -p always -b native_sim lessons/B01-zephyr-big-picture/blinky -t run
```

You should see, among other lines:

```text
*** Booting Zephyr OS build v4.5.0 ***
LED state: OFF
LED state: ON
```

```bash
west build -p always -b native_sim lessons/B01-zephyr-big-picture/threads -t run
```

You should see, among other lines:

```text
main is a thread too
read the sensor
redraw the display
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/B01-zephyr-big-picture/hello_world
west build -p always -b nucleo_f401re lessons/B01-zephyr-big-picture/blinky
west build -p always -b nucleo_f401re lessons/B01-zephyr-big-picture/threads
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/B01-zephyr-big-picture/hello_world
west build -p always -b esp32_devkitc/esp32/procpu lessons/B01-zephyr-big-picture/blinky -- -DEXTRA_DTC_OVERLAY_FILE=esp32_devkitc_led.overlay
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
[B01-zephyr-big-picture.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B01-zephyr-big-picture.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B01-zephyr-big-picture
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `hello_world/` | Zephyr's `samples/hello_world`, copied unchanged from tag v4.5.0 |
| `blinky/` (`src/main.c`, `CMakeLists.txt`, `prj.conf`) | Zephyr's `samples/basic/blinky`, unchanged, v4.5.0 |
| `boards/nucleo_f401re.dts` | Zephyr's `boards/st/nucleo_f401re/nucleo_f401re.dts`, unchanged, v4.5.0 |
| `threads/` | written for this video, after `samples/basic/threads` |
| `blinky/esp32_devkitc_led.overlay` | written for this video: an LED on GPIO 2 named `led0` |

The upstream files are Apache-2.0, as their headers say.

Board targets in Zephyr 4.5: `nucleo_f401re` and `esp32_devkitc/esp32/procpu`.

`python3 tools/build_lesson.py lessons/B01-zephyr-big-picture` builds
everything listed in `firmware.toml` and checks what the native_sim builds
print. Last run, 2026-12-13: 7 of 7 builds pass; native_sim prints `***
Booting Zephyr OS build v4.5.0 ***`, `Hello World! native_sim/native`, and the
threads' three lines, as the video shows.
