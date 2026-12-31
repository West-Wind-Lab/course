# B05: Devicetree, read before you write

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below.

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
west build -p always -b native_sim lessons/B05-devicetree/blinky -t run
```

You should see, among other lines:

```text
*** Booting Zephyr OS build v4.5.0 ***
LED state: OFF
LED state: ON
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/B05-devicetree/blinky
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/B05-devicetree/blinky -- -DEXTRA_DTC_OVERLAY_FILE=esp32_devkitc_led.overlay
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
[B05-devicetree.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B05-devicetree.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B05-devicetree
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Zephyr v4.5.0, copied unchanged

| Path | Upstream path (tag v4.5.0) |
|------|----------------------------|
| `blinky/src/main.c`, `blinky/CMakeLists.txt`, `blinky/prj.conf` | `samples/basic/blinky/` |
| `boards/nucleo_f401re.dts` | `boards/st/nucleo_f401re/nucleo_f401re.dts` |
| `boards/esp32_devkitc_procpu.dts` | `boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts` |
| `dts/stm32f401Xe.dtsi`, `dts/stm32f401.dtsi`, `dts/stm32f4.dtsi` | `dts/arm/st/f4/` |
| `dts/armv7-m.dtsi` | `dts/arm/armv7-m.dtsi` |
| `dts/skeleton.dtsi` | `dts/common/skeleton.dtsi` |
| `bindings/gpio-leds.yaml` | `dts/bindings/led/gpio-leds.yaml` |
| `bindings/st,stm32-gpio.yaml` | `dts/bindings/gpio/st,stm32-gpio.yaml` |
| `include/zephyr/drivers/gpio.h` | `include/zephyr/drivers/gpio.h` (GPIO_DT_SPEC_GET, lines 339-377) |
| `include/zephyr/devicetree.h` | `include/zephyr/devicetree.h` (DT_ALIAS, line 288) |

The upstream files are Apache-2.0, as their headers say. The include chain in
the video (nucleo_f401re.dts, stm32f401Xe.dtsi, stm32f401.dtsi, stm32f4.dtsi,
armv7-m.dtsi, skeleton.dtsi) was checked against the build's own dependency
file, `build/zephyr/zephyr.dts.d`.

## Written for the video

| Path | What it is |
|------|------------|
| `blinky/esp32_devkitc_led.overlay` | the overlay from lesson B01 (`lessons/B01-zephyr-big-picture/blinky/`), copied: an LED on GPIO 2 named `led0` |
| `experiments/no_gpios.overlay` | deletes the LED's `gpios` property, to show the binding's error |

## Made by real builds (Docker image, 2026-12-17)

The builds ran in `westwind` with the workspace at
`/opt/zephyrproject`, this folder's `blinky/` mounted as
`/opt/zephyrproject/blinky` and the build folder as
`/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. From `/opt/zephyrproject`:

| Command | Output kept here |
|---------|------------------|
| `west build -b nucleo_f401re blinky` | `logs/blinky_nucleo_f401re.log`, `generated/nucleo_f401re/zephyr.dts`, `generated/nucleo_f401re/devicetree_generated.excerpt.h` |
| `west build -b esp32_devkitc/esp32/procpu blinky` (fails on purpose) | `logs/blinky_esp32_no_overlay.log`, `generated/esp32_devkitc/zephyr.dts` |
| `west build -b esp32_devkitc/esp32/procpu blinky -- -DEXTRA_DTC_OVERLAY_FILE=esp32_devkitc_led.overlay` | `logs/blinky_esp32_overlay.log`, `generated/esp32_devkitc_overlay/zephyr.dts`, `generated/esp32_devkitc_overlay/devicetree_generated.excerpt.h` |
| `west build -b nucleo_f401re blinky -- -DEXTRA_DTC_OVERLAY_FILE=../experiments/no_gpios.overlay` (fails on purpose) | `logs/required_property.log` |

- The logs are the builds' output with the terminal colour codes removed,
  nothing else changed. The video prints an excerpt of
  `blinky_esp32_no_overlay.log`: lines 1-16 (configure), the `FAILED:` line,
  the compiler's messages (lines 114-172) and the last two lines; the
  compiler's command line (line 113, one very long line) and the other files
  ninja compiled in parallel are left out.
- `devicetree_generated.h` is 22,296 lines on the Nucleo, so only an
  excerpt is kept: the `.excerpt.h` files hold whole lines copied unchanged,
  with a comment giving each group's line numbers in the generated file.
- The `zephyr.dts` files are complete and unchanged.

## The firmware check

Board targets in Zephyr 4.5: `nucleo_f401re` and `esp32_devkitc/esp32/procpu`.
`python3 tools/build_lesson.py lessons/B05-devicetree` builds everything in
`firmware.toml` (blinky for the Nucleo, for the ESP32 with the overlay, and
for native_sim, where it checks the boot banner and the `LED state:` lines).
The two failing builds above are not in it.

Last run, 2026-12-17: 3 of 3 builds pass; native_sim prints
`*** Booting Zephyr OS build v4.5.0 ***`, `LED state: OFF` and
`LED state: ON`.
