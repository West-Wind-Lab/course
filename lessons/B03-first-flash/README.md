# B03: First flash, on both boards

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
west build -p always -b native_sim lessons/B03-first-flash/blinky -t run
```

You should see, among other lines:

```text
*** Booting Zephyr OS build v4.5.0 ***
LED state: OFF
LED state: ON
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/B03-first-flash/blinky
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/B03-first-flash/blinky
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
[B03-first-flash.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B03-first-flash.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B03-first-flash
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `blinky/` (`src/main.c`, `CMakeLists.txt`, `prj.conf`, `README.rst`, `tests.yaml`, `boards/nrf54h20dk_nrf54h20_cpuppr.overlay`) | Zephyr's `samples/basic/blinky`, the whole folder copied unchanged from tag v4.5.0 |
| `blinky/boards/esp32_devkitc_esp32_procpu.overlay` | written for this video: an external LED on GPIO 2, named `led0`. Zephyr picks it up by its name (the board target with `/` turned into `_`), so no `-D` option is needed |
| `boards/nucleo_f401re/board.cmake`, `boards/nucleo_f401re/nucleo_f401re.dts` | Zephyr's `boards/st/nucleo_f401re/`, unchanged, v4.5.0 (runners; console UART and its speed) |
| `boards/esp32_devkitc/board.cmake`, `boards/esp32_devkitc/esp32_devkitc_procpu.dts` | Zephyr's `boards/espressif/esp32_devkitc/`, unchanged, v4.5.0 |
| `captured/` | the terminal output the video shows, captured in the Docker image (see below) |

The upstream files are Apache-2.0, as their headers say.

Wiring for the ESP32's LED: GPIO 2, a 330 ohm resistor, the LED's long leg
(anode); the short leg (cathode) to GND. GPIO 2 is a strapping pin that must
not be pulled high while the chip enters download mode; an LED to GND keeps it
low, which is safe. Lessons B01 and B05 use the same pin.

Board targets in Zephyr 4.5: `nucleo_f401re` (full: `nucleo_f401re/stm32f401xe`)
and `esp32_devkitc/esp32/procpu`.

## Facts the video states, and where they come from (v4.5.0)

- Runners: `boards/st/nucleo_f401re/board.cmake` includes
  `stm32cubeprogrammer`, `openocd-stm32` (which includes `openocd`) and
  `jlink`; the first sets the flasher, so `west flash` uses
  STM32CubeProgrammer (`--port=swd --reset-mode=hw`) and `west debug` uses
  OpenOCD. The ESP32's `board.cmake` includes `esp32.board.cmake` (flasher:
  the `esp32` runner, which calls esptool; default flash baud 921600) and
  `openocd.board.cmake` (debugging, which needs an external JTAG adapter on
  the DevKitC). `captured/flash-context-*.txt` shows the same.
- The STM32CubeProgrammer runner looks for `STM32_Programmer_CLI` on PATH,
  then in `~/STMicroelectronics/STM32Cube/STM32CubeProgrammer/bin` on Linux
  (`scripts/west_commands/runners/stm32cubeprogrammer.py`).
- Consoles: the Nucleo's `chosen` console is `usart2` (PA2/PA3, wired to the
  ST-LINK's virtual COM port, `/dev/ttyACM0` in the board docs) at 115200;
  the ESP32's is `uart0` at 115200 through the board's USB-to-UART bridge.
- Blobs: `modules/hal/espressif/zephyr/module.yml` lists each library with a
  URL and a SHA-256; in 4.5 they are linked only for Wi-Fi and Bluetooth
  (`zephyr/esp32/CMakeLists.txt`, `esp_blobs_link`), so blinky builds without
  them. The board docs say to run `west blobs fetch hal_espressif` after
  `west update`.
- Simple boot: without sysbuild, the ESP32 image is written at 0x1000 with
  no second-stage bootloader (`captured/flash-esp32-without-board.txt`
  shows the esptool command line).
- `esp32_devkitc_wroom` and `esp32_devkitc_wrover` were merged into
  `esp32_devkitc` in 4.2 (migration guide 4.2) and their aliases removed in
  4.5 (release notes and migration guide 4.5).
- `west build` defaults to `build.pristine = never`; a bare `-p` means
  `always`; `auto` makes a pristine build only when the board or the source
  folder changes, not when a new file such as an overlay appears.
- udev: `doc/develop/beyond-GSG.rst` and `doc/develop/toolchains/zephyr_sdk.rst`
  (copy `60-openocd.rules` from the SDK's host tools,
  `~/zephyr-sdk-<version>/hosttools/sysroots/x86_64-pokysdk-linux/usr/share/openocd/contrib/`,
  into `/etc/udev/rules.d`, then `sudo udevadm control --reload`).

## captured/

Every terminal line the video shows is copied from these files (paths
shortened to `...`, long lines wrapped, and an "excerpt" tag on the window
where lines were left out). They were captured on 2026-12-17 in the Docker
image (`westwind`, workspace `/opt/zephyrproject`, `HOME=/tmp`), from a copy
of `blinky/` in a scratch workspace:

| File | Command |
|------|---------|
| `west-boards-count.txt` | `west boards \| wc -l` |
| `west-boards-n-nucleo_f4.txt` | `west boards -n nucleo_f4` |
| `west-boards-a-esp32_devkitc.txt`, `west-boards-a-nucleo_f401re.txt` | `west boards -a -n ...` |
| `build-old-name-esp32_devkitc_wroom.txt` | `west build -p always -b esp32_devkitc_wroom/esp32/procpu blinky` |
| `build-no-qualifiers-esp32_devkitc.txt` | `west build -p always -b esp32_devkitc blinky` |
| `build-nucleo-pristine.txt` | `west build -p always -b nucleo_f401re blinky` |
| `build-esp32-same-folder-no-pristine.txt` | then `west build -b esp32_devkitc/esp32/procpu blinky` |
| `build-esp32-pristine-no-overlay.txt` | then with `-p always`, before the overlay existed |
| `build-esp32-overlay-added-no-pristine.txt` | the overlay added, rebuilt without `-p` |
| `build-esp32-overlay-pristine.txt` | rebuilt with `-p always` |
| `west-blobs-list-esp32.txt` | `west blobs list hal_espressif -f "{status} {path}"`, the `lib/esp32/` lines |
| `module-yml-libphy-esp32.txt` | the `libphy.a` entry of hal_espressif's `module.yml` |
| `flash-context-nucleo.txt`, `flash-context-esp32.txt` | `west flash --context` |
| `flash-nucleo-without-stm32cubeprogrammer.txt` | `west flash` with no STM32CubeProgrammer installed |
| `flash-esp32-without-board.txt` | `west flash` with no board attached |

No board was attached, so nothing here is flash or serial output from a board.
The serial console in the video shows blinky's own lines, checked on
native_sim by `tools/build_lesson.py` (`expect` in `firmware.toml`).

`python3 tools/build_lesson.py lessons/B03-first-flash` builds everything
listed in `firmware.toml`. Last run, 2026-12-17: 3 of 3 builds pass (blinky
for `nucleo_f401re`, for `esp32_devkitc/esp32/procpu` with the overlay found
by name, and for `native_sim`, which prints the boot banner and `LED state:
OFF` / `LED state: ON`).
