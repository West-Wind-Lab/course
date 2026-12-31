#!/bin/bash
# Make the real output lesson I17 shows, in the Docker image:
#
#   bash lessons/I17-sysbuild-mcuboot/capture.sh
#
# Offline, in the image's own workspace. Builds the station with MCUboot
# (sysbuild) for an emulated ESP32, three times more as version 2.0.0: a good
# one, one whose self test fails, and one signed with another key. Then
# emulator.py runs MCUboot and version 1.0.0 in Espressif's QEMU and sends
# each of the three over the serial port with smpmgr. The Nucleo and the ESP32
# are built too, not run. zephyr/ gets both boards' partitions. Logs are the
# output without the terminal colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I17-sysbuild-mcuboot
rm -rf "$code/logs" "$code/zephyr" && mkdir -p "$code/logs" "$code/zephyr"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I17-sysbuild-mcuboot
logs=$code/logs
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
must() {  # must NAME BOARD APP [OPTION...]: /tmp/NAME, /tmp/NAME.log
  local name=$1 board=$2 app=$3
  shift 3
  west build --sysbuild -b "$board" -d "/tmp/$name" "$app" -- "$@" < /dev/null 2>&1 \
    | plain > "/tmp/$name.log" || { tail -n 20 "/tmp/$name.log"; echo "$name: the build failed"; exit 1; }
}
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
qemu=esp32_devkitc/esp32/procpu/qemu

must one $qemu "$code/station"
(cd /tmp/one && ls -l mcuboot/zephyr/zephyr.bin station/zephyr/zephyr.signed.bin) \
  | awk '{print $5, $NF}' > "$logs/files.log"
grep -m1 -A1 "Using default MCUboot signing key" /tmp/one.log | sed 's/^ *//' > "$logs/key.log"

# version 2.0.0, as station/ in a folder of its own
mkdir -p /tmp/good /tmp/bad
cp -r "$code/station" /tmp/good/ && sed -i 's/^VERSION_MAJOR = 1/VERSION_MAJOR = 2/' /tmp/good/station/VERSION
cp -r /tmp/good/station /tmp/bad/ && cp "$code/experiments/self_test_fails.c" /tmp/bad/station/src/self_test.c
must two $qemu /tmp/good/station
must broken $qemu /tmp/bad/station
imgtool keygen -k /tmp/other.pem -t rsa-2048 || exit 1
must stranger $qemu /tmp/good/station '-DSB_CONFIG_BOOT_SIGNATURE_KEY_FILE="/tmp/other.pem"'

signed=station/zephyr/zephyr.signed.bin
board() { python3 "$code/emulator.py" /tmp/one/station/zephyr/flash_image.bin \
  /tmp/one/station/zephyr/qemu_efuse_eco3.bin "$logs" "$@" || exit 1; }
board "wait:station 1.0.0" save:one "smp:send-two:upgrade /tmp/two/$signed" \
  "wait:station 2.0.0" save:two off "wait:station 2.0.0" save:two-again
has one "station 1.0.0"; has send-two "Upgrade complete"; has two "confirmed"
board "wait:station 1.0.0" save:x "smp:send-broken:upgrade /tmp/broken/$signed" \
  "wait:station 1.0.0" save:broken "smp:state-broken:image state-read"
has broken "station 2.0.0"; has broken "self test failed"
board "wait:station 1.0.0" save:x "smp:send-stranger:upgrade /tmp/stranger/$signed" \
  "wait:station 1.0.0" save:stranger
if grep -q "station 2.0.0" "$logs/stranger.log"; then echo "the wrong key was accepted"; exit 1; fi
rm "$logs/x.log"

must nucleo nucleo_f401re "$code/station"
must esp esp32_devkitc/esp32/procpu "$code/station"
grep -A1 "^Memory region" /tmp/nucleo.log > "$logs/nucleo.log" || exit 1
grep "BOOT_SWAP_USING.*=y" /tmp/nucleo/mcuboot/zephyr/.config > "$logs/nucleo-swap.log" || exit 1
grep "BOOT_SWAP_USING.*=y" /tmp/one/mcuboot/zephyr/.config > "$logs/esp-swap.log" || exit 1
cp zephyr/boards/st/nucleo_f401re/nucleo_f401re.dts "$code/zephyr/" || exit 1
cp zephyr/dts/vendor/espressif/partitions_0x1000_default_4M.dtsi "$code/zephyr/" || exit 1
echo "three updates sent, the Nucleo and the ESP32 built"
INSIDE
echo "capture: done"
