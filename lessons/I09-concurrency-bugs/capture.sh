#!/bin/bash
# Make the real output lesson I09 shows, in the Docker image:
#
#   bash lessons/I09-concurrency-bugs/capture.sh
#
# Offline, in the image's own workspace: every variant on native_sim and on
# QEMU's Cortex-M3. Logs are the output with the terminal colour codes
# removed.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I09-concurrency-bugs
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I09-concurrency-bugs
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
run() {  # run NAME APP BOARD [OPTION...]: logs/NAME-BOARD.log and .run.txt
  local name=$1 app=$2 board=$3 d=/tmp/$1-$3
  shift 3
  west build -b "$board" -d "$d" "$code/$app" -- "$@" < /dev/null 2>&1 \
    | plain > "$code/logs/$name-$board.log"
  if [ "$board" = native_sim ]; then
    timeout 20 "$d/zephyr/zephyr.exe" --stop_at=2 < /dev/null 2>&1
  else  # QEMU never ends by itself: stopped after five seconds
    timeout 5 west build -d "$d" -t run < /dev/null 2>&1
  fi | plain > "$code/logs/$name-$board.run.txt"
  echo "$name on $board: $(wc -l < "$code/logs/$name-$board.run.txt") lines"
}
for board in native_sim qemu_cortex_m3; do
  run deadlock deadlock "$board"
  run lucky deadlock "$board" -DCONFIG_PAUSE_MS=0
  run order deadlock "$board" -DCONFIG_SAME_ORDER=y
  run assert deadlock "$board" -DCONFIG_ASSERT=y
  run chain chain "$board"
  run noinherit chain "$board" -DCONFIG_PRIORITY_CEILING=127
  run wait wait "$board"
done
INSIDE
echo "capture: done"
