#!/bin/bash
# Make the real output lesson A11 shows, in the Docker image:
#
#   bash lessons/A11-mcuboot-production/capture.sh
#
# Offline, in the image's own workspace. Builds the station with MCUboot
# (sysbuild) for an emulated ESP32, with the test key and with a key made
# here, as versions 1, 2 and 3 (3 fails its self test), with and without the
# protection against old versions, and with overwrite only. emulator.py runs
# them in Espressif's QEMU, sends updates with smpmgr and cuts the power in
# the middle of a swap. The Nucleo and the ESP32 are built too, not run. The
# key is made in the container and goes away with it. Logs are the output
# without the terminal colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A11-mcuboot-production
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A11-mcuboot-production
logs=$code/logs
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
must() {  # must NAME BOARD APP [OPTION...]: /tmp/NAME, /tmp/NAME.log
  local name=$1 board=$2 app=$3
  shift 3
  west build --sysbuild -b "$board" -d "/tmp/$name" "$app" -- "$@" < /dev/null 2>&1 \
    | plain > "/tmp/$name.log" || { tail -n 20 "/tmp/$name.log"; echo "$name: the build failed"; exit 1; }
  if grep -q "got the value 'n'" "/tmp/$name.log"; then
    grep -A2 "got the value 'n'" "/tmp/$name.log"; echo "$name: a setting was dropped"; exit 1
  fi
}
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
hasnot() { if grep -q -- "$2" "$logs/$1.log"; then echo "$1: '$2'"; exit 1; fi; }
set_in() { grep -q "^$2=y" "/tmp/$1/zephyr/.config" || { echo "$1: $2 is not set"; exit 1; }; }
version() {  # version NAME MAJOR SELF_TEST: station/ as another version, /tmp/src/NAME/station
  mkdir -p "/tmp/src/$1" && cp -r "$code/station" "/tmp/src/$1/" || exit 1
  sed -i "s/^VERSION_MAJOR = 1/VERSION_MAJOR = $2/" "/tmp/src/$1/station/VERSION" || exit 1
  cp "$code/experiments/$3" "/tmp/src/$1/station/src/self_test.c" || exit 1
}
qemu=esp32_devkitc/esp32/procpu/qemu
signed=station/zephyr/zephyr.signed.bin

mkdir -p /tmp/keys
imgtool keygen -k /tmp/keys/own.pem -t rsa-2048 || exit 1
own='-DSB_CONFIG_BOOT_SIGNATURE_KEY_FILE="/tmp/keys/own.pem"'
forward=("-Dmcuboot_EXTRA_CONF_FILE=$code/no-downgrade/mcuboot.conf"
         "-Dstation_EXTRA_CONF_FILE=$code/no-downgrade/station.conf")
over=-DSB_CONFIG_MCUBOOT_MODE_OVERWRITE_ONLY=y
version two 2 self_test_2.c
version three 3 self_test_fails.c
version foreign 6 self_test_2.c && cp "$code/experiments/stranger.c" /tmp/src/foreign/station/src/main.c

must testkey $qemu "$code/station"
grep -m1 -A1 "Using default MCUboot signing key" /tmp/testkey.log | sed 's/^ *//' > "$logs/key.log"
must stranger $qemu /tmp/src/foreign/station
must one $qemu "$code/station" "$own"
if grep -q "Using default MCUboot signing key" /tmp/one.log; then echo "still the test key"; exit 1; fi
must two $qemu /tmp/src/two/station "$own"
must f1 $qemu "$code/station" "$own" "${forward[@]}"
must f2 $qemu /tmp/src/two/station "$own" "${forward[@]}"
must f3 $qemu /tmp/src/three/station "$own" "${forward[@]}"
set_in f2/mcuboot CONFIG_MCUBOOT_DOWNGRADE_PREVENTION
set_in f2/station CONFIG_MCUBOOT_BOOTLOADER_NO_DOWNGRADE
must o1 $qemu "$code/station" "$own" $over
must o3 $qemu /tmp/src/three/station "$own" $over
set_in o1/mcuboot CONFIG_BOOT_UPGRADE_ONLY
for n in one o1; do echo "$n $(stat -c %s /tmp/$n/mcuboot/zephyr/zephyr.bin)"; done > "$logs/mcuboot.log"

board() {  # board NAME STEP...: the emulated board, NAME in its flash
  local name=$1
  shift
  python3 "$code/emulator.py" "/tmp/$name/station/zephyr/flash_image.bin" \
    "/tmp/$name/station/zephyr/qemu_efuse_eco3.bin" "$logs" "$@" || exit 1
}
board testkey "wait:station 1.0.0" save:x "smp:send-stranger:upgrade /tmp/stranger/$signed" \
  "wait:hello from a stranger" save:stranger
board one "wait:station 1.0.0" save:x "smp:send-refused:upgrade /tmp/stranger/$signed" \
  "wait:station 1.0.0" save:refused
has send-refused "Upgrade complete"; hasnot refused "stranger"
board one "wait:station 1.0.0" save:x "send:upgrade /tmp/two/$signed" \
  "cut:cuts:/tmp/two/$signed:2,5,8,11,14" "wait:confirmed" save:after-cuts off "wait:station 2.0.0" save:again
has after-cuts "station 2.0.0"
board two "wait:station 2.0.0" save:x "smp:send-old:upgrade /tmp/one/$signed" "wait:confirmed" save:old
has old "station 1.0.0"
board f2 "wait:station 2.0.0" save:x "smp:send-old-refused:upgrade /tmp/f1/$signed" \
  "wait:station 2.0.0" save:old-refused
hasnot old-refused "station 1.0.0"
board f2 "wait:station 2.0.0" save:x "smp:send-revert:upgrade /tmp/f3/$signed" \
  "wait:station 2.0.0" save:revert
has revert "self test failed"
board o1 "wait:station 1.0.0" save:x "smp:send-overwrite:upgrade /tmp/o3/$signed" \
  "wait:self test failed" save:overwrite-1 "wait:self test failed" save:overwrite-2 \
  off "wait:self test failed" save:overwrite-3
rm "$logs/x.log"
cat "$logs"/overwrite-[123].log > "$logs/overwrite.log" && rm "$logs"/overwrite-[123].log
hasnot overwrite "station 1.0.0"

must nucleo nucleo_f401re "$code/station" "$own" "${forward[@]}"
must esp esp32_devkitc/esp32/procpu "$code/station" "$own" "${forward[@]}"
grep -A1 "^Memory region" /tmp/nucleo.log > "$logs/nucleo.log" || exit 1
echo "six updates sent, the power cut, the Nucleo and the ESP32 built"
INSIDE
echo "capture: done"
