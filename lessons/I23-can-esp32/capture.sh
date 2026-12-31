#!/bin/bash
# Make the real output lesson I23 shows, in the Docker image:
#
#   bash lessons/I23-can-esp32/capture.sh
#
# The engine and the dashboard in one program on native_sim, on its loopback
# CAN bus: as it is, with a wider mask, and with an engine that stops. The
# programs of the two ESP32 boards are built, not run. Logs are the output
# without the terminal colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I23-can-esp32
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
app=/work/lessons/I23-can-esp32/car
logs=/work/lessons/I23-can-esp32/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
must() {  # must NAME BOARD [OPTION...]: /tmp/NAME, /tmp/NAME.log
  local name=$1 board=$2
  shift 2
  west build -b "$board" -d "/tmp/$name" "$app" -- "$@" < /dev/null 2>&1 \
    | plain > "/tmp/$name.log" || { tail -n 20 "/tmp/$name.log"; echo "$name: the build failed"; exit 1; }
}
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
run() { "/tmp/$1/zephyr/zephyr.exe" -rt "-stop_at=$2" < /dev/null 2>&1 | plain > "$logs/$1.log"; }

must normal native_sim
must wide native_sim -DCONFIG_APP_MASK=0x7f0
must quiet native_sim -DCONFIG_APP_ROUNDS=3
run normal 4
run wide 4
run quiet 8
has normal "speed 50.5 km/h"; has wide "also here: ID 101"; has quiet "speed --"
if grep -q "also here" "$logs/normal.log" || grep -q "ID 200" "$logs/wide.log"; then
  echo "a filter let too much in"; exit 1
fi

for role in engine dashboard; do
  must "$role" esp32_devkitc/esp32/procpu "-DEXTRA_CONF_FILE=$role.conf"
  grep -A5 "^Memory region" "/tmp/$role.log" > "$logs/$role.log" || exit 1
done
echo "three runs in the simulator; the engine and the dashboard built for the ESP32"
INSIDE
echo "capture: done"
