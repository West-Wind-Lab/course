#!/bin/bash
# Make the real build and run output lesson B09 shows, in the Docker image:
#
#   bash lessons/B09-logging-shell/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted under its own
# name and its build folder as /opt/zephyrproject/build, so the paths in the
# logs read like a user's workspace application (as in lesson B05 to 08).
# Build logs are the output with the terminal colour codes removed, nothing
# else changed. native_sim programs run on a terminal (docker run -t) for a
# few simulated seconds (native_sim keeps to real time). The shell sessions
# are typed by a script on the program's standard input (--uart_stdinout):
# logs/shell_*.raw.txt is what came out, and logs/shell_*.run.txt what a
# terminal shows (terminal.py applies the shell's cursor commands).
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B09-logging-shell
work=build/b09-capture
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
  # SCRIPT is shell code that prints the commands, with sleeps between them.
  local rc=0
  docker run --rm --init -t --user "$(id -u):$(id -g)" --volume "$PWD":/work \
    --workdir /work "$image" bash -c "($3) | $work/$1/zephyr/zephyr.exe \
      --uart_stdinout --stop_at=$2" < /dev/null \
    > "$code/logs/$1.raw.txt" || rc=$?
  python3 "$code/terminal.py" "$code/logs/$1.raw.txt" > "$code/logs/$1.run.txt"
  echo "$1: ran, exit $rc, $(wc -l < "$code/logs/$1.run.txt") lines"
}

build basics_native_sim log_basics native_sim
run_native basics_native_sim 4
build burst_native_sim log_burst native_sim
run_native burst_native_sim 1
build burst_deferred_native_sim log_burst native_sim \
  -DEXTRA_CONF_FILE=../experiments/deferred.conf
run_native burst_deferred_native_sim 2
build burst_bigger_native_sim log_burst native_sim \
  -DEXTRA_CONF_FILE=../experiments/bigger_buffer.conf
run_native burst_bigger_native_sim 2

# The session the video shows: blink at 1000 ms with its debug lines, then
# quiet, faster (typed with Tab completion), loud again, quiet; the
# modules, the threads (Tab lists the kernel's subcommands) and the
# devices; a wrong argument. \t is the Tab key.
build shell_native_sim shell_blink native_sim
run_shell shell_native_sim 12 "sleep 0.7; printf 'help\n'; sleep 1.3; \
  printf 'blink\n'; sleep 0.8; printf 'log enable inf app\n'; sleep 0.9; \
  printf 'bl\t'; sleep 0.6; printf '200\n'; sleep 0.9; \
  printf 'log enable dbg app\n'; sleep 1.0; printf 'log enable inf app\n'; \
  sleep 0.6; printf 'log status\n'; sleep 0.8; printf 'kernel \t'; sleep 0.6; \
  printf 'thread list\n'; sleep 0.8; printf 'device list\n'; sleep 0.8; \
  printf 'blink fast\n'; sleep 0.8"
# The same app with deferred logging: one more thread.
build shell_deferred_native_sim shell_blink native_sim \
  -DEXTRA_CONF_FILE=../experiments/deferred.conf
run_shell shell_deferred_native_sim 3 "sleep 0.5; printf 'log enable inf app\n'; \
  sleep 0.5; printf 'kernel thread list\n'; sleep 0.8"

for pair in basics:log_basics burst:log_burst shell:shell_blink; do
  short=${pair%%:*} app=${pair#*:}
  build "${short}_nucleo_f401re" "$app" nucleo_f401re
  build "${short}_esp32" "$app" esp32_devkitc/esp32/procpu
done

# Generated files the video reads: the logging and shell lines of each
# .config (with their line numbers, as grep -n prints them).
for name in basics_native_sim burst_deferred_native_sim shell_native_sim \
            basics_nucleo_f401re basics_esp32 shell_nucleo_f401re shell_esp32; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_LOG_MODE\|^CONFIG_LOG_BUFFER_SIZE\|^CONFIG_LOG_PRINTK\|^CONFIG_LOG_PROCESS_THREAD\|^CONFIG_LOG_DEFAULT_LEVEL\|^CONFIG_LOG_CMDS\|CONFIG_LOG_CMDS is not set\|^CONFIG_LOG_RUNTIME_FILTERING\|^CONFIG_LOG_BACKEND_UART=\|^CONFIG_SHELL=\|^CONFIG_SHELL_BACKEND_SERIAL=\|^CONFIG_SHELL_LOG_BACKEND=\|^CONFIG_SENSOR_LOG_LEVEL" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-log.txt" 2>/dev/null || true
done
echo "capture: done"
