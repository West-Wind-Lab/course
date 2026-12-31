#!/bin/bash
# Make the real output lesson I10 shows, in the Docker image:
#
#   bash lessons/I10-memory/capture.sh
#
# Offline, in the image's own workspace: stacks on QEMU's MPS2 AN385 (a
# Cortex-M3 with an MPU) and once on native_sim, blocks on native_sim and
# QEMU's other Cortex-M3. Logs are the output with the terminal colour codes
# removed.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I10-memory
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I10-memory
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
run() {  # run NAME APP BOARD [OPTION...]: logs/NAME-BOARD.log and .run.txt
  local name=$1 app=$2 board=$3 short=${3##*/}
  local d=/tmp/$1-$short
  shift 3
  west build -b "$board" -d "$d" "$code/$app" -- "$@" < /dev/null 2>&1 \
    | plain > "$code/logs/$name-$short.log" \
    || { echo "$name on $board: the build failed"; exit 1; }
  if [ "$board" = native_sim ]; then
    timeout 20 "$d/zephyr/zephyr.exe" --stop_at=2 < /dev/null 2>&1
  else  # QEMU never ends by itself: stopped after five seconds
    timeout 5 west build -d "$d" -t run < /dev/null 2>&1
  fi | plain > "$code/logs/$name-$short.run.txt"
  echo "$name on $board: $(wc -l < "$code/logs/$name-$short.run.txt") lines"
}
mps2=mps2/an385
run small stacks "$mps2"
run deep stacks "$mps2" -DCONFIG_LEVELS=9
run overflow stacks "$mps2" -DCONFIG_LEVELS=12
run guard stacks "$mps2" -DCONFIG_LEVELS=12 -DCONFIG_HW_STACK_PROTECTION=y
run sentinel stacks "$mps2" -DCONFIG_LEVELS=12 -DCONFIG_STACK_SENTINEL=y
run simulator stacks native_sim -DCONFIG_LEVELS=12 -DCONFIG_THREAD_ANALYZER=n
run blocks blocks native_sim
run blocks blocks qemu_cortex_m3
INSIDE
echo "capture: done"
