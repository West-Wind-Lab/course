#!/bin/bash
# Make the real output lesson A13 shows, in the Docker image:
#
#   bash lessons/A13-two-cores/capture.sh
#
# Offline, in the image's own workspace. Runs "together" (one program on both
# cores, SMP) on an emulated PC with two cores and with one, then the station
# and the sensor (two programs, AMP) on Espressif's emulated ESP32: each core
# with its own serial port. Then the same without the waits at the start, and
# with a crash on the main core. The version for the real board is built, not
# run. Logs are the output without the terminal colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A13-two-cores
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A13-two-cores
logs=$code/logs
plain() { sed 's/\x1b\[[0-9;?]*[a-zA-Z]//g; s/\r$//; s/\x1bc//g'; }
checked() {  # checked NAME: the build's exit code is $?
  [ "$2" = 0 ] || { tail -n 25 "/tmp/$1.log"; echo "$1: the build failed"; exit 1; }
  if grep -q "got the value 'n'" "/tmp/$1.log"; then
    grep -A2 "got the value 'n'" "/tmp/$1.log"; echo "$1: a setting was dropped"; exit 1
  fi
}
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
hasnot() { if grep -q -- "$2" "$logs/$1.log"; then echo "$1: '$2'"; cat "$logs/$1.log"; exit 1; fi; }

# one program on both cores: an emulated PC, built with the image's own GCC
for one in both one; do
  extra=()
  [ "$one" = one ] && extra=(-- "-DEXTRA_CONF_FILE=one-core.conf")
  ZEPHYR_TOOLCHAIN_VARIANT=host west build -b qemu_x86_64 -d "/tmp/$one" "$code/together" "${extra[@]}" \
    < /dev/null > "/tmp/$one.log" 2>&1
  checked "$one" $?
  # the fastest of five: the laptop may pause this container when it is hot
  best=999999
  for _ in 1 2 3 4 5; do
    timeout 15 env ZEPHYR_TOOLCHAIN_VARIANT=host west build -d "/tmp/$one" -t run < /dev/null 2>&1 \
      | plain | grep -E "starts on core|both done" > "/tmp/$one.out"
    ms=$(sed -n 's/^both done after \([0-9]*\) ms$/\1/p' "/tmp/$one.out")
    if [ -n "$ms" ] && [ "$ms" -lt "$best" ]; then
      best=$ms
      cp "/tmp/$one.out" "$logs/$one.log"
    fi
  done
  has "$one" "both done"
done

# two programs, one for each core
pair() {  # pair NAME BOARD [OPTION...]
  local name=$1 board=$2
  shift 2
  west build --sysbuild -b "$board" -d "/tmp/$name" "$code/station" -- "$@" < /dev/null 2>&1 | plain > "/tmp/$name.log"
  checked "$name" "${PIPESTATUS[0]}"
}
run() {  # run NAME SECONDS: logs/NAME-station.log and logs/NAME-sensor.log
  local main=/tmp/$1/station/zephyr
  cp "$main/flash_image.bin" "/tmp/$1.flash" || exit 1
  dd if="/tmp/$1/sensor/zephyr/zephyr.signed.bin" of="/tmp/$1.flash" bs=4096 seek=$((0x2c0000 / 4096)) \
    conv=notrunc status=none || exit 1
  timeout "$2" "$ESPRESSIF_QEMU_PATH/qemu-system-xtensa" -nographic -machine esp32 -monitor none \
    -drive "file=/tmp/$1.flash,if=mtd,format=raw" \
    -drive "file=$main/qemu_efuse_eco3.bin,if=none,format=raw,id=efuse" \
    -global driver=nvram.esp32.efuse,property=drive,value=efuse \
    -serial "file:/tmp/$1.0" -serial "file:/tmp/$1.1" < /dev/null > /dev/null 2>&1
  plain < "/tmp/$1.0" > "$logs/$1-boot.log"
  sed -n '/Booting Zephyr/,$p' "$logs/$1-boot.log" > "$logs/$1-station.log"
  plain < "/tmp/$1.1" > "$logs/$1-sensor.log"
}
qemu=esp32_devkitc/esp32/procpu/qemu
pair pair "$qemu"
run pair 16
has pair-station "wind 4:"
for _ in 1 2; do run pair 16; has pair-station "wind 4:"; done # three starts, not one lucky one
has pair-station "busy for three"; has pair-station "done"
has pair-sensor "measured 12"; hasnot pair-station "<err>"; hasnot pair-sensor "<err>"

pair early "$qemu" -DCONFIG_APP_WAIT=n -Dsensor_CONFIG_APP_START_DELAY=0
run early 12
has early-station "<err>"; hasnot early-station "wind 1"

pair crash "$qemu" -DCONFIG_APP_CRASH=y
run crash 20
has crash-station "Halting system"; has crash-sensor "measured 20"

pair real esp32_devkitc/esp32/procpu
for one in station sensor; do
  grep "Memory region" -A12 "/tmp/real/$one/zephyr/none" 2> /dev/null
  stat -c "$one %s" "/tmp/real/$one/zephyr/zephyr.signed.bin"
done > "$logs/size.log"
cp /tmp/real.log "$logs/real-build.log"
echo "together, two programs, too early, a crash; the real board's version built"
INSIDE
echo "capture: done"
