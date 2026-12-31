#!/bin/bash
# Make the real build and run output lesson B08 shows, in the Docker image:
#
#   bash lessons/B08-buttons-interrupts/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted under its own
# name and its build folder as /opt/zephyrproject/build, so the paths in the
# logs read like a user's workspace application (as in lessons B05 and B07).
# Logs are the output with the terminal colour codes removed, nothing else
# changed. native_sim runs last 3 simulated seconds (src/finger_sim.c presses
# the emulated button twice, at 0.5 s and 1.5 s). Two runs fail on purpose:
# the callback that sleeps (assertions on) and the one that waits.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B08-buttons-interrupts
work=build/b08-capture
image=westwind
rm -rf "${work:?}" && mkdir -p "$work" "$code/logs" "$code/generated"

build() {  # build NAME APP BOARD [ARGS...]: log to code/logs/NAME.log
  local name=$1 app=$2 board=$3; shift 3
  mkdir -p "$work/$name"
  local extra=""
  [ $# -gt 0 ] && extra="-- $*"
  set +e
  docker run --rm --init \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    --env HOME=/tmp \
    --volume "$PWD/$code/$app":/opt/zephyrproject/$app \
    --volume "$PWD/$code/experiments":/opt/zephyrproject/experiments \
    --volume "$PWD/$work/$name":/opt/zephyrproject/build \
    "$image" bash -c "cd /opt/zephyrproject && \
      west build -b $board $app $extra" 2>&1 \
    | sed 's/\x1b\[[0-9;]*[mK]//g' > "$code/logs/$name.log"
  local rc=${PIPESTATUS[0]}
  set -e
  echo "$name: exit $rc"
}

run_native() {  # run_native NAME: 3 simulated seconds of a native_sim build
  local rc=0       # the two experiments stop with an error, on purpose
  # -t: a terminal, so zephyr.exe's stdout is line-buffered and its lines
  # keep their order with stderr's (into a file, "Exiting due to fatal
  # error" came before the error); tr and sed drop the terminal's carriage
  # returns and native_sim's colour codes.
  docker run --rm --init -t --user "$(id -u):$(id -g)" --volume "$PWD":/work \
    --workdir /work "$image" "$work/$1/zephyr/zephyr.exe" --stop_at=3 \
    < /dev/null | tr -d '\r' | sed -e 's/\x1b\[[0-9;]*m//g' \
    > "$code/logs/$1.run.txt" || rc=$?
  echo "$1: ran, exit $rc, $(wc -l < "$code/logs/$1.run.txt") lines"
}

for app in button_irq button_debounce button_input; do
  short=${app#button_}
  build "${short}_native_sim" "$app" native_sim
  run_native "${short}_native_sim"
done
build sleep_native_sim button_irq native_sim \
  -DEXTRA_CONF_FILE=../experiments/sleep_in_callback.conf
run_native sleep_native_sim
build wait_native_sim button_irq native_sim \
  -DEXTRA_CONF_FILE=../experiments/wait_in_callback.conf
run_native wait_native_sim
for app in button_irq button_debounce button_input; do
  short=${app#button_}
  build "${short}_nucleo_f401re" "$app" nucleo_f401re
  build "${short}_esp32" "$app" esp32_devkitc/esp32/procpu
done

# Generated files the video reads: the input lines of .config, and the
# merged tree of the input builds.
for name in input_nucleo_f401re input_esp32 input_native_sim; do
  mkdir -p "$code/generated/$name"
  cp "$work/$name/zephyr/zephyr.dts" "$code/generated/$name/" 2>/dev/null || true
  grep -n "^CONFIG_INPUT\|^CONFIG_GPIO=\|^CONFIG_GPIO_EMUL=\|^CONFIG_GPIO_STM32=\|^CONFIG_GPIO_ESP32=" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-input.txt" 2>/dev/null || true
done
for name in irq_native_sim sleep_native_sim; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_ASSERT\|CONFIG_ASSERT is not set\|^CONFIG_EXPERIMENT" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-assert.txt" 2>/dev/null || true
done
echo "capture: done"
