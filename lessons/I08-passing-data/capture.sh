#!/bin/bash
# Make the real output lesson I08 shows, in the Docker image:
#
#   bash lessons/I08-passing-data/capture.sh
#
# Offline, in the image's own workspace: the three apps on native_sim and on
# QEMU's Cortex-M3. Logs are the output with the terminal colour codes
# removed.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I08-passing-data
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I08-passing-data
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
run() {  # run APP BOARD: build it, run it; logs/APP-BOARD.log and .run.txt
  local d=/tmp/$1-$2
  west build -b "$2" -d "$d" "$code/$1" < /dev/null 2>&1 | plain > "$code/logs/$1-$2.log"
  if [ "$2" = native_sim ]; then
    "$d/zephyr/zephyr.exe" --stop_at=2 < /dev/null 2>&1
  else  # QEMU never ends by itself: stopped after five seconds
    timeout 5 west build -d "$d" -t run < /dev/null 2>&1
  fi | plain > "$code/logs/$1-$2.run.txt"
  echo "$1 on $2: $(wc -l < "$code/logs/$1-$2.run.txt") lines"
}
for app in queue pipe bus; do
  run "$app" native_sim
  run "$app" qemu_cortex_m3
done
INSIDE
echo "capture: done"
