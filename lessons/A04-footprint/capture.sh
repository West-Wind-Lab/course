#!/bin/bash
# Make the real output lesson A04 shows, in the Docker image:
#
#   bash lessons/A04-footprint/capture.sh
#
# The station for the Nucleo (MCUboot's slot, 128 KiB): first with debug.conf
# (it must not fit), then without it, then one saving after another, each on
# top of the ones before; the size report of the second build; the end result
# running on an emulated Arm board; and the ESP32's sizes. Every build is
# clean.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A04-footprint
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A04-footprint
logs=$code/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
build() { # build LOG BOARD CONF...: the memory table, or the linker's error
  local log=$1 board=$2; shift 2
  rm -rf /tmp/build
  west build -b "$board" -d /tmp/build "$code/station" -- \
    "-DEXTRA_CONF_FILE=$(IFS=';'; echo "$*")" < /dev/null 2>&1 | plain > "/tmp/$log.log"
  local rc=${PIPESTATUS[0]}
  grep -E "^Memory region|^ +[A-Za-z0-9_]+: +[0-9]+ B|overflowed by" "/tmp/$log.log" \
    | sed 's/^.*ld\(\.bfd\)*: //' > "$logs/$log.log"
  return "$rc"
}

if build 0-debug nucleo_f401re debug.conf; then echo "the debug build fits"; cat "$logs/0-debug.log"; exit 1; fi
has 0-debug "overflowed by"
build 1-release nucleo_f401re || { tail -n 20 /tmp/1-release.log; exit 1; }
for kind in rom ram; do
  west build -d /tmp/build -t ${kind}_report < /dev/null 2>&1 | plain | grep -E '[0-9.]+%' > "$logs/$kind.log"
done
has rom "adc_stm32.c"; has ram "kheap"
build 2-sensors nucleo_f401re sensors.conf || { tail -n 20 /tmp/2-sensors.log; exit 1; }
build 3-shell nucleo_f401re sensors.conf shell.conf || { tail -n 20 /tmp/3-shell.log; exit 1; }
build 4-lto nucleo_f401re sensors.conf shell.conf lto.conf || { tail -n 20 /tmp/4-lto.log; exit 1; }
build 5-ram nucleo_f401re sensors.conf shell.conf lto.conf ram.conf || { tail -n 20 /tmp/5-ram.log; exit 1; }
build esp32 esp32_devkitc/esp32/procpu || { tail -n 20 /tmp/esp32.log; exit 1; }
build esp32-small esp32_devkitc/esp32/procpu shell.conf ram.conf || { tail -n 20 /tmp/esp32-small.log; exit 1; }

build mps2 mps2/an385 shell.conf lto.conf ram.conf || { tail -n 20 /tmp/mps2.log; exit 1; }
timeout 20 west build -d /tmp/build -t run < /dev/null 2>&1 | plain \
  | sed "s/\x1b\[[0-9;]*[A-Za-z]//g; s/uart:~[$] //g" | grep -A5 "Booting Zephyr" > "$logs/run.log"
has run "wind: 4.1 m/s"
echo "the diet is measured, and the small station runs"
INSIDE
echo "capture: done"
