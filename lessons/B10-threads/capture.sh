#!/bin/bash
# Make the real build and run output lesson B10 shows, in the Docker image:
#
#   bash lessons/B10-threads/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted under its own
# name and its build folder as /opt/zephyrproject/build, so the paths in the
# logs read like a user's workspace application (as in lesson B05 to 09).
# Build logs are the output with the terminal colour codes removed, nothing
# else changed. native_sim programs run on a terminal (docker run -t) for a
# fraction of a second up to a few simulated seconds. The shell session (the
# thread list) is typed by a script on the program's standard input
# (--uart_stdinout); terminal.py applies the shell's cursor commands.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B10-threads
work=build/b10-capture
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

run_shell() {  # run_shell NAME SECONDS "SCRIPT": type SCRIPT into the shell
  local rc=0
  docker run --rm --init -t --user "$(id -u):$(id -g)" --volume "$PWD":/work \
    --workdir /work "$image" bash -c "($3) | $work/$1/zephyr/zephyr.exe \
      --uart_stdinout --stop_at=$2" < /dev/null \
    > "$code/logs/$1.raw.txt" || rc=$?
  python3 "$code/terminal.py" "$code/logs/$1.raw.txt" > "$code/logs/$1.run.txt"
  echo "$1: ran, exit $rc, $(wc -l < "$code/logs/$1.run.txt") lines"
}

# Part 1: two threads, then the same app with the shell to list them.
build two_threads_native_sim two_threads native_sim
run_native two_threads_native_sim 3
build two_threads_shell_native_sim two_threads native_sim \
  -DEXTRA_CONF_FILE=../experiments/shell.conf
run_shell two_threads_shell_native_sim 3 "sleep 1.2; printf 'kernel thread list\n'; sleep 0.8"

# Part 2: who runs next, and a thread that starves another.
build who_runs_native_sim who_runs native_sim
run_native who_runs_native_sim 0.5
build starve_native_sim starve native_sim
run_native starve_native_sim 1.05
build starve_yields_native_sim starve native_sim \
  -DEXTRA_CONF_FILE=../experiments/busy_yields.conf
run_native starve_yields_native_sim 1.05
build starve_sleeps_native_sim starve native_sim \
  -DEXTRA_CONF_FILE=../experiments/busy_sleeps.conf
run_native starve_sleeps_native_sim 1.05

# Part 3: two threads of the same priority.
build slices_native_sim slices native_sim
run_native slices_native_sim 0.3
build slices_no_slicing_native_sim slices native_sim \
  -DEXTRA_CONF_FILE=../experiments/no_slicing.conf
run_native slices_no_slicing_native_sim 0.3
build slices_yields_native_sim slices native_sim \
  -DEXTRA_CONF_FILE=../experiments/loop_yields.conf
run_native slices_yields_native_sim 0.3
build slices_cooperative_native_sim slices native_sim \
  -DEXTRA_CONF_FILE=../experiments/cooperative.conf
run_native slices_cooperative_native_sim 0.3

# Part 4 and the boards: every app for the Nucleo, the RAM report of
# two_threads (where its stacks are), and the thread analyzer.
for app in two_threads who_runs starve slices; do
  build "${app}_nucleo_f401re" "$app" nucleo_f401re
done
rc=0
container two_threads_nucleo_f401re two_threads "west build -d build -t ram_report" \
  > "$code/logs/two_threads_nucleo_f401re.ram_report.txt" || rc=$?
echo "ram_report: exit $rc"
build two_threads_analyzer_nucleo_f401re two_threads nucleo_f401re \
  -DEXTRA_CONF_FILE=../experiments/analyzer.conf

# Generated files the video reads: the scheduling, stack and logging lines
# of each .config (with their line numbers, as grep -n prints them).
for name in two_threads_native_sim two_threads_nucleo_f401re slices_native_sim \
            slices_no_slicing_native_sim slices_cooperative_native_sim \
            who_runs_nucleo_f401re two_threads_analyzer_nucleo_f401re; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_NUM_COOP_PRIORITIES\|^CONFIG_NUM_PREEMPT_PRIORITIES\|^CONFIG_MAIN_THREAD_PRIORITY\|^CONFIG_TIMESLICING\|CONFIG_TIMESLICING is not set\|^CONFIG_TIMESLICE_SIZE\|^CONFIG_TIMESLICE_PRIORITY\|^CONFIG_SYS_CLOCK_TICKS_PER_SEC\|^CONFIG_MAIN_STACK_SIZE\|^CONFIG_IDLE_STACK_SIZE\|^CONFIG_ISR_STACK_SIZE\|^CONFIG_HW_STACK_PROTECTION\|^CONFIG_MPU_STACK_GUARD\|^CONFIG_ARM_MPU\|^CONFIG_THREAD_NAME\|^CONFIG_THREAD_ANALYZER\|^CONFIG_LOG_MODE\|^CONFIG_LOOP_PRIORITY" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-threads.txt" 2>/dev/null || true
done
echo "capture: done"
