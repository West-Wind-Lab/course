#!/bin/bash
# Make the real output and pictures lesson I21 shows, in the Docker image:
#
#   bash lessons/I21-spi-display/capture.sh
#
# Offline, in the image's own workspace. Builds square/ and screen/ for the
# simulator (native_sim/native/64) and runs them on a virtual screen as big as
# the display, so a picture of it is the display, pixel for pixel. The same
# with LVGL's debug colours, and a square without display_blanking_off(). Then
# screen/ for the Nucleo with the shield, with and without its .conf, and for
# the ESP32: built, not run.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I21-spi-display
mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I21-spi-display
logs=$code/logs
sim=native_sim/native/64
build() {  # build NAME APP BOARD [ARGS]: /tmp/NAME, /tmp/NAME.log
  local name=$1 app=$2 board=$3
  shift 3
  west build -b "$board" -d "/tmp/$name" "$app" -- "$@" < /dev/null > "/tmp/$name.log" 2>&1
}
must() { build "$@" || { tail -n 20 "/tmp/$1.log"; echo "$1: the build failed"; exit 1; }; }

export DISPLAY=:9
Xvfb :9 -screen 0 320x240x24 > /tmp/xvfb.log 2>&1 &
sleep 2
pictures() {  # pictures NAME SECOND...: run it, a picture at each second
  local name=$1 now=0
  shift
  "/tmp/$name/zephyr/zephyr.exe" > "$logs/$name.log" 2>&1 &
  local pid=$!
  for at in "$@"; do
    sleep $((at - now))
    now=$at
    import -window root "PNG24:$logs/$name-$at.png" || { cat /tmp/xvfb.log; exit 1; }
  done
  kill "$pid"
  wait "$pid" 2> /dev/null
  true
}
soft=-DCONFIG_SDL_DISPLAY_USE_HARDWARE_ACCELERATOR=n   # no graphics card here

must square "$code/square" "$sim" "$soft"
pictures square 2
cp -r "$code/square" /tmp/off-app
sed -i '/display_blanking_off/d' /tmp/off-app/src/main.c
must off /tmp/off-app "$sim" "$soft"
pictures off 2
if cmp -s "$logs/square-2.png" "$logs/off-2.png"; then
  echo "the square shows without display_blanking_off()"; exit 1
fi

must screen "$code/screen" "$sim" "$soft"
pictures screen 2 7 22
must debug "$code/screen" "$sim" "$soft" -DCONFIG_LV_USE_REFR_DEBUG=y
pictures debug 7

shield=-DSHIELD=adafruit_2_8_tft_touch_v2
cp zephyr/boards/shields/adafruit_2_8_tft_touch_v2/dts/adafruit_2_8_tft_touch_v2.dtsi \
   "$logs/shield.dtsi"
cp -r "$code/screen" /tmp/big-app
sed -i '/VDB_SIZE/d' /tmp/big-app/boards/nucleo_f401re.conf
if build big /tmp/big-app nucleo_f401re "$shield"; then echo "big: it fits"; exit 1; fi
grep -o "region .RAM' overflowed by [0-9]* bytes" /tmp/big.log | sed -n 1p > "$logs/big.log"
[ -s "$logs/big.log" ] || { tail -n 20 /tmp/big.log; exit 1; }
grep "CONFIG_LV_Z_VDB_SIZE\|CONFIG_LV_Z_BITS_PER_PIXEL" /tmp/big/zephyr/.config \
  > "$logs/big-config.log" || exit 1
must nucleo "$code/screen" nucleo_f401re "$shield"
grep -A2 "^Memory region" /tmp/nucleo.log > "$logs/nucleo.log" || exit 1
must esp "$code/screen" esp32_devkitc/esp32/procpu
grep -A4 "^Memory region" /tmp/esp.log > "$logs/esp.log" || exit 1
cat "$logs/big.log" "$logs/big-config.log" "$logs/nucleo.log" "$logs/esp.log"
INSIDE
echo "capture: done"
