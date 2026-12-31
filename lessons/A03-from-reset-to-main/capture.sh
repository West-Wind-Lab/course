#!/bin/bash
# Make the real output lesson A03 shows, in the Docker image:
#
#   bash lessons/A03-from-reset-to-main/capture.sh
#
# The program on an emulated Arm board (mps2/an385, Cortex-M3), first alone,
# then followed by GDB from reset to main (session.gdb), then counted step by
# step (count.gdb). Also the list of init calls and the linker map of the same
# build, and the init calls of the Nucleo's build. zephyr/ gets Zephyr's own
# files the video shows.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A03-from-reset-to-main
rm -rf "$code/logs" "$code/zephyr" && mkdir -p "$code/logs" "$code/zephyr"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A03-from-reset-to-main
logs=$code/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
tool() { find /opt/zephyr-sdk* -name "$1" -type f | sort | sed -n 1p; }
levels() { west build -d "$1" -t initlevels < /dev/null 2>&1 | plain | sed -n '/^EARLY/,$p'; }

for board in mps2/an385 nucleo_f401re; do
  dir=/tmp/${board%%/*}
  west build -b "$board" -d "$dir" "$code/boot" < /dev/null > "$dir.log" 2>&1 \
    || { tail -n 20 "$dir.log"; echo "$board: the build failed"; exit 1; }
done
timeout 15 west build -d /tmp/mps2 -t run < /dev/null 2>&1 | plain > /tmp/run.log
grep -E "^(early|before the|after the|application|main:|light:|lucky:|\*\*\* Booting)" /tmp/run.log > "$logs/run.log"
has run "main: 4 calls before me"; has run "light: red"; has run "lucky: 7"

elf=/tmp/mps2/zephyr/zephyr.elf
debug() {
  "$(tool qemu-system-arm)" -cpu cortex-m3 -machine mps2-an385 -nographic -vga none \
    -serial null -monitor none -kernel $elf -S -gdb tcp::1234 < /dev/null > /tmp/qemu.log 2>&1 &
  local qemu=$!
  sleep 2
  timeout 280 "$(tool 'arm-zephyr-eabi-gdb')" -q -batch -x "$code/$1.gdb" $elf 2>&1 | plain > "$logs/$2.log"
  kill $qemu
  sleep 1
}
debug session gdb
has gdb "z_arm_reset + 1"; has gdb "in flash: 7"; has gdb "z_main_stack"; has gdb "calls: 4"
debug count count
sed -i -n '/^instructions before main/p' "$logs/count.log"
has count "instructions before main"

levels /tmp/mps2 > "$logs/initlevels.log"; has initlevels "early(NULL)"
levels /tmp/nucleo_f401re > "$logs/initlevels-f401.log"; has initlevels-f401 "uart_stm32_init"
grep -E "^ \.z_init_|__init_[A-Z_0-9]+_start = |^ \._light\.static|_light_list_(start|end) = " \
  /tmp/mps2/zephyr/zephyr.map > "$logs/map.log"
has map "_light_list_start"

cp zephyr/kernel/init.c zephyr/arch/arm/core/cortex_m/{reset.S,vector_table.S,prep_c.c} "$code/zephyr/"
echo "the program ran, and GDB followed it from reset to main"
INSIDE
echo "capture: done"
