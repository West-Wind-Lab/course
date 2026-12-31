#!/bin/bash
# Make the real output lesson I19 shows, in the Docker image:
#
#   bash lessons/I19-mqtt-http/capture.sh
#
# Builds the station for native_sim and the ESP32, and once more with the
# default limit of 4 connections. Then a small network inside the container
# (--network none: it has a network of its own), with pc/network.sh and the
# broker mosquitto. Three runs in real time: the station publishes, answers
# curl and is stopped (the broker publishes its last will); the broker is
# stopped and started again; the station with 4 connections does not answer
# curl. The ESP32's program is built, not run. Logs are the output without the
# terminal colour codes; lines of events.log start with the seconds since the
# first one.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I19-mqtt-http
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --cap-add NET_ADMIN --device /dev/net/tun \
  --volume "$PWD":/work \
  --env HOME=/tmp --env ME="$(id -u)" \
  --entrypoint bash westwind -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I19-mqtt-http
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
must few native_sim -DCONFIG_NET_MAX_CONN=4 -DCONFIG_NET_MAX_CONTEXTS=6 -DCONFIG_LOG=y -DCONFIG_NET_LOG=y
must esp esp32_devkitc/esp32/procpu -DEXTRA_CONF_FILE=wifi.conf.example
grep -A3 "^Memory region" /tmp/esp.log > "$logs/esp.log" || exit 1

ip link set lo up
SUDO_USER=$ME bash "$code/pc/network.sh" > /tmp/network.log 2>&1 &
sleep 2
broker() { exec mosquitto -c "$code/pc/broker.conf" >> /tmp/broker.log 2>&1; }
broker & first=$!
sleep 1
run() { me "/tmp/$1/zephyr/zephyr.exe" -rt "-stop_at=$2" < /dev/null 2>&1 | plain > "$logs/$3.log"; }
get() { curl -s --max-time 5 "$@"; }

# 1: publish, answer, die
(mosquitto_sub -h 192.0.2.1 -t 'roof/#' -v -W 60 2> /dev/null | while read -r line; do
  echo "$(date +%s) $line"; done > /tmp/events) & listener=$!
run sim 32 station & station=$!
sleep 14
address=$(sed -n 's/^my address is //p' "$logs/station.log")
get "http://$address/temperature" > "$logs/page.log"
get -o /dev/null -w '%{http_code}\n' "http://$address/other" > "$logs/other.log"
wait $station; date +%s > /tmp/stopped
wait $listener
awk 'NR == 1 { t = $1 } { $1 = $1 - t; print }' /tmp/events > "$logs/events.log"
awk -v end="$(cat /tmp/stopped)" '/offline/ { print $1 - end }' /tmp/events > "$logs/will-seconds.log"

# 2: the broker goes and comes back
run sim 40 broker-gone & station=$!
sleep 14; kill $first; sleep 6
broker &
wait $station

# 3: four connections only
run few 24 few & station=$!
sleep 12
for _ in 1 2 3 4; do get -o /dev/null -w '%{http_code}\n' "http://$address/temperature"; done > "$logs/few-curl.log"
wait $station

has station "connected to the broker"; has events "roof/temperature"; has events "roof/status offline"
has page '"temperature"'; has other 404; has broker-gone "the broker is gone"; has few "MAX_CONN"
[ "$(grep -c "connected to the broker" "$logs/broker-gone.log")" = 2 ] || { cat "$logs/broker-gone.log"; exit 1; }
has few-curl 000
chown -R "$ME:$ME" "$logs"
echo "published, served and came back; the ESP32 built"
INSIDE
echo "capture: done"
