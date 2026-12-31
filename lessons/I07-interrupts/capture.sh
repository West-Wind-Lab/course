#!/bin/bash
# Make the real output lesson I07 shows, in the Docker image:
#
#   bash lessons/I07-interrupts/capture.sh
#
# Offline, in the image's own workspace: contexts on native_sim, nesting on
# QEMU's Cortex-M3 (it raises interrupts of the chip's own controller),
# latency on both. Logs are the output with the terminal colour codes removed.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I07-interrupts
rm -rf "$code/logs" && mkdir -p "$code/logs" "$code/zephyr"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I07-interrupts
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
run() {  # run APP BOARD: build it, run it; logs/APP-BOARD.log and .run.txt
  local d=/tmp/$1-$2
  west build -b "$2" -d "$d" "$code/$1" < /dev/null 2>&1 | plain > "$code/logs/$1-$2.log"
  if [ "$2" = native_sim ]; then
    "$d/zephyr/zephyr.exe" --stop_at=2 < /dev/null 2>&1
  else  # QEMU never ends by itself: stopped after five seconds
    timeout 5 west build -d "$d" -t run < /dev/null 2>&1
  fi | plain > "$code/logs/$1-$2.run.txt"
  echo "$1 on $2: $(wc -l < "$code/logs/$1-$2.run.txt") lines"
}
run contexts native_sim
run nesting qemu_cortex_m3
# a line that is taken: 40 is the Nucleo's EXTI line for its button pins
cp -r "$code/nesting" /tmp/taken
sed -i 's/^#define SLOW_LINE 29$/#define SLOW_LINE 40/' /tmp/taken/src/main.c
west build -b nucleo_f401re -d /tmp/taken-build /tmp/taken < /dev/null 2>&1 | plain > "$code/logs/taken-nucleo_f401re.log"
run latency native_sim
run latency qemu_cortex_m3
cd zephyr
cp --parents drivers/gpio/gpio_emul.c doc/kernel/services/interrupts.rst \
   dts/arm/st/f4/stm32f4.dtsi drivers/serial/uart_stm32.c "$code/zephyr/"
INSIDE
echo "capture: done"
