# I21: SPI and a small display

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, in the simulator.** The display is a window, and a container has no screen. So the image has
one without a monitor (Xvfb): the program draws on it, and `import` takes a picture of it after five seconds:

```bash
export DISPLAY=:9
Xvfb :9 -screen 0 320x240x24 > /tmp/xvfb.txt 2>&1 &
west build -p always -b native_sim/native/64 lessons/I21-spi-display/screen -- -DCONFIG_SDL_DISPLAY_USE_HARDWARE_ACCELERATOR=n
build/zephyr/zephyr.exe &
sleep 5
import -window root PNG24:build/screen.png
kill %2
identify build/screen.png
```

You should see, among other lines:

```text
build/screen.png PNG 320x240
```

Open `build/screen.png` on your computer: the temperature and its chart. For the red square build
`lessons/I21-spi-display/square` in the same way.

**A real window, on Linux with a desktop.** Give the container your screen, and leave out Xvfb and `import`. (We
tried this with a screen in a second container, not on a desktop.)

```sh
xhost +si:localuser:$USER
docker run -it --rm -v .:/work -e DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix westwind
west build -p always -b native_sim/native/64 lessons/I21-spi-display/screen -t run -- -DCONFIG_SDL_DISPLAY_USE_HARDWARE_ACCELERATOR=n
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/I21-spi-display/square -- -DSHIELD=adafruit_2_8_tft_touch_v2
west build -p always -b nucleo_f401re lessons/I21-spi-display/screen -- -DSHIELD=adafruit_2_8_tft_touch_v2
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/I21-spi-display/square
west build -p always -b esp32_devkitc/esp32/procpu lessons/I21-spi-display/screen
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
[I21-spi-display.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I21-spi-display.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I21-spi-display
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `square/` | a red square, with Zephyr's display driver only |
| `screen/` | the station's screen: the temperature and a chart, with LVGL |
| `*/boards/native_sim_native_64.overlay` | the simulator's window, with two bytes for a pixel |
| `*/boards/esp32_devkitc_esp32_procpu.overlay` | an ILI9341 display on the ESP32 DevKitC |
| `screen/boards/nucleo_f401re.conf` | the small buffer, so it fits in the F401 |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `square-2.png`, `off-2.png` | the window after 2 seconds: the square, and the same program without `display_blanking_off()` |
| `screen-2.png`, `-7`, `-22` | the station's screen after 2, 7 and 22 seconds |
| `debug-7.png` | the same after 7 seconds, with `CONFIG_LV_USE_REFR_DEBUG=y`: every piece LVGL draws in another colour |
| `big.log`, `big-config.log` | the Nucleo's build with the shield's own settings: it does not fit |
| `nucleo.log`, `esp.log` | the memory of the builds that fit |
| `shield.dtsi` | Zephyr's devicetree of the shield (Apache 2.0, its own header) |

To try it on Linux (packages libsdl2-dev and pkg-config; `west update lvgl`
if your workspace does not have the module):

    west build -b native_sim/native/64 screen && ./build/zephyr/zephyr.exe

On a Nucleo with Adafruit's 2.8 inch touch shield (v2):

    west build -b nucleo_f401re --shield adafruit_2_8_tft_touch_v2 screen

On the ESP32 DevKitC with an ILI9341 module (check the pins of yours):

| Display | ESP32 |
|---------|-------|
| SCK | GPIO18 |
| MOSI (SDI) | GPIO23 |
| CS | GPIO5 |
| D/C | GPIO21 |
| RESET | GPIO22 |
| VCC, GND | 3V3, GND |
| LED (backlight) | 3V3, if your module allows it |

If the picture is mirrored or the colours are wrong, look at `rotation`,
`h-mirror`, `v-mirror` and `red-blue-swap` in the overlay: modules differ.

The temperature is made up (`temperature()` in main.c). The window's pictures
are real; the programs for the boards were built, not run on them.
