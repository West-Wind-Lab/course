#!/bin/bash
# Make the real build and run output lesson B15 shows, in the Docker image:
#
#   bash lessons/B15-pwm-adc-dimmer/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted under its own
# name and its build folder as /opt/zephyrproject/build, so the paths in the
# logs read like a user's workspace application (as in lesson B05 to 14). Logs
# are the output with the terminal colour codes removed, nothing else changed.
# The shell run gets its commands on its input, a few tenths of a second apart
# (native_sim keeps to real time: boards/native_sim.conf). The Zephyr sources
# the video quotes are copied from the image into zephyr/ and modules/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B15-pwm-adc-dimmer
work=build/b15-capture
image=westwind
rm -rf "${work:?}" && mkdir -p "$work" "$code/logs" "$code/generated" "$code/zephyr" \
  "$code/modules"

container() {  # container NAME COMMAND: run COMMAND with NAME's build
  local name=$1; shift
  docker run --rm --init -i \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    --env HOME=/tmp \
    --volume "$PWD/$code/dimmer:/opt/zephyrproject/dimmer" \
    --volume "$PWD/$code/experiments":/opt/zephyrproject/experiments \
    --volume "$PWD/$work/$name":/opt/zephyrproject/build \
    "$image" bash -c "cd /opt/zephyrproject && $*" 2>&1 \
    | sed 's/\x1b\[[0-9;]*[mK]//g'
  return "${PIPESTATUS[0]}"
}

build() {  # build NAME BOARD [ARGS...]: log to code/logs/NAME.log
  local name=$1 board=$2; shift 2
  mkdir -p "$work/$name"
  local extra="" rc=0
  [ $# -gt 0 ] && extra="-- $*"
  container "$name" "west build -b $board dimmer $extra" < /dev/null \
    > "$code/logs/$name.log" || rc=$?
  echo "$name: exit $rc"
}

run() {  # run NAME SECONDS: the program's output, to code/logs/NAME.run.txt
  local name=$1 seconds=$2 rc=0
  container "$name" "build/zephyr/zephyr.exe --stop_at=$seconds" < /dev/null \
    > "$code/logs/$name.run.txt" || rc=$?
  echo "$name: ran, exit $rc, $(wc -l < "$code/logs/$name.run.txt") lines"
}

typed() {  # the shell commands, as a person would type them
  sleep 0.5
  for line in "pwm frequency pwm 0" "adc_emul adc mv 0 1650" "pwm usec pwm 0 1000 250" \
              "device list"; do
    printf '%s\r\n' "$line"
    sleep 0.4
  done
}

# native_sim: the knob turned by the stand-in, the fade, and the shell.
build sim native_sim
build fade native_sim -DEXTRA_CONF_FILE=../experiments/fade.conf
build shell native_sim "-DEXTRA_CONF_FILE='../experiments/shell.conf;../experiments/sim-shell.conf'"
run sim 6
run fade 3
rc=0
typed | container shell "build/zephyr/zephyr.exe --stop_at=3" > "$code/logs/shell.run.txt" || rc=$?
echo "shell: ran, exit $rc, $(wc -l < "$code/logs/shell.run.txt") lines"

# The boards: a potentiometer and an LED; the dimmer, the fade, the shell.
build nucleo_f401re nucleo_f401re
build esp32 esp32_devkitc/esp32/procpu
build fade_nucleo_f401re nucleo_f401re -DEXTRA_CONF_FILE=../experiments/fade.conf
build fade_esp32 esp32_devkitc/esp32/procpu -DEXTRA_CONF_FILE=../experiments/fade.conf
build shell_nucleo_f401re nucleo_f401re -DEXTRA_CONF_FILE=../experiments/shell.conf
build shell_esp32 esp32_devkitc/esp32/procpu -DEXTRA_CONF_FILE=../experiments/shell.conf

# The Zephyr sources the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents include/zephyr/drivers/pwm.h \
           include/zephyr/drivers/adc.h include/zephyr/drivers/adc/adc_emul.h \
           include/zephyr/drivers/pwm/pwm_fake.h include/zephyr/dt-bindings/pwm/pwm.h \
           include/zephyr/dt-bindings/adc/adc.h \
           drivers/pwm/pwm_fake.c drivers/pwm/Kconfig.fake drivers/pwm/pwm_shell.c \
           drivers/pwm/pwm_stm32.c drivers/pwm/pwm_led_esp32.c \
           drivers/adc/adc_emul.c drivers/adc/adc_emul_shell.c drivers/adc/adc_shell.c \
           drivers/adc/adc_stm32.c drivers/adc/adc_esp32.c \
           dts/bindings/pwm/zephyr,fake-pwm.yaml dts/bindings/pwm/espressif,esp32-ledc.yaml \
           dts/bindings/led/pwm-leds.yaml dts/bindings/adc/zephyr,adc-emul.yaml \
           dts/bindings/adc/espressif,esp32-adc.yaml dts/bindings/adc/st,stm32f4-adc.yaml \
           boards/native/native_sim/native_sim.dts boards/native/native_sim/Kconfig \
           boards/st/nucleo_f401re/nucleo_f401re.dts \
           boards/st/nucleo_f401re/arduino_r3_connector.dtsi \
           boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts \
           dts/arm/st/f4/stm32f4.dtsi dts/bindings/adc/st,stm32-adc.yaml \
           drivers/clock_control/clock_stm32_ll_common.c /out/zephyr/ && \
           cd /opt/zephyrproject && cp --parents \
           'modules/hal/stm32/dts/st/f4/stm32f401r(d-e)tx-pinctrl.dtsi' /out/" \
  || rc=$?
echo "sources: exit $rc"

# Generated files the video reads: lines of each .config (with their line
# numbers, as grep -n prints them), and the final devicetree.
for name in sim fade shell nucleo_f401re esp32 shell_nucleo_f401re; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_ADC=\|^CONFIG_PWM=\|^CONFIG_PWM_FAKE\|^CONFIG_ADC_EMUL\|^CONFIG_PWM_STM32\|^CONFIG_ADC_STM32=\|^CONFIG_PWM_LED_ESP32\|^CONFIG_ADC_ESP32=\|^CONFIG_ADC_SHELL\|^CONFIG_PWM_SHELL\|^CONFIG_TEST=\|^CONFIG_ASSERT=\|^CONFIG_NATIVE_SIM_SLOWDOWN\|^CONFIG_DIMMER\|^CONFIG_KNOB" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-dimmer.txt" 2>/dev/null || true
done
for name in sim nucleo_f401re esp32; do
  cp "$work/$name/zephyr/zephyr.dts" "$code/generated/$name/zephyr.dts"
done
echo "capture: done"
