#!/bin/bash
# Make the real output lesson A07 shows, in the Docker image:
#
#   bash lessons/A07-field-forensics/capture.sh
#
# The station on an emulated Arm board (mps2/an385): it crashes, restarts and
# prints the core dump it kept; then the same with a thread that hangs. Both
# dumps are opened in GDB with Zephyr's own scripts. The desk program on
# native_sim: as it is, with asserts, and with the address sanitizer. The size
# of the dump code on the Nucleo and the ESP32.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A07-field-forensics
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A07-field-forensics
logs=$code/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
tool() { find /opt/zephyr-sdk* -name "$1" -type f | sort | sed -n 1p; }
build() { # build DIR BOARD APP [CONF...]
  local dir=$1 board=$2 app=$3; shift 3
  west build -b "$board" -d "/tmp/$dir" "$code/$app" -- "-DEXTRA_CONF_FILE=$(IFS=';'; echo "$*")" \
    < /dev/null 2>&1 | plain > "/tmp/$dir.log"
  local rc=${PIPESTATUS[0]}
  [ "$rc" = 0 ] || { tail -n 20 "/tmp/$dir.log"; echo "$dir: the build failed"; exit 1; }
  ! grep -A2 "got the value 'n'" "/tmp/$dir.log" || { echo "$dir: a setting dropped out"; exit 1; }
}
sizes() { grep -E "^Memory region|^ +[A-Za-z0-9_]+: +[0-9]+ B" "/tmp/$1.log" > "$logs/$1.log"; }
field() { # field NAME: run it, and open the dump it sends home
  timeout 12 west build -d "/tmp/$1" -t run < /dev/null 2>&1 | plain \
    | sed -n '/Booting Zephyr/,/#CD:END/p' | grep -v '^qemu-system' > "$logs/$1.log"
  has "$1" "a dump from last time"; has "$1" "#CD:END#"
  python3 zephyr/scripts/coredump/coredump_serial_log_parser.py "$logs/$1.log" "/tmp/$1.bin" \
    > "$logs/$1-parse.log"
  python3 zephyr/scripts/coredump/coredump_gdbserver.py "/tmp/$1/zephyr/zephyr.elf" "/tmp/$1.bin" \
    > /tmp/server.log 2>&1 &
  local server=$!
  sleep 4
  timeout 100 "$(tool arm-zephyr-eabi-gdb)" -q -batch -x "$code/$1.gdb" "/tmp/$1/zephyr/zephyr.elf" 2>&1 \
    | plain | sed "s|$code/||g; s|/opt/zephyrproject/||g" > "$logs/$1-gdb.log"
  kill $server 2> /dev/null
  sleep 1
}

build crash mps2/an385 station dump.conf
field crash; has crash "Division by zero"; has crash-gdb "return sum / count"; has crash-gdb " = 0"
build hang mps2/an385 station dump.conf hang.conf
field hang; has hang "sender is stuck"; has hang-gdb "k_sem_take(&answer"

build desk native_sim desk
build desk-assert native_sim desk assert.conf
build desk-asan native_sim desk asan.conf
for dir in desk desk-assert desk-asan; do
  timeout 20 /tmp/$dir/zephyr/zephyr.exe -no-rt -stop_at=0.2 2>&1 | plain | sed "s|$code/||g; s|/opt/zephyrproject/||g" > "$logs/$dir.log"
done
has desk "station: mountain"; has desk-assert "no samples"; has desk-asan "heap-buffer-overflow"

for board in nucleo_f401re esp32_devkitc/esp32/procpu; do
  name=${board%%_*}
  build "size-$name" "$board" station; sizes "size-$name"; has "size-$name" FLASH
  # the ESP32 has 4 KiB for a dump, and no dump of all threads
  dump=dump.conf; [ "$name" = esp32 ] && dump=dump-small.conf
  build "size-$name-dump" "$board" station "$dump"; sizes "size-$name-dump"; has "size-$name-dump" FLASH
done
echo "both dumps came home and opened in GDB; the desk found two bugs"
INSIDE
echo "capture: done"
