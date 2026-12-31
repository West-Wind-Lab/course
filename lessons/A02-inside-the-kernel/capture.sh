#!/bin/bash
# Make the real output lesson A02 shows, in the Docker image:
#
#   bash lessons/A02-inside-the-kernel/capture.sh
#
# The two threads on an emulated Arm board (mps2/an385, Cortex-M3), first
# alone, then stopped by GDB in the middle of one thread switch (session.gdb).
# zephyr/ gets the kernel's own files the video shows. Logs are the output
# without the terminal colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A02-inside-the-kernel
rm -rf "$code/logs" "$code/zephyr" && mkdir -p "$code/logs" "$code/zephyr"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A02-inside-the-kernel
logs=$code/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
tool() { find /opt/zephyr-sdk* -name "$1" -type f | sort | sed -n 1p; }

west build -b mps2/an385 -d /tmp/two "$code/two" < /dev/null > /tmp/two.log 2>&1 \
  || { tail -n 20 /tmp/two.log; echo "two: the build failed"; exit 1; }
timeout 20 west build -d /tmp/two -t run < /dev/null 2>&1 | plain > /tmp/run.log
grep -A9 "Booting Zephyr" /tmp/run.log | sed -n '1,10p' > "$logs/run.log"
has run "waiter: woke up"

elf=/tmp/two/zephyr/zephyr.elf
"$(tool qemu-system-arm)" -cpu cortex-m3 -machine mps2-an385 -nographic -vga none \
  -serial null -monitor none -kernel $elf -S -gdb tcp::1234 < /dev/null > /tmp/qemu.log 2>&1 &
qemu=$!
sleep 2
timeout 120 "$(tool 'arm-zephyr-eabi-gdb')" -q -batch -x "$code/session.gdb" $elf 2>&1 | plain > "$logs/gdb.log"
kill $qemu
has gdb "waiter_id: state 0x02"; has gdb "waiter_id: state 0x80"; has gdb "== back"
has gdb "z_impl_k_sem_take"

cp zephyr/kernel/sem.c zephyr/arch/arm/core/cortex_m/swap_helper.S \
  zephyr/arch/xtensa/core/xtensa_asm2_util.S "$code/zephyr/"
grep "define XCHAL_NUM_AREGS" \
  modules/hal/espressif/components/xtensa/esp32/include/xtensa/config/core-isa.h > "$logs/esp32.log" || exit 1
echo "the two threads ran, and GDB stopped them in the middle of a switch"
INSIDE
echo "capture: done"
