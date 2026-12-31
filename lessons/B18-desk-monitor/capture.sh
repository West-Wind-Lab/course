#!/bin/bash
# Make the real build and run output lesson B18 shows, in the Docker image:
#
#   bash lessons/B18-desk-monitor/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted as
# /opt/zephyrproject/monitor and its build folder as /opt/zephyrproject/build,
# so the paths in the logs read like a user's workspace application (as in
# lesson B05 to 16). Logs are the output with the terminal colour codes
# removed, nothing else changed. The desk monitor on its three targets, the
# native_sim runs with and without hysteresis, and a build for qemu_cortex_m3,
# a board without the app's aliases, which stops on purpose at the app's own
# BUILD_ASSERT. The Zephyr sources the video quotes are copied from the image
# into zephyr/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B18-desk-monitor
work=build/b18-capture
image=westwind
rm -rf "${work:?}" && mkdir -p "$work" "$code/logs" "$code/generated" "$code/zephyr"

container() {  # container NAME COMMAND: run COMMAND with NAME's build folder
  local name=$1; shift
  docker run --rm --init -i \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    --env HOME=/tmp \
    --volume "$PWD/$code/monitor:/opt/zephyrproject/monitor" \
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
  container "$name" "west build -b $board monitor $extra" < /dev/null \
    > "$code/logs/$name.log" || rc=$?
  echo "$name: exit $rc"
}

run() {  # run NAME: the native_sim build NAME for 14.5 s, to NAME.run.txt
  local name=$1 rc=0
  container "$name" "build/zephyr/zephyr.exe --stop_at=14.5" < /dev/null \
    > "$code/logs/$name.run.txt" || rc=$?
  echo "$name: ran, exit $rc, $(wc -l < "$code/logs/$name.run.txt") lines"
}

# The desk monitor on its three targets; on native_sim, a warm afternoon
# (src/stand_in.c) and two presses (src/finger_sim.c), 14 readings.
build sim native_sim
run sim
build nucleo_f401re nucleo_f401re
build esp32 esp32_devkitc/esp32/procpu

# The same afternoon with no hysteresis.
build no_hysteresis native_sim -DEXTRA_CONF_FILE=../experiments/no_hysteresis.conf
run no_hysteresis

# A board with no overlay: no ambient, status-led or alarm-led alias.
build qemu qemu_cortex_m3

# The Zephyr sources the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents \
           boards/native/native_sim/native_sim.dts \
           boards/st/nucleo_f401re/nucleo_f401re.dts \
           boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts \
           boards/qemu/cortex_m3/qemu_cortex_m3.dts \
           include/zephyr/devicetree.h include/zephyr/toolchain/common.h \
           include/zephyr/kernel.h include/zephyr/input/input.h \
           subsys/input/Kconfig drivers/input/input_gpio_keys.c \
           dts/bindings/input/gpio-keys.yaml /out/zephyr/" || rc=$?
echo "sources: exit $rc"

# Generated files the video reads: lines of each .config (with their line
# numbers, as grep -n prints them), and the final devicetree.
for name in sim nucleo_f401re esp32 no_hysteresis; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_MONITOR\|^CONFIG_INPUT\|^CONFIG_EMUL=\|^CONFIG_GPIO_EMUL=\|^CONFIG_SENSOR=\|^CONFIG_LOG=\|^CONFIG_BME280=\|^CONFIG_ADT7420=\|^CONFIG_NUM_PREEMPT_PRIORITIES\|^CONFIG_MAIN_THREAD_PRIORITY\|^CONFIG_SYS_CLOCK_TICKS_PER_SEC\|^CONFIG_BOARD_TARGET" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-monitor.txt" 2>/dev/null || true
  cp "$work/$name/zephyr/zephyr.dts" "$code/generated/$name/zephyr.dts" 2>/dev/null || true
done
echo "capture: done"
