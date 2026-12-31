# B07: Describe, enable, use: your first overlay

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
west build -p always -b native_sim lessons/B07-first-overlay/led_button -t run
```

You should see, among other lines:

```text
*** Booting Zephyr OS build v4.5.0 ***
Ready on native_sim/native: press the button
Button released
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/B07-first-overlay/led_button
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/B07-first-overlay/led_button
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
[B07-first-overlay.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B07-first-overlay.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B07-first-overlay
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

| Path | What it is |
|------|------------|
| `led_button/` | the app: `src/main.c` (the LED follows the button, through the aliases `led0` and `sw0`), `prj.conf` (`CONFIG_GPIO=y`), `CMakeLists.txt` |
| `led_button/boards/esp32_devkitc_esp32_procpu.overlay` | the overlay of the video: an LED on GPIO 2 and a push button on GPIO 4 (pull-up, active low), merged into the board's `buttons` node, with the aliases `led0` and `sw0` |
| `led_button/boards/native_sim.overlay` | a button for native_sim, on the emulated GPIO controller (pin 1), as `sw0` |
| `experiments/prj_without_gpio.conf` | `prj.conf` without its line, for the link error |
| `experiments/esp32_typo.overlay` | the ESP32 overlay with one letter missing in the `sw0` line; `capture.sh` makes the same change with `sed` |
| `experiments/nucleo_led1.overlay` | the answer to "your turn": a second LED on the Nucleo's Arduino pin D4 (PB5), alias `led1` |
| `firmware.toml` | the builds `tools/build_lesson.py` checks (the three that must pass) |
| `capture.sh` | makes the logs and generated files below |

The pins: GPIO 2 and GPIO 4 are free on the ESP32-DevKitC (the board file
reserves 6-11, 16-17, 20, 24 and 28-31 of gpio0); GPIO 0 is the BOOT
button, already `sw0` in the board file. D4 on the Nucleo's Arduino header
is PB5 (`arduino_r3_connector.dtsi`), used by no other node.

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (tag v4.5.0, Apache-2.0 as their
headers say): `boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts`,
`boards/st/nucleo_f401re/nucleo_f401re.dts`, `include/zephyr/device.h`
(the comment above `DEVICE_DT_GET` on the `__device_dts_ord_<N>` error),
`include/zephyr/drivers/gpio.h` (`GPIO_DT_SPEC_GET`'s `.port` line),
`drivers/gpio/Kconfig`, `drivers/gpio/Kconfig.esp32` (`GPIO_ESP32`: default
y, depends on `DT_HAS_ESPRESSIF_ESP32_GPIO_ENABLED`),
`drivers/gpio/Kconfig.stm32`, `dts/bindings/input/gpio-keys.yaml`,
`dts/bindings/led/gpio-leds.yaml`, `cmake/modules/configuration_files.cmake`
(where the build looks for board overlays, and why `app.overlay` is then
skipped).

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from
`/opt/zephyrproject`, with the app mounted as
`/opt/zephyrproject/led_button`, `experiments/` as
`/opt/zephyrproject/experiments` and the build folder as
`/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. The logs are the builds' output with the terminal
colour codes removed, nothing else changed.

| Command (from `/opt/zephyrproject`) | Output kept here |
|---------|------------------|
| `west build -b nucleo_f401re led_button` | `logs/led_button_nucleo_f401re.log`, `generated/led_button_nucleo_f401re/` |
| `west build -b esp32_devkitc/esp32/procpu led_button`, the app without `boards/` (fails on purpose) | `logs/led_button_esp32_no_overlay.log` |
| `west build -b esp32_devkitc/esp32/procpu led_button` | `logs/led_button_esp32.log`, `generated/led_button_esp32/` |
| the same, with `sw0 = &ext_buton;` in the overlay (fails on purpose) | `logs/typo_esp32.log` |
| `west build -b native_sim led_button`, then `zephyr.exe --stop_at=3` | `logs/led_button_native_sim.log`, `logs/led_button_native_sim.run.txt` |
| `west build -b nucleo_f401re led_button -- -DCONF_FILE=../experiments/prj_without_gpio.conf` (fails on purpose) | `logs/no_gpio_nucleo_f401re.log`, `generated/no_gpio_nucleo_f401re/` |
| `west build -b nucleo_f401re led_button -- -DEXTRA_DTC_OVERLAY_FILE=../experiments/nucleo_led1.overlay` | `logs/led1_nucleo_f401re.log`, `generated/led1_nucleo_f401re/` |

- `generated/*/zephyr.dts` are complete and unchanged.
- `generated/*/config-gpio.txt` are the lines of the build's `.config` that
  `grep -n "^CONFIG_GPIO\|CONFIG_GPIO is not set"` prints, with their line
  numbers.
- `devicetree_generated.h` is some 20,000 lines, so only an excerpt is
  kept: `generated/no_gpio_nucleo_f401re/devicetree_generated.excerpt.h`
  holds whole lines of its first comment (the node ordering), copied
  unchanged, with a comment giving their line numbers.
