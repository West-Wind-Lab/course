#!/bin/bash
# Make the real output lesson B17 shows, in the Docker image:
#
#   bash lessons/B17-step-through/capture.sh
#
# Offline, as a user whose home is /home/you: builds the average app for
# QEMU's Cortex-M3, runs it, then debugs it with GDB (session.gdb) through
# QEMU's GDB server, and runs the fixed version. Then builds it for the Nucleo
# and tries to flash and debug with no board connected: the container has no
# USB at all. GDB runs from a file, with trace-commands on, so it prints each
# command after a "+"; the video shows "(gdb) " in its place. Logs are the
# output with the terminal colour codes removed.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B17-step-through
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work --tmpfs /home/you:mode=1777,exec \
  --env HOME=/home/you \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/B17-step-through
gdb=$ZEPHYR_SDK_INSTALL_DIR/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi-gdb
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
log() { local name=$1; shift; "$@" < /dev/null 2>&1 | plain > "$code/logs/$name"; echo "$name: exit ${PIPESTATUS[0]}"; }
cp -r $code/average ~/average

log build.log west build -b qemu_cortex_m3 -d ~/build-qemu ~/average
log run.txt timeout 4 west build -d ~/build-qemu -t run

timeout 45 west build -d ~/build-qemu -t debugserver < /dev/null > ~/server.txt 2>&1 &
sleep 4
log gdb.txt timeout 35 "$gdb" -q -batch -x $code/session.gdb ~/build-qemu/zephyr/zephyr.elf
kill %1; wait
plain < ~/server.txt > $code/logs/server.txt

# the fix: start every average at zero
sed -i 's/^\tfor (int i = 0; i < COUNT; i++) {/\tm->sum = 0;\n&/' ~/average/src/main.c
diff -u $code/average/src/main.c ~/average/src/main.c > $code/logs/fix.diff
log fixed.log west build -d ~/build-qemu
log fixed.run.txt timeout 4 west build -d ~/build-qemu -t run

# the Nucleo, with no board connected
log nucleo.log west build -b nucleo_f401re -d ~/build-nucleo $code/average
log flash-default.txt timeout 30 west flash -d ~/build-nucleo --no-rebuild
log flash.txt timeout 30 west flash -d ~/build-nucleo --no-rebuild -r openocd
log debug.txt timeout 30 west debug -d ~/build-nucleo --no-rebuild
log runners.txt west flash -d ~/build-nucleo --no-rebuild -H
INSIDE
echo "capture: done"
