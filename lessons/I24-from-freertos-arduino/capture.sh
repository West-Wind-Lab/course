#!/bin/bash
# Make the real output lesson I24 shows, in the Docker image:
#
#   bash lessons/I24-from-freertos-arduino/capture.sh
#
# The two tasks on an emulated Arm board (mps2/an385, with a memory protection
# unit): with Zephyr's priorities, with the numbers copied from FreeRTOS, and
# with FreeRTOS' stack size. The blink program is built for the Nucleo F401RE,
# not run; blink.log has its LED from the final devicetree. Logs are the
# output without the terminal colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I24-from-freertos-arduino
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I24-from-freertos-arduino
logs=$code/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
must() {  # must NAME BOARD APP [OPTION...]: /tmp/NAME, /tmp/NAME.log
  local name=$1 board=$2 app=$3
  shift 3
  west build -b "$board" -d "/tmp/$name" "$code/$app" -- "$@" < /dev/null 2>&1 \
    | plain > "/tmp/$name.log" || { tail -n 20 "/tmp/$name.log"; echo "$name: the build failed"; exit 1; }
}
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
run() {  # the first 12 lines the emulated board prints
  timeout 20 west build -d "/tmp/$1" -t run < /dev/null 2>&1 | plain > "/tmp/$1.run"
  grep -A12 "Booting Zephyr" "/tmp/$1.run" | sed -n '1,13p' > "$logs/$1.log"
}

must right mps2/an385 tasks
must copied mps2/an385 tasks -DCONFIG_APP_LOGGER_PRIORITY=1
must small mps2/an385 tasks -DCONFIG_APP_STACK=128
run right; run copied; run small
has right "motor: at 1010 ms"; has copied "motor: at 1310 ms"; has small "MPU FAULT"
if grep -q "motor: at" "$logs/small.log"; then echo "small: the motor ran"; exit 1; fi

must nucleo nucleo_f401re blink
{
  grep -A2 "my_led: my_led" /tmp/nucleo/zephyr/zephyr.dts | grep "gpios"
  grep "< 0x13 0x0 &" /tmp/nucleo/zephyr/zephyr.dts
  grep -A2 "^Memory region" /tmp/nucleo.log
} | sed 's/^[[:space:]]*//; s, */\*.*$,,' > "$logs/blink.log"
has blink "&gpioa 0x5"; has blink "FLASH"
ls -d modules/hal/stm32/stm32cube/stm32f4xx > "$logs/hal.log" || exit 1
echo "the two tasks ran three times; the blink program built for the Nucleo"
INSIDE
echo "capture: done"
