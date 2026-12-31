#!/bin/bash
# Make the real output lesson I16 shows, in the Docker image:
#
#   bash lessons/I16-storing-data/capture.sh
#
# Offline, in the image's own workspace. On native_sim, each program runs
# twice on the same flash file: with no storage system, with NVS, and with the
# Nucleo's 128 KB flash blocks, with NVS (must refuse them) and with ZMS. The
# wear program counts erases, with and without CONFIG_ZMS_NO_DOUBLE_WRITE. The
# Nucleo build runs without its overlay (must fail) and with it. zephyr/ gets
# the Nucleo's devicetree and the lines of the flash driver with the chip's
# block sizes. Logs are the output without the terminal colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I16-storing-data
rm -rf "$code/logs" "$code/zephyr" && mkdir -p "$code/logs" "$code/zephyr"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I16-storing-data
more=$code/experiments
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
build() {  # build NAME BOARD APP [OPTION...]: /tmp/NAME, /tmp/NAME.log
  local name=$1 board=$2 app=$3
  shift 3
  west build -b "$board" -d "/tmp/$name" "$app" -- "$@" < /dev/null 2>&1 \
    | plain > "/tmp/$name.log"
}
must() { build "$@" || { tail -n 20 "/tmp/$1.log"; echo "$1: the build failed"; exit 1; }; }
run() {  # run NAME LOG: the program once, on its own flash file
  "/tmp/$1/zephyr/zephyr.exe" "-flash=/tmp/$1.bin" -no-rt -stop_at=100 < /dev/null 2>&1 \
    | plain > "$code/logs/$2.log"
}
has() { grep -q -- "$2" "$code/logs/$1.log" || { echo "$1: no '$2'"; cat "$code/logs/$1.log"; exit 1; }; }

must none native_sim "$code/station" "-DEXTRA_CONF_FILE=$more/none.conf"
run none none-1; run none none-2
has none-1 "failed"; has none-2 "offset: 0"
must nvs native_sim "$code/station" "-DEXTRA_CONF_FILE=$more/nvs.conf"
run nvs nvs-1; run nvs nvs-2
has nvs-1 "ok"; has nvs-2 "offset: -300"
must bignvs native_sim "$code/station" "-DEXTRA_CONF_FILE=$more/nvs.conf" \
  "-DEXTRA_DTC_OVERLAY_FILE=$more/big_blocks.overlay"
run bignvs big-nvs
has big-nvs "error -33"
must bigzms native_sim "$code/station" "-DEXTRA_DTC_OVERLAY_FILE=$more/big_blocks.overlay"
run bigzms big-zms-1; run bigzms big-zms-2
has big-zms-1 "ok"; has big-zms-2 "offset: -300"
must wear native_sim "$more/wear"
run wear wear
must once native_sim "$more/wear" -DCONFIG_ZMS_NO_DOUBLE_WRITE=y
run once wear-once
has wear " 0 errors"; has wear-once " 0 errors"

cp -r "$code/station" /tmp/station && rm /tmp/station/boards/nucleo_f401re.overlay
if build nopart nucleo_f401re /tmp/station; then echo "nopart: should have failed"; exit 1; fi
grep -m1 "storage_partition.*undeclared" /tmp/nopart.log > "$code/logs/nopart.log" \
  || { echo "nopart: another error"; exit 1; }
must nucleo nucleo_f401re "$code/station"
grep -A1 "^Memory region" /tmp/nucleo.log > "$code/logs/nucleo.log" || exit 1
cp zephyr/boards/st/nucleo_f401re/nucleo_f401re.dts "$code/zephyr/" || exit 1
grep -n "pages_count\|FLASH_SIZE" zephyr/drivers/flash/flash_stm32f4x.c > "$code/zephyr/flash_blocks.txt" || exit 1
grep -B1 "max-erase-time" zephyr/dts/arm/st/f4/stm32f4.dtsi > "$code/zephyr/erase_time.txt" || exit 1
echo "6 programs ran, the Nucleo built"
INSIDE
echo "capture: done"
