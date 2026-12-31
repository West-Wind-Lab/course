# B16: Reading build errors, a field guide

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below. Long log lines wrap as a terminal would wrap them; a "..." line
marks lines left out of a panel.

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
west build -p always -b native_sim lessons/B16-build-errors/field -t run
```

You should see, among other lines:

```text
buffer: 4 KB
LED on
LED off
```

```bash
west build -p always -b native_sim lessons/B16-build-errors/field -t run -- -DEXTRA_CONF_FILE=../experiments/no_blink.conf
```

You should see, among other lines:

```text
buffer: 4 KB
blinking is off
```

```bash
west build -p always -b native_sim lessons/B16-build-errors/field -t run -- -DEXTRA_CONF_FILE=../experiments/big_buffer.conf
```

You should see, among other lines:

```text
buffer: 128 KB
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/B16-build-errors/field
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/B16-build-errors/field
west build -p always -b esp32_devkitc/esp32/procpu lessons/B16-build-errors/field -- -DEXTRA_CONF_FILE=../experiments/big_buffer.conf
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
[B16-build-errors.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B16-build-errors.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B16-build-errors
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

One app, `field/`, for every board, and one mistake per experiment:

| Path | What it is |
|------|------------|
| `field/src/main.c` | B05's blinky with two extras: `hwinfo_get_device_id()` (the chip's unique ID, printed in hex) and a buffer of `CONFIG_FIELD_BUFFER_KB` kilobytes it clears at start; then the LED (alias `led0`) on and off every `CONFIG_FIELD_BLINK_MS`, inside `IS_ENABLED(CONFIG_FIELD_BLINK)` |
| `field/Kconfig` | `FIELD_BUFFER_KB` (4), `FIELD_BLINK` (y), `FIELD_BLINK_MS` (500). `FIELD_BLINK_MS` has no `depends on FIELD_BLINK`: code inside `IS_ENABLED()` is still compiled, so the option must always exist (the `depends` build below shows the error) |
| `field/prj.conf` | `CONFIG_GPIO`, `CONFIG_HWINFO` |
| `field/boards/esp32_devkitc_esp32_procpu.overlay` | B07's LED on GPIO2 (330 ohm to GND), aliased `led0` (the ESP32-DevKitC has no LED alias of its own) |
| `experiments/typo.conf` | `CONFIG_HW_INFO=y`: the option is `CONFIG_HWINFO` |
| `experiments/emul.conf` | `CONFIG_GPIO_EMUL=y` on a board without an emulated GPIO node |
| `experiments/semicolon.overlay` | an alias line without its semicolon |
| `experiments/label.overlay` | an alias to `&green_led_3` (the Nucleo has `green_led_2`) |
| `experiments/no_blink.conf` | `CONFIG_FIELD_BLINK=n` |
| `experiments/prj_without_gpio.conf`, `prj_without_hwinfo.conf` | prj.conf without one of its two lines (used as `CONF_FILE`, in place of prj.conf) |
| `experiments/big_buffer.conf` | `CONFIG_FIELD_BUFFER_KB=128`, more than the STM32F401's 96 KB of RAM |
| `firmware.toml` | the builds `tools/build_lesson.py` checks (only the ones that must pass) |
| `capture.sh` | makes the logs and generated files below, and copies the Zephyr files |

Three builds use a copy of the app with one line changed (capture.sh's
`variant()`, checked with grep): `no_include` (main.c without `#include
<zephyr/drivers/hwinfo.h>`), `alias` (main.c with `DT_ALIAS(led1)`, which the
Nucleo does not have) and `depends` (Kconfig with `depends on FIELD_BLINK`
under `FIELD_BLINK_MS`). The changed files are kept in `variants/<build>/`;
the video draws its change on the real main.c.

To try it on native_sim (in the container, from this lesson's folder):

```
west build -b native_sim field
build/zephyr/zephyr.exe --stop_at=2 --device_id=45078
```

Without `--device_id`, native_sim's hwinfo driver takes the ID from the
host's `gethostid()`; 45078 is 0x0000b016, printed as `00 00 b0 16`.

## What each build shows

| Build | Stage | The line that names the cause |
|-------|-------|-------------------------------|
| `board_typo` (`-b nucleo_f401`) | configure | `No board named 'nucleo_f401' found.  Did you mean:` nucleo_f401re, nucleo_f413zh, nucleo_f412zg |
| `kconfig_typo` | configure | `typo.conf:2: warning: attempt to assign the value 'y' to the undefined symbol HW_INFO`, then `error: Aborting due to Kconfig warnings` |
| `emul` | none: it builds | `warning: GPIO_EMUL ... was assigned the value 'y' but got the value 'n'. Check these unsatisfied dependencies: DT_HAS_ZEPHYR_GPIO_EMUL_ENABLED (=n)`. kconfig.py turns every other Kconfig warning into an error and keeps this kind a warning ("Keep that one as just a warning for now"), so the program is built without the option |
| `semicolon` | configure | `devicetree error: ./../experiments/semicolon.overlay:5 (column 2): parse error: expected ';' or ','` (line 5 is the brace after the line that lacks it) |
| `label` | configure | `devicetree error: /aliases: undefined node label 'green_led_3'` |
| `stale` (the Nucleo's folder, then `-b esp32_devkitc/esp32/procpu`) | west, before CMake | `Build directory /opt/zephyrproject/build targets board nucleo_f401re, but board esp32_devkitc/esp32/procpu was specified.`; `pristine` (the same with `-p`) builds |
| `no_include` | compile | `main.c:20:9: error: unknown type name 'ssize_t'` (the header brought the type), then `implicit declaration of function 'hwinfo_get_device_id'` and the type again on line 23 |
| `alias` | compile | `device.h:102:41: error: '__device_dts_ord_DT_N_ALIAS_led1_P_gpios_IDX_0_PH_ORD' undeclared`, the macro notes down to `main.c:15:57`, and `did you mean 'DT_N_S_leds_S_led_2_P_gpios_IDX_0_VAL_pin'` |
| `depends` | compile | `main.c:43:26: error: 'CONFIG_FIELD_BLINK_MS' undeclared ... did you mean 'CONFIG_FIELD_BUFFER_KB'?`; `no_blink` (the same config, the app's own Kconfig) builds |
| `no_gpio` | link | `main.c:46: undefined reference to `__device_dts_ord_28'`: node 28 is `/soc/pin-controller@40020000/gpio@40020000` (GPIOA), whose driver CONFIG_GPIO builds |
| `no_gpio_doctor` (`-DZEPHYR_SCA_VARIANT=dtdoctor`) | link | DT Doctor's box: `'gpioa: ...' is enabled but no driver appears to be available for it`, and options to try, `CONFIG_GPIO=y` among them |
| `alias_doctor` (the same variant) | compile | the alias errors at `main.c:15:40`, without the macro notes |
| `no_hwinfo` | link | `syscalls/hwinfo.h:35: undefined reference to `z_impl_hwinfo_get_device_id'` (the system call's implementation, in `hwinfo_stm32.c`, built with `HWINFO_STM32` inside `if HWINFO`) |
| `big_f401` | link | `section `bss' will not fit in region `RAM'`, `region `RAM' overflowed by 37376 bytes`: 131072 + 4608 (the rest of the program's RAM) - 98304 |
| `big_esp32`, `big_sim` | builds | the ESP32's `dram0_0_seg` at 143136 B of 192 KB (72.80%); native_sim runs on the computer |

Not captured: missing blobs and flashing errors. Blobs: on the ESP32 only
Wi-Fi and Bluetooth need them (`drivers/wifi/CMakeLists.txt`:
`zephyr_blobs_verify(MODULE hal_espressif REQUIRED)`; the message is in
`cmake/modules/extensions.cmake`: "Blob for path ... missing. Update with:
west blobs fetch"). Flashing errors need a board on the cable (B17).

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (Zephyr tag v4.5.0, Apache 2.0),
copied by `capture.sh` from the image:

- `cmake/modules/boards.cmake` ("No board named ... Did you mean"),
  `cmake/modules/extensions.cmake` (`zephyr_blobs_verify()`).
- `scripts/kconfig/kconfig.py` (warnings turned into errors, except "got
  a different value"), `scripts/west_commands/build.py` ("targets board
  ..."), `scripts/dts/dtdoctor_analyzer.py`, `doc/develop/sca/dtdoctor.rst`.
- `drivers/gpio/Kconfig.emul` (`depends on DT_HAS_ZEPHYR_GPIO_EMUL_ENABLED`).
- `include/zephyr/drivers/hwinfo.h`, `drivers/hwinfo/Kconfig`,
  `Kconfig.stm32`, `Kconfig.esp32`, `Kconfig.native`, `hwinfo_stm32.c`,
  `hwinfo_weak_impl.c`, `hwinfo_native.c` (the `device_id` option).
- `include/zephyr/device.h` (`DEVICE_NAME_GET`), `include/zephyr/devicetree.h`
  (`DT_ALIAS`), `include/zephyr/drivers/gpio.h` (`GPIO_DT_SPEC_GET`).
- `boards/st/nucleo_f401re/nucleo_f401re.dts` (`green_led_2`, `led0`),
  `dts/arm/st/f4/stm32f401.dtsi`, `stm32f401Xe.dtsi` (`sram0`: 96 KB).
- `drivers/wifi/CMakeLists.txt` (the blobs check for Wi-Fi).

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from `/opt/zephyrproject`, with
the app mounted as `field`, `experiments/` as `/opt/zephyrproject/experiments`
and the build folder as `/opt/zephyrproject/build`, so the paths in the logs
read like a user's workspace application. Logs are the output with the
terminal colour codes removed, nothing else changed: `logs/<build>.log` for
each build in the table above, plus `sim.log`, `nucleo_f401re.log`,
`esp32.log` (the app as it should be), `stale_first.log` (the Nucleo build
before `stale`), `no_blink.log`, and `sim.run.txt` (2 simulated seconds of the
native_sim build).

- `generated/*/config-field.txt` are the GPIO, HWINFO, app and RAM lines of
  each build's `.config`, as `grep -n` prints them.
- `generated/{sim,nucleo_f401re,esp32}/zephyr.dts` are the final
  devicetrees.
- `generated/no_gpio/ordinals.txt` is the node list at the top of the
  GPIO-less build's `devicetree_generated.h` (some 20,000 lines), with its
  line numbers: line 39 is `28  /soc/pin-controller@40020000/gpio@40020000`.

To make them again: `bash lessons/B16-build-errors/capture.sh` from the
repository root.
