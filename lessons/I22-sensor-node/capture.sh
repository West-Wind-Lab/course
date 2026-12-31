#!/bin/bash
# Make the real output lesson I22 shows, in the Docker image:
#
#   bash lessons/I22-sensor-node/capture.sh
#
# The node in the simulator, on a small network inside the container
# (--network none), with the broker mosquitto: readings, a new interval, one
# that is refused, and a second start that remembers the interval. The node's
# tests with Twister. Two updates of an emulated ESP32 over its serial port
# with I17's emulator.py: version 2.0.0, and one with
# experiments/sensor_bug.c, which goes back. The ESP32's program with
# everything in it is built, not run. Logs are the output without the terminal
# colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I22-sensor-node
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --cap-add NET_ADMIN --device /dev/net/tun \
  --volume "$PWD":/work \
  --env HOME=/tmp --env ME="$(id -u)" \
  --entrypoint bash westwind -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I22-sensor-node
logs=$code/logs
trap 'chown -R "$ME:$ME" "$logs"' EXIT
me() { setpriv --reuid "$ME" --regid "$ME" --clear-groups "$@"; }  # root only for the network
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
must() {  # must NAME BOARD APP [OPTION...]: /tmp/NAME, /tmp/NAME.log
  local name=$1 board=$2 app=$3
  shift 3
  me west build -b "$board" -d "/tmp/$name" "$app" "$@" < /dev/null 2>&1 \
    | plain > "/tmp/$name.log" || { tail -n 20 "/tmp/$name.log"; echo "$name: the build failed"; exit 1; }
}
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }

# 1: the network
must sim native_sim "$code/node" -- -DEXTRA_CONF_FILE=network.conf
ip link set lo up
SUDO_USER=$ME bash "$code/pc/network.sh" > /tmp/network.log 2>&1 &
sleep 2
mosquitto -c "$code/pc/broker.conf" > /tmp/broker.log 2>&1 &
sleep 1
run() { me /tmp/sim/zephyr/zephyr.exe -rt -flash=/tmp/node.flash "-stop_at=$1" < /dev/null 2>&1 \
  | plain | grep -v "entropy source" > "$logs/$2.log"; }
mosquitto_sub -h 192.0.2.1 -t 'roof/#' -v -W 45 > "$logs/events.log" 2> /dev/null & listener=$!
run 34 first & node=$!
sleep 16
mosquitto_pub -h 192.0.2.1 -t roof/interval -m 2
sleep 8
mosquitto_pub -h 192.0.2.1 -t roof/interval -m 0
wait $node; wait $listener
run 14 second
has first "every 5 s"; has first "interval 2: saved"; has first "interval 0: refused"
has second "every 2 s"; has events "roof/temperature 21.5"

# 2: the tests
me west twister -T "$code/node/tests" -O /tmp/tw -p native_sim -j 2 < /dev/null 2>&1 | plain > /tmp/tw.log
grep -h -E "^ (PASS|FAIL) - |^SUITE" "$(find /tmp/tw -name handler.log)" > "$logs/tests.log"
has tests "SUITE PASS"

# 3: the updates
qemu=esp32_devkitc/esp32/procpu/qemu
for kind in good bad; do
  mkdir -p "/tmp/$kind/lessons/I22-sensor-node"
  cp -r "$code/node" "/tmp/$kind/lessons/I22-sensor-node/"
  ln -s /work/lessons/I13-out-of-tree-driver "/tmp/$kind/lessons/"
  sed -i 's/^VERSION_MAJOR = 1/VERSION_MAJOR = 2/' "/tmp/$kind/lessons/I22-sensor-node/node/VERSION"
done
cp "$code/experiments/sensor_bug.c" /tmp/bad/lessons/I22-sensor-node/node/src/sensor.c
chown -R "$ME:$ME" /tmp/good /tmp/bad
must one $qemu "$code/node" --sysbuild -- -DEXTRA_CONF_FILE=update.conf
must two $qemu /tmp/good/lessons/I22-sensor-node/node --sysbuild -- -DEXTRA_CONF_FILE=update.conf
must broken $qemu /tmp/bad/lessons/I22-sensor-node/node --sysbuild -- -DEXTRA_CONF_FILE=update.conf
signed=node/zephyr/zephyr.signed.bin
chown "$ME:$ME" "$logs"
board() { me python3 /work/lessons/I17-sysbuild-mcuboot/emulator.py /tmp/one/node/zephyr/flash_image.bin \
  /tmp/one/node/zephyr/qemu_efuse_eco3.bin "$logs" "$@" || exit 1; }
board "wait:node 1.0.0" save:one "smp:send-two:upgrade /tmp/two/$signed" "wait:is good" save:two
board "wait:node 1.0.0" save:x "smp:send-broken:upgrade /tmp/broken/$signed" "wait:node 1.0.0" save:broken
rm "$logs/x.log"
has two "node 2.0.0"; has broken "node 2.0.0"; has broken "back to the old version"; has broken "node 1.0.0"

# 4: everything, for the real board
must esp esp32_devkitc/esp32/procpu "$code/node" --sysbuild -- "-DEXTRA_CONF_FILE=network.conf;update.conf;wifi.conf.example"
grep -A5 "^Memory region" /tmp/esp.log | tail -n 6 > "$logs/esp.log" || exit 1
echo "the node ran, passed its tests, was updated and went back; the ESP32 built"
INSIDE
echo "capture: done"
