#!/bin/bash
# Make the real build and run output lesson B12 shows, in the Docker image:
#
#   bash lessons/B12-timers-workqueues/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted under its own
# name and its build folder as /opt/zephyrproject/build, so the paths in the
# logs read like a user's workspace application (as in lesson B05 to 11).
# Build logs are the output with the terminal colour codes removed, nothing
# else changed. native_sim programs run on a terminal (docker run -t) for a
# fraction of a second up to a few simulated seconds. The Zephyr sources the
# video quotes are copied from the image into zephyr/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B12-timers-workqueues
work=build/b12-capture
image=westwind
rm -rf "${work:?}" && mkdir -p "$work" "$code/logs" "$code/generated" "$code/zephyr"

container() {  # container NAME APP COMMAND: run COMMAND with NAME's build
  local name=$1 app=$2; shift 2
  docker run --rm --init \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    --env HOME=/tmp \
    --volume "$PWD/$code/$app:/opt/zephyrproject/$app" \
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

# Part 1: one turn every 100 ms, with k_msleep() and with a k_timer; then
# a turn longer than the timer's period.
build periodic_native_sim periodic native_sim
run_native periodic_native_sim 1.05
build periodic_timer_native_sim periodic native_sim \
  -DEXTRA_CONF_FILE=../experiments/timer.conf
run_native periodic_timer_native_sim 1.05
build periodic_slow_native_sim periodic native_sim \
  -DEXTRA_CONF_FILE=../experiments/slow.conf
run_native periodic_slow_native_sim 1.05

# Parts 2 and 3: a timer submits work; a long job on the same queue, then
# on a queue of its own.
build deferred_native_sim deferred native_sim
run_native deferred_native_sim 1.05
build deferred_slow_item_native_sim deferred native_sim \
  -DEXTRA_CONF_FILE=../experiments/slow_item.conf
run_native deferred_slow_item_native_sim 1.05
build deferred_own_queue_native_sim deferred native_sim \
  -DEXTRA_CONF_FILE=../experiments/own_queue.conf
run_native deferred_own_queue_native_sim 1.05

# Part 4: delayable work for a bouncing contact, rescheduled and scheduled.
build bounce_native_sim bounce native_sim
run_native bounce_native_sim 0.2
build bounce_schedule_native_sim bounce native_sim \
  -DEXTRA_CONF_FILE=../experiments/schedule.conf
run_native bounce_schedule_native_sim 0.2

# The board: every app for the Nucleo.
for app in periodic deferred bounce; do
  build "${app}_nucleo_f401re" "$app" nucleo_f401re
done

# The Zephyr sources the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents include/zephyr/kernel.h \
           kernel/timer.c kernel/work.c kernel/system_work_q.c kernel/Kconfig /out/zephyr/" \
  || rc=$?
echo "sources: exit $rc"

# Generated files the video reads: lines of each .config (with their line
# numbers, as grep -n prints them).
for name in periodic_native_sim deferred_native_sim deferred_nucleo_f401re \
            bounce_native_sim; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_SYS_CLOCK_TICKS_PER_SEC\|^CONFIG_SYSTEM_WORKQUEUE_\|^CONFIG_THREAD_NAME\|^CONFIG_LOG_MODE\|^CONFIG_PERIODIC_\|^CONFIG_DEFERRED_\|^CONFIG_BOUNCE_\|^CONFIG_TIMEOUT_64BIT\|^CONFIG_NUM_COOP_PRIORITIES\|^CONFIG_NUM_PREEMPT_PRIORITIES" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-timers.txt" 2>/dev/null || true
done
echo "capture: done"
