# B18: Project: a two-board desk monitor

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below. The graphs plot the readings of the native_sim runs, and their
alarm strips are those runs' own alarm lines.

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
west build -p always -b native_sim lessons/B18-desk-monitor/monitor -t run
```

You should see, among other lines:

```text
desk monitor on native_sim/native
reading 1: 24.00 C
4 readings: lowest 24.00, highest 25.50 C
too warm: alarm LED on
8 readings: lowest 25.25, highest 27.00 C
cool again: alarm LED off
```

```bash
west build -p always -b native_sim lessons/B18-desk-monitor/monitor -t run -- -DEXTRA_CONF_FILE=../experiments/no_hysteresis.conf
```

You should see, among other lines:

```text
reading 9: 25.75 C
reading 10: 26.25 C
reading 11: 25.50 C
cool again: alarm LED off
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/B18-desk-monitor/monitor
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/B18-desk-monitor/monitor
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
[B18-desk-monitor.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B18-desk-monitor.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B18-desk-monitor
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

One app, `monitor/`, for every board, from one source:

| Path | What it is |
|------|------------|
| `monitor/src/board.c` | the only file of the app that asks the devicetree: the sensor (`ambient`) and the two LEDs (`status-led`, `alarm-led`), by alias; two `BUILD_ASSERT`s stop the build, with a sentence that says what is missing, on a board without them |
| `monitor/src/monitor.h` | what the files share: the three parts, `struct reading` (its number and the temperature in thousandths of a degree), the queue `readings`, and `CELSIUS_FMT`/`CELSIUS()` (a temperature as "24.50", the sign kept apart as in B14) |
| `monitor/src/reader.c` | the reading thread (priority 5): a periodic `k_timer` of `CONFIG_MONITOR_PERIOD_MS` (1000), waited for with `k_timer_status_sync()` (B12); `sensor_sample_fetch()` and `sensor_channel_get()` for the temperature (B14); `k_msgq_put()` with `K_NO_WAIT` into a queue of 4 (B13), with a warning when it is full |
| `monitor/src/main.c` | `main()`: takes each reading from the queue, updates the lowest, the highest and the count under a mutex (B11), logs the reading, and switches the alarm LED: on above `CONFIG_MONITOR_ALARM_MILLI` (26000), off only below it minus `CONFIG_MONITOR_HYSTERESIS_MILLI` (1000), as it was in between (`alarm_after()`); a `k_timer` whose expiry function toggles the status LED every 500 ms; `on_key()`, an input callback (B08) that logs the lowest and highest since the last press and starts again |
| `monitor/src/stand_in.c` | native_sim only (`CONFIG_MONITOR_STAND_IN`): a warm afternoon for the emulated ADT7420 (as in B14), 14 temperatures from a list, each set half a period before its reading |
| `monitor/src/finger_sim.c` | native_sim only: a timer presses the emulated button at 4.5 s and at 12.5 s, 200 ms each (as in B08) |
| `monitor/Kconfig` | the app's options above; `MONITOR_STAND_IN` depends on `EMUL && GPIO_EMUL`, so only native_sim compiles the two stand-ins |
| `monitor/CMakeLists.txt` | `main.c`, `reader.c`, `board.c`, and the stand-ins with `target_sources_ifdef()` |
| `monitor/prj.conf` | the same for every board: GPIO, the sensor API, the input subsystem, logging |
| `monitor/boards/native_sim.overlay`, `native_sim.conf` | B14's ADT7420 at 0x48 on the emulated bus (`CONFIG_EMUL`), the board's `led0` as the status LED, an alarm LED on the emulated GPIO controller's pin 2, B08's button on pin 1 (gpio-keys) |
| `monitor/boards/nucleo_f401re.overlay` | B14's BME280 at 0x76 on `arduino_i2c` (SCL D15/PB8, SDA D14/PB9), LD2 (`green_led_2`) as the status LED, a red LED with a resistor on D7 (PA8) as the alarm LED; the blue button B1 is already a gpio-keys key |
| `monitor/boards/esp32_devkitc_esp32_procpu.overlay` | the BME280 on `i2c0` (SDA GPIO21, SCL GPIO22), B07's LED on GPIO 2 as the status LED, a red LED with a resistor on GPIO 25 as the alarm LED, B08's button on GPIO 4 (the BOOT button, GPIO 0, is a gpio-keys key too) |
| `experiments/no_hysteresis.conf` | `CONFIG_MONITOR_HYSTERESIS_MILLI=0`: the alarm ends as soon as the temperature is not above the line |
| `firmware.toml` | the builds `tools/build_lesson.py` checks, with the lines the two native_sim runs must print |
| `capture.sh` | makes the logs and generated files below, and copies the Zephyr files |

To try it on native_sim (in the container, from this lesson's folder):

```
west build -b native_sim monitor
build/zephyr/zephyr.exe --stop_at=14.5
```

On the boards: the BME280 breakout (VIN to 3V3, GND, SCL and SDA as
above; address 0x77 if the breakout ties SDO high, see B14), a red LED
with a 330 ohm resistor from the alarm pin to GND, and on the ESP32 B07's
LED and B08's button. `west build -b nucleo_f401re monitor` and
`west build -b esp32_devkitc/esp32/procpu monitor`, then `west flash`.

What the runs show, and why (native_sim's tick is 10 ms):

- The readings come at 1.01 s, 2.01 s, ...: the periodic timer's first
  expiry is one tick late (B12) and the period keeps that phase. 24.00 C up
  to 27.00 C, then down with a wobble (26.50, 25.75, 26.25, 25.50, 25.25)
  to 24.25 C.
- The presses at 4.5 s and 12.5 s are logged at 4.54 s and 12.54 s:
  gpio-keys reports a key after its debounce interval, 30 ms by default
  (`dts/bindings/input/gpio-keys.yaml`), and the input thread runs
  `on_key()` (`CONFIG_INPUT_MODE_THREAD`, the default). The first
  summary: 4 readings, 24.00 to 25.50; the second: 8 readings, 25.25 to
  27.00.
- With hysteresis (1.000 degree): the alarm comes on at reading 6 (26.50,
  above 26.00; reading 5, 26.00, is not above) and goes off at reading 13
  (24.75, below 25.00). Without it (`no_hysteresis.conf`): on at 6, off at
  9 (25.75), on at 10 (26.25), off at 11 (25.50).
- `qemu_cortex_m3` has no sensor, no LEDs and no overlay here: the first
  error is board.c's first `BUILD_ASSERT`, "static assertion failed: "no
  ambient alias: ..."" (reported at `toolchain/gcc.h`, where the macro
  is, with a note at `board.c:11:1`); the `__device_dts_ord_DT_N_ALIAS_...`
  errors of the three lookups follow.

What the boards will print (not run on a board: from the code): the first
line names the board (`CONFIG_BOARD_TARGET`: `nucleo_f401re/stm32f401xe`,
`esp32_devkitc/esp32/procpu`), then a reading a second from the BME280.
Without the sensor on its wires, its driver fails at start-up and the
reader logs `bme280@76 is not ready` (B14).

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (Zephyr tag v4.5.0, Apache 2.0),
copied by `capture.sh` from the image:

- `boards/native/native_sim/native_sim.dts` (`led0`, `gpio0`, `i2c0`),
  `boards/st/nucleo_f401re/nucleo_f401re.dts` (`green_led_2`,
  `user_button` in `gpio_keys`), `boards/espressif/esp32_devkitc/
  esp32_devkitc_procpu.dts` (the BOOT button), `boards/qemu/cortex_m3/
  qemu_cortex_m3.dts` (no LEDs, no sensor).
- `include/zephyr/devicetree.h` (`DT_HAS_ALIAS`),
  `include/zephyr/toolchain/common.h` (`BUILD_ASSERT`).
- `include/zephyr/kernel.h` ("A timer's expiry function is executed by the
  system clock interrupt handler").
- `include/zephyr/input/input.h`, `subsys/input/Kconfig` (`default
  INPUT_MODE_THREAD`), `drivers/input/input_gpio_keys.c`,
  `dts/bindings/input/gpio-keys.yaml` (`debounce-interval-ms`, 30).

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from
`/opt/zephyrproject`, with the app mounted as `monitor`, `experiments/` as
`/opt/zephyrproject/experiments` and the build folder as
`/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. Logs are the output with the terminal colour codes
removed, nothing else changed: `logs/sim.log`, `nucleo_f401re.log`,
`esp32.log`, `no_hysteresis.log`, `qemu.log`, and `sim.run.txt`,
`no_hysteresis.run.txt` (14.5 simulated seconds of each native_sim build).

- `generated/*/config-monitor.txt` are the app's, the input subsystem's,
  the emulators' and the board target's lines of each build's `.config`,
  as `grep -n` prints them.
- `generated/*/zephyr.dts` are the final devicetrees.

To make them again: `bash lessons/B18-desk-monitor/capture.sh` from the
repository root.
