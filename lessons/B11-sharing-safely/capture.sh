#!/bin/bash
# Make the real build and run output lesson B11 shows, in the Docker image:
#
#   bash lessons/B11-sharing-safely/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted under its own
# name and its build folder as /opt/zephyrproject/build, so the paths in the
# logs read like a user's workspace application (as in lesson B05 to 10).
# Build logs are the output with the terminal colour codes removed, nothing
# else changed. native_sim programs run on a terminal (docker run -t) for a
# fraction of a second up to a few simulated seconds. The machine code of
# counter++ comes from the Nucleo build of increment, disassembled with the
# SDK's objdump.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B11-sharing-safely
work=build/b11-capture
image=westwind
rm -rf "${work:?}" && mkdir -p "$work" "$code/logs" "$code/generated"

container() {  # container NAME APP COMMAND: run COMMAND with NAME's build
  local name=$1 app=$2; shift 2
  docker run --rm --init \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    --env HOME=/tmp \
    --volume "$PWD/$code/$app":/opt/zephyrproject/$app \
    --volume "$PWD/$code/experiments":/opt/zephyrproject/experiments \
    --volume "$PWD/$work/$name":/opt/zephyrproject/build \
    "$image" bash -c "cd /opt/zephyrproject && $*" 2>&1 \
    | sed 's/\x1b\[[0-9;]*[mK]//g'
  return "${PIPESTATUS[0]}"
}

build() {  # build NAME APP BOARD [ARGS...]: log to code/logs/NAME.log
  local name=$1 app=$2 board=$3; shift 3
  mkdir -p "$work/$name"
  local extra="" rc=0
  [ $# -gt 0 ] && extra="-- $*"
  container "$name" "$app" "west build -b $board $app $extra" \
    > "$code/logs/$name.log" || rc=$?
  echo "$name: exit $rc"
}

run_native() {  # run_native NAME SECONDS: a native_sim program, no input
  local rc=0
  # -t: a terminal, so stdout is line-buffered and keeps its order with
  # stderr's; tr and sed drop the carriage returns and colour codes.
  docker run --rm --init -t --user "$(id -u):$(id -g)" --volume "$PWD":/work \
    --workdir /work "$image" "$work/$1/zephyr/zephyr.exe" --stop_at="$2" \
    < /dev/null | tr -d '\r' | sed -e 's/\x1b\[[0-9;]*m//g' \
    > "$code/logs/$1.run.txt" || rc=$?
  echo "$1: ran, exit $rc, $(wc -l < "$code/logs/$1.run.txt") lines"
}

# Part 1 and 2: the race, then the same app with a mutex and with atomic_t.
build race_native_sim race native_sim
run_native race_native_sim 0.5
build race_mutex_native_sim race native_sim \
  -DEXTRA_CONF_FILE=../experiments/mutex.conf
run_native race_mutex_native_sim 0.5
build race_atomic_native_sim race native_sim \
  -DEXTRA_CONF_FILE=../experiments/atomic.conf
run_native race_atomic_native_sim 0.5

# Part 3: a timer signals a thread; then a slow consumer, counted to 1
# and to 10.
build signal_native_sim signal native_sim
run_native signal_native_sim 1.05
build signal_slow_native_sim signal native_sim \
  -DEXTRA_CONF_FILE=../experiments/slow.conf
run_native signal_slow_native_sim 1.05
build signal_slow_counted_native_sim signal native_sim \
  -DEXTRA_CONF_FILE=../experiments/slow_counted.conf
run_native signal_slow_counted_native_sim 1.05

# Part 4: priority inversion, with a mutex and with a semaphore as the lock.
build inversion_native_sim inversion native_sim
run_native inversion_native_sim 0.3
build inversion_semaphore_native_sim inversion native_sim \
  -DEXTRA_CONF_FILE=../experiments/semaphore_lock.conf
run_native inversion_semaphore_native_sim 0.3

# The boards: every app for the Nucleo, and the machine code of counter++
# and atomic_inc() there.
for app in race signal inversion increment; do
  build "${app}_nucleo_f401re" "$app" nucleo_f401re
done
# objdump keeps only the last --disassemble=, so one run per function.
rc=0
: > "$code/logs/increment_nucleo_f401re.disassembly.txt"
for fn in plain_increment atomic_increment; do
  container increment_nucleo_f401re increment \
    "/opt/zephyr-sdk-1.0.1/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi-objdump -d \
     --no-show-raw-insn --disassemble=$fn build/zephyr/zephyr.elf" \
    >> "$code/logs/increment_nucleo_f401re.disassembly.txt" || rc=$?
done
echo "disassembly: exit $rc"

# Generated files the video reads: lines of each .config (with their line
# numbers, as grep -n prints them).
for name in race_native_sim race_nucleo_f401re signal_native_sim inversion_native_sim \
            increment_nucleo_f401re; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_TIMESLICING\|^CONFIG_TIMESLICE_SIZE\|^CONFIG_SYS_CLOCK_TICKS_PER_SEC\|^CONFIG_PRIORITY_CEILING\|^CONFIG_ATOMIC_OPERATIONS\|^CONFIG_LOG_MODE\|^CONFIG_RACE_\|^CONFIG_SIGNAL_\|^CONFIG_INVERSION_\|^CONFIG_CPU_CORTEX_M4\|^CONFIG_ARMV7_M_ARMV8_M_MAINLINE" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-sharing.txt" 2>/dev/null || true
done
echo "capture: done"
