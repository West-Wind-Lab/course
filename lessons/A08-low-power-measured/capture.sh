#!/bin/bash
# Make the real output lesson A08 shows, in the Docker image:
#
#   bash lessons/A08-low-power-measured/capture.sh
#
# The station on native_sim, three times: without power management, with it,
# and with a thread that polls. budget.py turns the times into a current. The
# builds for the Nucleo and the ESP32.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A08-low-power-measured
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A08-low-power-measured
logs=$code/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
build() { # build DIR BOARD APP [CONF...]
  local dir=$1 board=$2 app=$3; shift 3
  west build -b "$board" -d "/tmp/$dir" "$code/$app" -- "-DEXTRA_CONF_FILE=$(IFS=';'; echo "$*")" \
    < /dev/null 2>&1 | plain > "/tmp/$dir.log"
  local rc=${PIPESTATUS[0]}
  [ "$rc" = 0 ] || { tail -n 20 "/tmp/$dir.log"; echo "$dir: the build failed"; exit 1; }
  ! grep -A2 "got the value 'n'" "/tmp/$dir.log" || { echo "$dir: a setting dropped out"; exit 1; }
}
sizes() { grep -E "^Memory region|^ +[A-Za-z0-9_]+: +[0-9]+ B" "/tmp/$1.log" > "$logs/$1.log"; }

run() { # run NAME: twelve simulated seconds
  timeout 20 "/tmp/$1/zephyr/zephyr.exe" -no-rt -stop_at=12 2>&1 | plain | sed "s|^Stopped at .*||" \
    | sed '/^$/d' > "$logs/$1.log"
  has "$1" "^run "
}

build plain native_sim station; run plain
build stop native_sim station stop.conf; run stop
build poll native_sim station stop.conf poll.conf; run poll
python3 "$code/budget.py" "$logs/plain.log" "$logs/stop.log" "$logs/poll.log" > "$logs/budget.log"
has budget "^poll: "

build size-nucleo nucleo_f401re station; sizes size-nucleo; has size-nucleo FLASH
build size-nucleo-stop nucleo_f401re station stop.conf; sizes size-nucleo-stop; has size-nucleo-stop FLASH
build size-esp32-light esp32_devkitc/esp32/procpu station stop.conf; sizes size-esp32-light; has size-esp32-light FLASH
build size-esp32-deep esp32_devkitc/esp32/procpu deep; sizes size-esp32-deep; has size-esp32-deep FLASH
cat "$logs/budget.log"
INSIDE
echo "capture: done"
