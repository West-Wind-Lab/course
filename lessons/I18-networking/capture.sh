#!/bin/bash
# Make the real output lesson I18 shows, in the Docker image:
#
#   bash lessons/I18-networking/capture.sh
#
# Builds the station for native_sim and the ESP32. Then a small network inside
# the container (--network none: it has a network of its own, and the PC's is
# not touched): pc/network.sh makes the virtual network card and gives
# addresses and names, nc is the program on the PC that receives. The station
# runs 38 s in real time; nc is stopped after the first line and started again
# before the third. The ESP32's program is built, not run. Logs are the output
# without the terminal colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I18-networking
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --cap-add NET_ADMIN --device /dev/net/tun \
  --volume "$PWD":/work \
  --env HOME=/tmp --env ME="$(id -u)" \
  --entrypoint bash westwind -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I18-networking
logs=$code/logs
me() { setpriv --reuid "$ME" --regid "$ME" --clear-groups "$@"; }  # root only for the network
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
must() {  # must NAME BOARD [OPTION...]: /tmp/NAME, /tmp/NAME.log
  local name=$1 board=$2
  shift 2
  me west build -b "$board" -d "/tmp/$name" "$code/station" -- "$@" < /dev/null 2>&1 \
    | plain > "/tmp/$name.log" || { tail -n 20 "/tmp/$name.log"; echo "$name: the build failed"; exit 1; }
}
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }

must sim native_sim
must esp esp32_devkitc/esp32/procpu -DEXTRA_CONF_FILE=wifi.conf.example
grep -A3 "^Memory region" /tmp/esp.log > "$logs/esp.log" || exit 1
grep "WIFI_CREDENTIALS_STATIC_SSID" /tmp/esp/zephyr/.config > "$logs/esp-wifi.log" || exit 1

ip link set lo up
SUDO_USER=$ME bash "$code/pc/network.sh" > "$logs/network.log" 2>&1 &
sleep 2
receive() { exec nc -lk 4242 >> "$logs/pc.log"; }
receive & first=$!
(sleep 14; kill "$first"; sleep 10; receive) &
me /tmp/sim/zephyr/zephyr.exe -rt -stop_at=38 < /dev/null 2>&1 | plain > "$logs/station.log"
has station "my address is"; has station "not sent: -111"; has pc "temperature"; has network "DHCPACK"
[ "$(grep -v "^not" "$logs/station.log" | grep -c "^sent")" = 3 ] || { cat "$logs/station.log"; exit 1; }
chown -R "$ME:$ME" "$logs"
echo "the station sent over the network, the ESP32 built"
INSIDE
echo "capture: done"
