#!/bin/bash
# Make the real output lesson A05 shows, in the Docker image:
#
#   bash lessons/A05-user-mode-mpu/capture.sh
#
# The same program on an emulated Arm board with an MPU (mps2/an385,
# Cortex-M3), first without and then with user mode (user.conf); what the
# fault's two addresses are; the size of both builds for the Nucleo; and the
# ESP32's answer to user.conf.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A05-user-mode-mpu
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A05-user-mode-mpu
logs=$code/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
tool() { find /opt/zephyr-sdk* -name "$1" -type f | sort | sed -n 1p; }
build() { # build DIR BOARD [CONF]
  west build -b "$2" -d "/tmp/$1" "$code/house" -- ${3:+-DEXTRA_CONF_FILE=$3} < /dev/null 2>&1 \
    | plain > "/tmp/$1.log"
  local rc=${PIPESTATUS[0]}
  [ "$rc" = 0 ] || { tail -n 20 "/tmp/$1.log"; echo "$1: the build failed"; exit 1; }
}
run() { # run DIR LOG
  timeout 10 west build -d "/tmp/$1" -t run < /dev/null 2>&1 | plain | sed -n '/Booting Zephyr/,/still here/p' > "$logs/$2.log"
}
sizes() { grep -E "^Memory region|^ +[A-Za-z0-9_]+: +[0-9]+ B" "/tmp/$1.log" > "$logs/$2.log"; }

build open mps2/an385
run open open
has open "house: wind -1"; has open "fan: 900 percent"; has open "house: still here"

build wall mps2/an385 user.conf
run wall wall
has wall "MPU FAULT"; has wall "house: wind 42, bell 0, visits 1"; has wall "does not have permission"
has wall "cooler: 900 gives -22"; has wall "house: still here"

elf=/tmp/wall/zephyr/zephyr.elf
data=$(sed -n 's/.*MMFAR Address: 0x//p' "$logs/wall.log" | sed -n 1p)
pc=$(sed -n 's/.*(r15\/pc): //p' "$logs/wall.log" | sed -n 1p)
"$(tool arm-zephyr-eabi-nm)" $elf | grep "^$data" > "$logs/who.log"
"$(tool arm-zephyr-eabi-addr2line)" -e $elf "$pc" | sed 's|.*/house/||' >> "$logs/who.log"
has who " wind$"; has who "src/guests.c:"

build open-f401 nucleo_f401re && sizes open-f401 size-open
build wall-f401 nucleo_f401re user.conf && sizes wall-f401 size-wall
has size-wall "FLASH"
build esp32 esp32_devkitc/esp32/procpu user.conf
grep -A1 "USERSPACE (defined" /tmp/esp32.log > "$logs/esp32.log"
has esp32 "got the value 'n'"
echo "without the wall, the guest changed the wind; with it, only the guest had to go"
INSIDE
echo "capture: done"
