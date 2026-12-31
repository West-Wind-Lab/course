#!/bin/bash
# Make the real build and run output lesson B14 shows, in the Docker image:
#
#   bash lessons/B14-i2c-sensor-api/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted under its own
# name and its build folder as /opt/zephyrproject/build, so the paths in the
# logs read like a user's workspace application (as in lesson B05 to 13). Logs
# are the output with the terminal colour codes removed, nothing else changed.
# The shell run gets its commands on its input, a few tenths of a second apart
# (native_sim keeps to real time). The Zephyr sources the video quotes are
# copied from the image into zephyr/ and modules/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B14-i2c-sensor-api
work=build/b14-capture
image=westwind
rm -rf "${work:?}" && mkdir -p "$work" "$code/logs" "$code/generated" "$code/zephyr" \
  "$code/modules"

container() {  # container NAME COMMAND: run COMMAND with NAME's build
  local name=$1; shift
  docker run --rm --init -i \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    --env HOME=/tmp \
    --volume "$PWD/$code/sensor:/opt/zephyrproject/sensor" \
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
  container "$name" "west build -b $board sensor $extra" < /dev/null \
    > "$code/logs/$name.log" || rc=$?
  echo "$name: exit $rc"
}

run() {  # run NAME SECONDS: the program's output, to code/logs/NAME.run.txt
  local name=$1 seconds=$2 rc=0
  container "$name" "build/zephyr/zephyr.exe --stop_at=$seconds" < /dev/null \
    > "$code/logs/$name.run.txt" || rc=$?
  echo "$name: ran, exit $rc, $(wc -l < "$code/logs/$name.run.txt") lines"
}

typed() {  # the shell commands, as a person would type them; sensor get
  # first, well inside the stand-in room's first second (21.00 degrees)
  sleep 0.5
  for line in "sensor get adt7420@48" "i2c scan i2c@100" "i2c read_byte i2c@100 48 0b" \
              "device list"; do
    printf '%s\r\n' "$line"
    sleep 0.3
  done
}

# native_sim: the emulated ADT7420, a colder room, and the shell.
build sim native_sim
build cold native_sim -DEXTRA_CONF_FILE=../experiments/cold.conf
build shell native_sim "-DEXTRA_CONF_FILE='../experiments/shell.conf;../experiments/stdin.conf'"
run sim 5
run cold 6
rc=0
typed | container shell "build/zephyr/zephyr.exe --stop_at=3" > "$code/logs/shell.run.txt" || rc=$?
echo "shell: ran, exit $rc, $(wc -l < "$code/logs/shell.run.txt") lines"

# The boards, with a BME280 breakout: the app, and the app with the shell.
build nucleo_f401re nucleo_f401re
build esp32 esp32_devkitc/esp32/procpu
build shell_nucleo_f401re nucleo_f401re -DEXTRA_CONF_FILE=../experiments/shell.conf
build shell_esp32 esp32_devkitc/esp32/procpu -DEXTRA_CONF_FILE=../experiments/shell.conf

# The Zephyr sources the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents include/zephyr/drivers/sensor.h \
           include/zephyr/drivers/i2c.h include/zephyr/dt-bindings/i2c/i2c.h \
           drivers/sensor/adi/adt7420/adt7420.c drivers/sensor/adi/adt7420/adt7420.h \
           drivers/sensor/adi/adt7420/adt7420_emul.c drivers/sensor/adi/adt7420/Kconfig \
           drivers/sensor/bosch/bme280/bme280.c drivers/sensor/bosch/bme280/bme280.h \
           drivers/sensor/bosch/bme280/Kconfig \
           drivers/i2c/i2c_shell.c drivers/i2c/i2c_emul.c \
           dts/bindings/sensor/adi,adt7420.yaml dts/bindings/sensor/bosch,bme280-i2c.yaml \
           boards/native/native_sim/native_sim.dts \
           boards/st/nucleo_f401re/nucleo_f401re.dts \
           boards/st/nucleo_f401re/arduino_r3_connector.dtsi \
           boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts \
           boards/espressif/esp32_devkitc/esp32_devkitc-pinctrl.dtsi /out/zephyr/ && \
           cd /opt/zephyrproject && cp --parents \
           'modules/hal/stm32/dts/st/f4/stm32f401r(d-e)tx-pinctrl.dtsi' /out/" \
  || rc=$?
echo "sources: exit $rc"

# Generated files the video reads: lines of each .config (with their line
# numbers, as grep -n prints them), and the final devicetree.
for name in sim shell nucleo_f401re esp32 shell_nucleo_f401re; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_I2C=\|^CONFIG_I2C_EMUL\|^CONFIG_I2C_SHELL\|^CONFIG_I2C_STM32\|^CONFIG_I2C_ESP32\|^CONFIG_SENSOR=\|^CONFIG_SENSOR_SHELL=\|^CONFIG_ADT7420=\|^CONFIG_BME280=\|^CONFIG_EMUL=\|^CONFIG_SENSOR_STAND_IN\|^CONFIG_SENSOR_READINGS\|^CONFIG_SYS_CLOCK_TICKS_PER_SEC" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-sensor.txt" 2>/dev/null || true
done
for name in sim nucleo_f401re esp32; do
  cp "$work/$name/zephyr/zephyr.dts" "$code/generated/$name/zephyr.dts"
done
echo "capture: done"
