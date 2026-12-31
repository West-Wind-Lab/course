#!/bin/bash
# Make the real output lesson I13 shows, in the Docker image:
#
#   bash lessons/I13-out-of-tree-driver/capture.sh
#
# Offline, in the image's own workspace: the thermo module's app on native_sim
# with the emulated chip; without the emulated chip; with the raw value
# unsigned (a mistake, made in a copy); and without CONFIG_SENSOR (that build
# must fail). Then the app is built for the Nucleo. Logs are the output with
# the terminal colour codes removed.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I13-out-of-tree-driver
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I13-out-of-tree-driver
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
build() {  # build NAME BOARD MODULE [OPTION...]: /tmp/NAME, logs/NAME.log
  local name=$1 board=$2 module=$3
  shift 3
  west build -b "$board" -d "/tmp/$name" "$module/app" -- "$@" < /dev/null 2>&1 \
    | plain > "$code/logs/$name.log"
}
must() { build "$@" || { echo "$1: the build failed"; exit 1; }; }
run() {  # run NAME: stopped after three seconds of its own time
  timeout 120 "/tmp/$1/zephyr/zephyr.exe" -stop_at=3 < /dev/null 2>&1 | plain > "$code/logs/$1.run.txt"
  echo "$1: $(grep -c ' C$' "$code/logs/$1.run.txt") readings"
}

must good native_sim "$code/thermo"
run good
must nochip native_sim "$code/thermo" -DCONFIG_THERMO_EMUL=n
run nochip

cp -r "$code/thermo" /tmp/unsigned-src
sed -i 's/\tint16_t raw;/\tuint16_t raw;/' /tmp/unsigned-src/drivers/sensor/thermo/thermo.c
diff -u "$code/thermo/drivers/sensor/thermo/thermo.c" /tmp/unsigned-src/drivers/sensor/thermo/thermo.c \
  | tail -n +3 > "$code/logs/unsigned.diff"
must unsigned native_sim /tmp/unsigned-src
run unsigned

cp -r "$code/thermo" /tmp/nosensor-src
sed -i '/CONFIG_SENSOR=y/d' /tmp/nosensor-src/app/prj.conf
if build nosensor native_sim /tmp/nosensor-src; then
  echo "nosensor: the build should have failed"; exit 1
fi

must nucleo nucleo_f401re "$code/thermo"
echo "nucleo: built"
INSIDE
echo "capture: done"
