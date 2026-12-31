#!/bin/bash
# Make the real output lesson I11 shows, in the Docker image:
#
#   bash lessons/I11-gdb/capture.sh
#
# Offline, in the image's own workspace, on QEMU's MPS2 AN385 (a Cortex-M3):
# the crash app as it is, its return address decoded, then with a core dump in
# the log, which Zephyr's two scripts turn into a file and GDB opens
# (session.gdb). Then the same app is built for the ESP32. GDB prints each
# command after a "+" (trace-commands); the video shows "(gdb) " in its place.
# Logs are the output with the terminal colour codes removed.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I11-gdb
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I11-gdb
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
build() {  # build NAME BOARD [OPTION...]: /tmp/NAME, logs/NAME.log
  local name=$1 board=$2
  shift 2
  west build -b "$board" -d "/tmp/$name" "$code/crash" -- "$@" < /dev/null 2>&1 \
    | plain > "$code/logs/$name.log" || { echo "$name: the build failed"; exit 1; }
}
qemu() {  # qemu NAME: QEMU never ends by itself, stopped after five seconds
  timeout 5 west build -d "/tmp/$1" -t run < /dev/null 2>&1 | plain > "$code/logs/$1.run.txt"
  echo "$1: $(wc -l < "$code/logs/$1.run.txt") lines"
}
tools=$ZEPHYR_SDK_INSTALL_DIR/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi
scripts=zephyr/scripts/coredump

build crash mps2/an385
qemu crash
lr=$(sed -n 's/.*r14\/lr: *\(0x[0-9a-f]*\).*/\1/p' "$code/logs/crash.run.txt")
"$tools-addr2line" -f -p -e /tmp/crash/zephyr/zephyr.elf "$lr" > "$code/logs/addr2line.txt"

build dump mps2/an385 -DEXTRA_CONF_FILE=dump.conf
qemu dump
python3 $scripts/coredump_serial_log_parser.py "$code/logs/dump.run.txt" /tmp/core.bin \
  > "$code/logs/parser.txt" 2>&1
timeout 40 python3 $scripts/coredump_gdbserver.py /tmp/dump/zephyr/zephyr.elf /tmp/core.bin \
  > "$code/logs/server.txt" 2>&1 &
sleep 3
timeout 30 "$tools-gdb" -q -batch -x "$code/session.gdb" /tmp/dump/zephyr/zephyr.elf \
  < /dev/null 2>&1 | plain > "$code/logs/gdb.txt"
echo "gdb: $(wc -l < "$code/logs/gdb.txt") lines"

build esp32 esp32_devkitc/esp32/procpu -DEXTRA_CONF_FILE=dump.conf
echo "esp32: built"
INSIDE
echo "capture: done"
