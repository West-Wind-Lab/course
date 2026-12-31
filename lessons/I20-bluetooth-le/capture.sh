#!/bin/bash
# Make the real output lesson I20 shows, in the Docker image:
#
#   bash lessons/I20-bluetooth-le/capture.sh
#
# Offline, in the image's own workspace. Builds the station and the program
# that plays the phone for nrf52_bsim, and runs both over BabbleSim's
# simulated radio: Zephyr's own Bluetooth stack on both sides, 40 simulated
# seconds. Then the same with a station that does not advertise again after a
# phone has left (without its .recycled line). The ESP32's program is built,
# not run. Logs start with the simulated time in seconds.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I20-bluetooth-le
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp --env USER=lab \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I20-bluetooth-le
logs=$code/logs
must() {  # must NAME BOARD APP: /tmp/NAME, /tmp/NAME.log
  west build -b "$2" -d "/tmp/$1" "$3" < /dev/null > "/tmp/$1.log" 2>&1 \
    || { tail -n 20 "/tmp/$1.log"; echo "$1: the build failed"; exit 1; }
}
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }

must station nrf52_bsim "$code/station"
must phone nrf52_bsim "$code/phone"
mkdir -p /tmp/once && cp -r "$code/station" /tmp/once/
sed -i '/recycled = advertise/d' /tmp/once/station/src/main.c
if grep -q recycled /tmp/once/station/src/main.c; then echo "the .recycled line is still there"; exit 1; fi
must once nrf52_bsim /tmp/once/station

# The simulator writes next to its programs: run a copy
mkdir -p /tmp/bsim && cp -r "$BSIM_OUT_PATH/bin" "$BSIM_OUT_PATH/lib" /tmp/bsim/
lines() { sed -n 's/^d_0[01]: @00:00:\([0-9]*\.[0-9]\)[0-9]*  /\1 /p' "$1"; }
air() {  # air STATION NAME: the station and the phone, 40 s on one radio
  mkdir -p "/tmp/bsim/results/$2"
  (cd /tmp/bsim/bin || exit 1
   "/tmp/$1/zephyr/zephyr.exe" "-s=$2" -d=0 > "/tmp/$2-station.log" 2>&1 &
   /tmp/phone/zephyr/zephyr.exe "-s=$2" -d=1 > "/tmp/$2-phone.log" 2>&1 &
   ./bs_2G4_phy_v1 "-s=$2" -D=2 -sim_length=40e6 > "/tmp/$2-radio.log" 2>&1
   wait) || { tail "/tmp/$2-radio.log"; exit 1; }
  lines "/tmp/$2-station.log" > "$logs/$2-station.log"
  lines "/tmp/$2-phone.log" > "$logs/$2-phone.log"
}
air station good
air once once
has good-phone "read: 21.50"; has good-phone "notified: 21.60"; has good-station "every 2 s now"
[ "$(grep -c "connected: 0" "$logs/good-phone.log")" = 2 ] || { cat "$logs/good-phone.log"; exit 1; }
has once-phone "nothing found"

must esp esp32_devkitc/esp32/procpu "$code/station"
grep -A3 "^Memory region" /tmp/esp.log > "$logs/esp.log" || exit 1
echo "read, notified, written, and found again; the ESP32 built"
INSIDE
echo "capture: done"
