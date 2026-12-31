# B14: I2C and the sensor API

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below. Every line the program logs starts with `<inf> app: `; the log
panels leave it out to fit the lines on one row, and their title says so.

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
west build -p always -b native_sim lessons/B14-i2c-sensor-api/sensor -t run
```

You should see, among other lines:

```text
reading adt7420@48
temperature: val1 21, val2 250000
temperature 21.25 C
no humidity on this sensor
no pressure on this sensor
temperature 22.00 C
```

```bash
west build -p always -b native_sim lessons/B14-i2c-sensor-api/sensor -t run -- -DEXTRA_CONF_FILE=../experiments/cold.conf
```

You should see, among other lines:

```text
temperature 1.00 C
temperature: val1 0, val2 -250000
temperature -0.25 C
```

```bash
west build -p always -b native_sim lessons/B14-i2c-sensor-api/sensor -- '-DEXTRA_CONF_FILE=../experiments/shell.conf;../experiments/stdin.conf'
build/zephyr/zephyr.exe
```

Type at its prompt:

```text
sensor get adt7420@48
i2c scan i2c@100
i2c read_byte i2c@100 48 0b
```

You should see, among other lines:

```text
(21.000000)
0 devices found on i2c@100
<err> ADT7420: Unexpected msg0 length: 0
Output: 0xcb
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/B14-i2c-sensor-api/sensor
west build -p always -b nucleo_f401re lessons/B14-i2c-sensor-api/sensor -- -DEXTRA_CONF_FILE=../experiments/shell.conf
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/B14-i2c-sensor-api/sensor
west build -p always -b esp32_devkitc/esp32/procpu lessons/B14-i2c-sensor-api/sensor -- -DEXTRA_CONF_FILE=../experiments/shell.conf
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
[B14-i2c-sensor-api.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B14-i2c-sensor-api.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B14-i2c-sensor-api
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

One app, `sensor/`, for every board:

| Path | What it is |
|------|------------|
| `sensor/src/main.c` | the sensor the devicetree alias `ambient` names; `device_is_ready()`, then once a second (`CONFIG_SENSOR_READINGS` times, 5) one `sensor_sample_fetch()` and a `sensor_channel_get()` for each of temperature, humidity and pressure; a channel the driver answers `-ENOTSUP` for is reported once ("no humidity on this sensor"); each value is logged as its two parts (`val1`, `val2`) and as a number with `sensor_value_to_milli()` |
| `sensor/src/stand_in.c` | native_sim only (`CONFIG_SENSOR_STAND_IN`, which depends on `CONFIG_EMUL`): a thread that sets the emulated chip's temperature once a second with `emul_sensor_backend_set_channel()`, from `CONFIG_SENSOR_STAND_IN_START_MILLI` (21.000) in steps of `CONFIG_SENSOR_STAND_IN_STEP_MILLI` (0.250); its priority (-1) is above `main()`'s, so each value is in place before the reading |
| `sensor/Kconfig` | the app's options above |
| `sensor/CMakeLists.txt` | `main.c`, and `stand_in.c` when `CONFIG_SENSOR_STAND_IN` is set |
| `sensor/prj.conf` | `CONFIG_SENSOR`, logging; nothing turns the drivers on: their options follow the devicetree |
| `sensor/boards/native_sim.overlay`, `native_sim.conf` | an ADT7420 (`adi,adt7420`) at address 0x48 on native_sim's emulated bus `i2c0`, aliased `ambient`; `CONFIG_EMUL`, so Zephyr's ADT7420 emulator answers at that address |
| `sensor/boards/nucleo_f401re.overlay` | a BME280 (`bosch,bme280`) at 0x76 on `arduino_i2c` (I2C1: SCL on D15/PB8, SDA on D14/PB9) |
| `sensor/boards/esp32_devkitc_esp32_procpu.overlay` | a BME280 at 0x76 on `i2c0` (SDA on GPIO21, SCL on GPIO22) |
| `experiments/shell.conf` | the shell with its I2C and sensor commands, no readings of its own |
| `experiments/stdin.conf` | native_sim: the console on the program's input and output, so commands can be piped in |
| `experiments/cold.conf` | a colder room: from 1.000 degree down in steps of 0.250, six readings |
| `firmware.toml` | the builds `tools/build_lesson.py` checks; the shell build gets its commands on its input (`input` in `tools/build_lesson.py`) |
| `capture.sh` | makes the logs and generated files below, and copies the Zephyr files |

To try it on native_sim (in the container, from this lesson's folder):

```
west build -b native_sim sensor
build/zephyr/zephyr.exe --stop_at=5
west build -b native_sim -d build-shell sensor -- \
  -DEXTRA_CONF_FILE="../experiments/shell.conf;../experiments/stdin.conf"
build-shell/zephyr/zephyr.exe     # then type: i2c read_byte i2c@100 48 0b
```

On the boards: a BME280 breakout, four wires: VIN to 3V3, GND to GND, SCL
and SDA to the pins above. Most breakouts carry their own pull-up
resistors. If the breakout ties the chip's SDO pin high, its address is
0x77: change `reg` and the node name in the overlay (`i2c scan` in the
shell build shows which). A BMP280 (no humidity) looks the same: its ID
register 0xD0 reads 0x58 instead of 0x60, and the app prints "no humidity
on this sensor".

What the runs show, and why:

- The readings: 21.00, 21.25, 21.50, 21.75, 22.00 degrees, 1010 ms apart
  (`k_msleep(1000)` on native_sim's 10 ms tick: 100 ticks and one more, as
  in B12). The ADT7420 measures temperature only: its driver's
  `channel_get` answers `-ENOTSUP` for anything else.
- The cold run, below zero: -0.25 degrees is `val1 0, val2 -250000`; both
  parts carry the sign (`sensor.h`: val2 is "in one-millionth parts"), so
  `"%d.%06d"` prints `0.-250000`, and with `abs(val2)` it loses the minus
  sign. `sensor_value_to_milli()` gives -250.
- The shell: `sensor get adt7420@48` prints 21.000000 (typed first, inside
  the room's first second). `i2c scan i2c@100` finds nothing, and the
  emulator logs `Unexpected msg0 length: 0` twice: the scan sends each
  address with no data (`i2c_shell.c`, `msgs[0].len = 0U`), a real chip
  acknowledges that, the emulated one refuses any transfer that does not
  start with a register number. `i2c read_byte i2c@100 48 0b` prints
  `Output: 0xcb`: the ID register (`ADT7420_REG_ID`, 0x0B) and the value
  the driver checks at start-up (`ADT7420_DEFAULT_ID`). `device list`:
  the bus and the chip, both READY.

What the boards will print (not run on a board: from the code): the
BME280's driver gives temperature, humidity and pressure (in kPa, the
sensor API's unit), so the app logs all three once a second; on a BMP280,
humidity is `-ENOTSUP`. With the wrong address or no chip on the wires, the
driver's start-up fails its chip ID check and the app logs
`bme280@76 is not ready`.

## Zephyr v4.5.0 and its modules, copied unchanged

Under `zephyr/` and `modules/`, at their upstream paths (Zephyr tag
v4.5.0 and the module revisions its west manifest pins, under the licences
their headers say), copied by `capture.sh` from the image:

- `zephyr/include/zephyr/drivers/sensor.h`: `struct sensor_value` (val1,
  the integer part; val2, millionths), `sensor_value_to_milli()`.
- `zephyr/include/zephyr/drivers/i2c.h`; `zephyr/include/zephyr/dt-bindings/i2c/i2c.h`:
  `I2C_BITRATE_STANDARD` (100 kHz) and `I2C_BITRATE_FAST` (400 kHz).
- `zephyr/drivers/sensor/adi/adt7420/`: the driver (`adt7420.c`:
  `sample_fetch` reads the temperature register, `channel_get` converts
  it or answers `-ENOTSUP`, start-up checks the ID register), `adt7420.h`
  (`ADT7420_REG_ID` 0x0B, `ADT7420_DEFAULT_ID` 0xCB), the emulator
  (`adt7420_emul.c`: an array of registers) and `Kconfig` (`default y`,
  `depends on DT_HAS_ADI_ADT7420_ENABLED ...`).
- `zephyr/drivers/sensor/bosch/bme280/`: `bme280.c` (`channel_get`:
  humidity `-ENOTSUP` on a BMP280), `bme280.h` (`BME280_REG_ID` 0xD0,
  `BME280_CHIP_ID` 0x60, `BMP280_CHIP_ID_MP` 0x58), `Kconfig`.
- `zephyr/drivers/i2c/i2c_shell.c` (`i2c scan`, `i2c read_byte`),
  `i2c_emul.c` (the emulated controller).
- `zephyr/dts/bindings/sensor/adi,adt7420.yaml`, `bosch,bme280-i2c.yaml`.
- `zephyr/boards/native/native_sim/native_sim.dts`: `i2c0: i2c@100`, a
  `zephyr,i2c-emul-controller` at 100 kHz.
- `zephyr/boards/st/nucleo_f401re/nucleo_f401re.dts`: `i2c1` on PB8/PB9 at
  400 kHz; `arduino_r3_connector.dtsi`: `arduino_i2c` is `i2c1`, D14 is
  PB9 and D15 is PB8.
- `zephyr/boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts` and
  `esp32_devkitc-pinctrl.dtsi`: `i2c0` at 100 kHz, SDA on GPIO21, SCL on
  GPIO22, with pull-ups.
- `modules/hal/stm32/dts/st/f4/stm32f401r(d-e)tx-pinctrl.dtsi`:
  `i2c1_scl_pb8`, `i2c1_sda_pb9`.

From the chips' datasheets, not from Zephyr's files: the ADT7420's two
address pins pick 0x48 to 0x4B, and the BME280's SDO pin picks 0x76 or
0x77.

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from
`/opt/zephyrproject`, with the app mounted as `sensor`, `experiments/` as
`/opt/zephyrproject/experiments` and the build folder as
`/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. Logs are the output with the terminal colour codes
removed, nothing else changed. The time stamps are simulated time.

| Build | Run | Output kept here |
|-------|-----|------------------|
| `sim` (native_sim) | 5 simulated seconds | `logs/sim.log`, `logs/sim.run.txt` |
| `cold` (`cold.conf`) | 6 simulated seconds | `logs/cold.log`, `logs/cold.run.txt` |
| `shell` (`shell.conf`, `stdin.conf`) | 3 simulated seconds, the commands typed on its input 0.3 s apart | `logs/shell.log`, `logs/shell.run.txt` |
| `nucleo_f401re`, `esp32` | | `logs/nucleo_f401re.log`, `logs/esp32.log` |
| `shell_nucleo_f401re`, `shell_esp32` (`shell.conf`) | | `logs/shell_*.log` |

- `generated/*/config-sensor.txt` are the I2C, sensor, driver, emulator,
  tick and app lines of the build's `.config`, as `grep -n` prints them,
  with their line numbers.
- `generated/*/zephyr.dts` are the final devicetrees of the native_sim,
  Nucleo and ESP32 builds.

To make them again: `bash lessons/B14-i2c-sensor-api/capture.sh` from the
repository root.
