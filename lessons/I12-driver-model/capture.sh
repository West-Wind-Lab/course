#!/bin/bash
# Make the real output lesson I12 shows, in the Docker image:
#
#   bash lessons/I12-driver-model/capture.sh
#
# Offline, in the image's own workspace: copies of the three Zephyr files the
# lesson reads, then the driver app on native_sim as it is, with a second
# group of LEDs (two.overlay), and with the LED driver before the GPIO driver
# (early.conf: that build must fail its order check, and leaves a program that
# still runs). Then the app is built for the Nucleo. Logs are the output with
# the terminal colour codes removed.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I12-driver-model
rm -rf "$code/logs" "$code/zephyr" && mkdir -p "$code/logs" "$code/zephyr"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I12-driver-model
sim=native_sim/native/64
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
build() {  # build NAME BOARD [OPTION...]: /tmp/NAME, logs/NAME.log
  local name=$1 board=$2
  shift 2
  west build -b "$board" -d "/tmp/$name" "$code/driver" -- "$@" < /dev/null 2>&1 \
    | plain > "$code/logs/$name.log"
}
must() { build "$@" || { echo "$1: the build failed"; exit 1; }; }
run() {  # run NAME: native_sim never ends by itself, stopped after two seconds
  timeout 2 "/tmp/$1/zephyr/zephyr.exe" < /dev/null 2>&1 | plain > "$code/logs/$1.run.txt"
  echo "$1: $(wc -l < "$code/logs/$1.run.txt") lines"
}
order() {
  west build -d "/tmp/$1" -t initlevels < /dev/null 2>&1 | plain > "$code/logs/$1.order.txt"
  grep -E '^CONFIG_(GPIO|LED)_INIT_PRIORITY=' "/tmp/$1/zephyr/.config" > "$code/logs/$1.prio.txt"
}

cp zephyr/drivers/led/led_gpio.c zephyr/include/zephyr/drivers/led.h \
  zephyr/include/zephyr/device.h "$code/zephyr/" || exit 1

must plain $sim
run plain
order plain
must two $sim -DEXTRA_DTC_OVERLAY_FILE=two.overlay
nm /tmp/two/zephyr/zephyr.elf | grep -E ' led_gpio_' > "$code/logs/two.nm.txt"
order two

if build early $sim -DEXTRA_CONF_FILE=early.conf; then
  echo "early: the build should have failed"; exit 1
fi
run early

must nucleo nucleo_f401re
order nucleo
"$ZEPHYR_SDK_INSTALL_DIR"/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi-nm -S /tmp/nucleo/zephyr/zephyr.elf \
  | grep -E ' (led_gpio_|__device_dts_ord_)' > "$code/logs/nucleo.nm.txt"
echo "nucleo: built"
INSIDE
echo "capture: done"
