# B15: PWM and ADC, a dimmer

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below. Every line the program logs starts with `<inf> `; the log panels
leave that out to fit the lines on one row.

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
west build -p always -b native_sim lessons/B15-pwm-adc-dimmer/dimmer -t run
```

You should see, among other lines:

```text
LED period 1000000 ns
knob: 12 bits, full at 3300 mV
channel 0: period 1000 cycles, pulse 0
knob 1023, 824 mV: pulse 249696 ns, 24%
channel 0: period 1000 cycles, pulse 999
knob 4095, 3299 mV: pulse 999696 ns, 99%
```

```bash
west build -p always -b native_sim lessons/B15-pwm-adc-dimmer/dimmer -t run -- -DEXTRA_CONF_FILE=../experiments/fade.conf
```

You should see, among other lines:

```text
period 1000 cycles, pulse 250
period 1000 cycles, pulse 500
period 1000 cycles, pulse 1000
```

```bash
west build -p always -b native_sim lessons/B15-pwm-adc-dimmer/dimmer -- '-DEXTRA_CONF_FILE=../experiments/shell.conf;../experiments/sim-shell.conf'
build/zephyr/zephyr.exe
```

Type at its prompt:

```text
pwm frequency pwm 0
adc_emul adc mv 0 1650
pwm usec pwm 0 1000 250
```

You should see, among other lines:

```text
Frequency: 1000000 Hz
knob 2047, 1649 mV: pulse 499696 ns, 49%
period 1000 cycles, pulse 250
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/B15-pwm-adc-dimmer/dimmer
west build -p always -b nucleo_f401re lessons/B15-pwm-adc-dimmer/dimmer -- -DEXTRA_CONF_FILE=../experiments/fade.conf
west build -p always -b nucleo_f401re lessons/B15-pwm-adc-dimmer/dimmer -- -DEXTRA_CONF_FILE=../experiments/shell.conf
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/B15-pwm-adc-dimmer/dimmer
west build -p always -b esp32_devkitc/esp32/procpu lessons/B15-pwm-adc-dimmer/dimmer -- -DEXTRA_CONF_FILE=../experiments/fade.conf
west build -p always -b esp32_devkitc/esp32/procpu lessons/B15-pwm-adc-dimmer/dimmer -- -DEXTRA_CONF_FILE=../experiments/shell.conf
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
[B15-pwm-adc-dimmer.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B15-pwm-adc-dimmer.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B15-pwm-adc-dimmer
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

One app, `dimmer/`, for every board:

| Path | What it is |
|------|------------|
| `dimmer/src/main.c` | the LED is the alias `pwm-led0` (`PWM_DT_SPEC_GET`), the knob the first `io-channels` entry of the `zephyr,user` node (`ADC_DT_SPEC_GET`). `fade()` (with `CONFIG_DIMMER_FADE`): the pulse up by period / `CONFIG_DIMMER_FADE_STEPS` every `CONFIG_DIMMER_FADE_STEP_MS`, back to 0 past the period. `follow_knob()` (otherwise): `adc_channel_setup_dt()`, `adc_sequence_init_dt()` with a 16-bit buffer, then every `CONFIG_DIMMER_INTERVAL_MS` `adc_read_dt()`, `adc_raw_to_millivolts_dt()` and `pwm_set_pulse_dt()` with period x mV / `CONFIG_DIMMER_FULL_MV` (in 64 bits), logged when the knob moves |
| `dimmer/src/fake_led.c` | native_sim only (`CONFIG_PWM_FAKE`): `DEFINE_FFF_GLOBALS` for Zephyr's fake PWM driver (an FFF fake, a test tool), and a custom fake for its `set_cycles` that logs the period and pulse it gets, in cycles, when the pulse changes: the pretend LED |
| `dimmer/src/stand_in.c` | native_sim only (`CONFIG_KNOB_STAND_IN`, which depends on `CONFIG_ADC_EMUL`): a thread that turns the knob once a second with `adc_emul_const_value_set()`, from 0 to `CONFIG_DIMMER_FULL_MV` in steps of `CONFIG_KNOB_STAND_IN_STEP_MV` (825 mV) |
| `dimmer/Kconfig` | the app's options above. The two fade options have no `depends on DIMMER_FADE`: `IS_ENABLED()` code is still compiled, so the first capture failed with `'CONFIG_DIMMER_FADE_STEPS' undeclared` until they always existed |
| `dimmer/CMakeLists.txt` | `main.c`; `fake_led.c` with `CONFIG_PWM_FAKE`; `stand_in.c` with `CONFIG_KNOB_STAND_IN` |
| `dimmer/prj.conf` | `CONFIG_ADC`, `CONFIG_PWM`, logging (immediate) |
| `dimmer/boards/native_sim.overlay` | a `zephyr,fake-pwm` controller (`frequency` 1000000: 1 MHz) and a `pwm-leds` node on it with a 1 ms period, aliased `pwm-led0`; the knob on the board's emulated ADC `adc0` (`zephyr,adc-emul`), channel 0, 12 bits, internal reference set to 3300 mV |
| `dimmer/boards/native_sim.conf` | `CONFIG_TEST` (the fake driver's header, `zephyr/fff.h`, comes with Zephyr's test suite) and `CONFIG_NATIVE_SIM_SLOWDOWN_TO_REAL_TIME` (with `TEST`, native_sim otherwise runs as fast as it can: the board's Kconfig says `default y if ... \|\| !TEST`, and the shell got no time to read its input) |
| `dimmer/boards/nucleo_f401re.overlay` | the knob on `adc1` input 0 (A0, PA0, routed by the board file), 12 bits, internal reference, `ADC_ACQ_TIME_MAX`; the board's `green_pwm_led` (TIM2 channel 1, PA5, LD2) with a 1 ms period instead of the board file's 20 ms |
| `dimmer/boards/esp32_devkitc_esp32_procpu.overlay` | B07's LED (GPIO2, 330 ohm to GND) on LEDC channel 0 (`LEDC_CH0_GPIO2`, as Zephyr's `blinky_pwm` sample), aliased `pwm-led0`; the knob on `adc0` channel 6 (ADC1, GPIO34) with `ADC_GAIN_1_4` (12 dB attenuation), 12 bits |
| `dimmer/boards/esp32_devkitc_esp32_procpu.conf` | `CONFIG_DIMMER_FULL_MV=2550`: the ESP32 driver's limit at 12 dB |
| `experiments/fade.conf` | the fade, four steps of 500 ms |
| `experiments/shell.conf` | the shell with its ADC and PWM commands |
| `experiments/sim-shell.conf` | native_sim, with `shell.conf`: the emulated ADC's commands (`adc_emul`), no stand-in, the console on the program's input and output, and native_sim's own log backend off (the shell prints the log around its prompt; both printed every line) |
| `firmware.toml` | the builds `tools/build_lesson.py` checks; the shell build gets its commands on its input |
| `capture.sh` | makes the logs and generated files below, and copies the Zephyr files |

To try it on native_sim (in the container, from this lesson's folder):

```
west build -b native_sim dimmer
build/zephyr/zephyr.exe --stop_at=6
west build -b native_sim -d build-fade dimmer -- -DEXTRA_CONF_FILE=../experiments/fade.conf
west build -b native_sim -d build-shell dimmer -- \
  -DEXTRA_CONF_FILE="../experiments/shell.conf;../experiments/sim-shell.conf"
build-shell/zephyr/zephyr.exe     # then type: adc_emul adc mv 0 1650
```

On the boards: a potentiometer (10 kohm is fine), its two ends to 3V3 and
GND, its middle pin (the wiper) to A0 on the Nucleo or GPIO34 on the
ESP32. The Nucleo's LED is LD2, on the board; the ESP32 uses B07's LED and
resistor on GPIO2.

What the runs show, and why:

- `LED period 1000000 ns`: the overlay's `PWM_MSEC(1)`. The pretend LED's
  first line, `period 1000 cycles`: `pwm_set()` (pwm.h) asks the driver for
  its cycles per second (the fake's `frequency`, 1 MHz) and converts,
  1000000 x 1000000 / 1000000000.
- The knob, once a second (the stand-in's `k_msleep(1000)` is 1010 ms on
  native_sim's 10 ms tick; the dimmer reads every 110 ms): 0, 825, 1650,
  2475 and 3300 mV set; codes 0, 1023, 2047, 3071, 4095 (the emulator:
  mV x 4095 / 3300, rounded down); read back as 0, 824, 1649, 2474, 3299 mV
  (`adc_raw_to_millivolts()`: raw x 3300 >> 12); pulses 0, 249696, 499696,
  749696, 999696 ns; the pretend LED at 0, 249, 499, 749, 999 cycles
  (rounded down).
- Not 100 percent at the top: the top code, 4095, is one step below the
  reference (4096 steps), so it reads 3299 mV, 99.97 percent of 3300.
- The fade: 0, 250, 500, 750, 1000 cycles, then 0, every 510 ms (500 ms on
  the 10 ms tick, plus one tick). A pulse as long as the period is full
  brightness.
- The shell: `pwm frequency pwm 0` prints 1000000 Hz. `adc_emul adc mv 0
  1650` sets the knob; the dimmer logs `knob 2047, 1649 mV: pulse 499696
  ns, 49%`. `pwm usec pwm 0 1000 250` sets the pulse to 250 cycles, and the
  dimmer's next reading sets it back to 499 within one interval.

What the boards will print (not run on a board: from the code): the
Nucleo's TIM2 counts 84 MHz (the board's 84 MHz AHB clock with APB1
divided by 2, `STM32_SRC_TIMPCLK1` in `clock_stm32_ll_common.c`, and
`st,prescaler = <0>` in `stm32f4.dtsi`), so its 1 ms is 84000 cycles; its
ADC's reference is 3300 mV (`vref-mv`'s default in `st,stm32-adc.yaml`), so
a full knob prints the same line as native_sim. The ESP32's driver
(`adc_esp32.c`) clips a 12 dB reading at `ADC_CLIP_MVOLT_12DB` (2550 mV),
divides it by 4 and rescales it to a code of its 1100 mV reference
(`ADC_ESP32_DEFAULT_VREF_INTERNAL`): 637 x 4095 / 1100 = 2371, read back
as 2546 mV, pulse 998431 ns, 99 percent.

## Zephyr v4.5.0 and its modules, copied unchanged

Under `zephyr/` and `modules/`, at their upstream paths (Zephyr tag
v4.5.0 and the module revisions its west manifest pins, under the licences
their headers say), copied by `capture.sh` from the image:

- `zephyr/include/zephyr/drivers/pwm.h`: `struct pwm_dt_spec`,
  `pwm_set()` (ns to cycles), `pwm_set_pulse_dt()`;
  `zephyr/include/zephyr/drivers/pwm/pwm_fake.h`;
  `zephyr/include/zephyr/dt-bindings/pwm/pwm.h` (`PWM_MSEC`).
- `zephyr/include/zephyr/drivers/adc.h`: `adc_raw_to_millivolts()`
  (`>> resolution`), the `_dt` calls; `adc/adc_emul.h`;
  `zephyr/include/zephyr/dt-bindings/adc/adc.h` (`ADC_ACQ_TIME_*`).
- `zephyr/drivers/pwm/`: `pwm_fake.c` (`DEFINE_FAKE_VALUE_FUNC`, the
  frequency as cycles per second), `Kconfig.fake`, `pwm_shell.c`,
  `pwm_stm32.c`, `pwm_led_esp32.c`.
- `zephyr/drivers/adc/`: `adc_emul.c`, `adc_emul_shell.c`, `adc_shell.c`,
  `adc_stm32.c`, `adc_esp32.c` (`gain_to_atten()`, the 1100 mV reference,
  the 2550 mV clip).
- `zephyr/drivers/clock_control/clock_stm32_ll_common.c`: the timer clock.
- `zephyr/dts/bindings/`: `pwm/zephyr,fake-pwm.yaml`,
  `pwm/espressif,esp32-ledc.yaml`, `led/pwm-leds.yaml`,
  `adc/zephyr,adc-emul.yaml`, `adc/espressif,esp32-adc.yaml`,
  `adc/st,stm32f4-adc.yaml`, `adc/st,stm32-adc.yaml`.
- `zephyr/dts/arm/st/f4/stm32f4.dtsi`: `timers2`, `st,prescaler = <0>`.
- `zephyr/boards/native/native_sim/native_sim.dts` (`adc0`) and `Kconfig`
  (`NATIVE_SIM_SLOWDOWN_TO_REAL_TIME`).
- `zephyr/boards/st/nucleo_f401re/nucleo_f401re.dts` (`leds`, `pwmleds`,
  `&timers2`, `&adc1`, the clocks) and `arduino_r3_connector.dtsi`.
- `zephyr/boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts`.
- `modules/hal/stm32/dts/st/f4/stm32f401r(d-e)tx-pinctrl.dtsi`:
  `adc1_in0_pa0`, `tim2_ch1_pa5`.

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from `/opt/zephyrproject`, with
the app mounted as `dimmer`, `experiments/` as
`/opt/zephyrproject/experiments` and the build folder as
`/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. The time stamps are simulated time.

| Build | Run | Output kept here |
|-------|-----|------------------|
| `sim` (native_sim) | 6 simulated seconds | `logs/sim.log`, `logs/sim.run.txt` |
| `fade` (`fade.conf`) | 3 simulated seconds | `logs/fade.log`, `logs/fade.run.txt` |
| `shell` (`shell.conf`, `sim-shell.conf`) | 3 simulated seconds, the commands typed on its input 0.4 s apart | `logs/shell.log`, `logs/shell.run.txt` |
| `nucleo_f401re`, `esp32` | | `logs/nucleo_f401re.log`, `logs/esp32.log` |
| `fade_nucleo_f401re`, `fade_esp32` (`fade.conf`) | | `logs/fade_*.log` |
| `shell_nucleo_f401re`, `shell_esp32` (`shell.conf`) | | `logs/shell_*.log` |

- `generated/*/config-dimmer.txt` are the ADC, PWM, driver, test,
  native_sim and app lines of the build's `.config`, as `grep -n` prints
  them, with their line numbers.
- `generated/*/zephyr.dts` are the final devicetrees of the native_sim,
  Nucleo and ESP32 builds.

To make them again: `bash lessons/B15-pwm-adc-dimmer/capture.sh` from the
repository root.
