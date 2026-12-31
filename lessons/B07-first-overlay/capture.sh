#!/bin/bash
# Make the real build output lesson B07 shows, in the Docker image:
#
#   bash lessons/B07-first-overlay/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted as
# /opt/zephyrproject/led_button and its build folder as
# /opt/zephyrproject/build, so the paths in the logs read like a user's
# workspace application (as in lesson B05). The logs are the builds' output
# with the terminal colour codes removed, nothing else changed. Three builds
# fail on purpose: the ESP32 without its overlay, the ESP32 with a typo in its
# overlay (sw0 = &ext_buton), and the Nucleo without CONFIG_GPIO.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B07-first-overlay
work=build/b07-capture
image=westwind
rm -rf "$work" && mkdir -p "$work" "$code/logs" "$code/generated"
# The app without its boards/ folder, for the build before the overlay.
mkdir -p "$work/no_overlay" && cp -a "$code/led_button/." "$work/no_overlay/"
rm -rf "$work/no_overlay/boards"
# The app with one letter missing in the overlay's sw0 line.
mkdir -p "$work/typo" && cp -a "$code/led_button/." "$work/typo/"
sed -i 's/sw0 = &ext_button;/sw0 = \&ext_buton;/' "$work/typo/boards/esp32_devkitc_esp32_procpu.overlay"
grep -q "ext_buton;" "$work/typo/boards/esp32_devkitc_esp32_procpu.overlay"

build() {  # build NAME APPDIR BOARD [ARGS...]: log to code/logs/NAME.log
  local name=$1 app=$2 board=$3; shift 3
  mkdir -p "$work/$name"
  local extra=""
  [ $# -gt 0 ] && extra="-- $*"
  set +e
  docker run --rm --init \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    --env HOME=/tmp \
    --volume "$PWD/$app":/opt/zephyrproject/led_button \
    --volume "$PWD/$code/experiments":/opt/zephyrproject/experiments \
    --volume "$PWD/$work/$name":/opt/zephyrproject/build \
    "$image" bash -c "cd /opt/zephyrproject && \
      west build -b $board led_button $extra" 2>&1 \
    | sed 's/\x1b\[[0-9;]*[mK]//g' > "$code/logs/$name.log"
  local rc=${PIPESTATUS[0]}
  set -e
  echo "$name: exit $rc"
}

run_native() {  # run_native NAME: 3 simulated seconds of the native_sim build
  docker run --rm --init --user "$(id -u):$(id -g)" --volume "$PWD":/work \
    --workdir /work "$image" "$work/$1/zephyr/zephyr.exe" --stop_at=3 \
    > "$code/logs/$1.run.txt" 2>&1 || true
  echo "$1: ran, $(wc -l < "$code/logs/$1.run.txt") lines"
}

build led_button_nucleo_f401re "$code/led_button" nucleo_f401re
build led_button_esp32_no_overlay "$work/no_overlay" esp32_devkitc/esp32/procpu
build led_button_esp32 "$code/led_button" esp32_devkitc/esp32/procpu
build typo_esp32 "$work/typo" esp32_devkitc/esp32/procpu
build led_button_native_sim "$code/led_button" native_sim
run_native led_button_native_sim
build no_gpio_nucleo_f401re "$code/led_button" nucleo_f401re \
  -DCONF_FILE=../experiments/prj_without_gpio.conf
build led1_nucleo_f401re "$code/led_button" nucleo_f401re \
  -DEXTRA_DTC_OVERLAY_FILE=../experiments/nucleo_led1.overlay

# Generated files the video reads: zephyr.dts complete, the GPIO lines of
# .config. devicetree_generated.h (some 20,000 lines) stays in build/;
# README.md says which lines generated/*.excerpt.h copies.
for name in led_button_esp32 led_button_nucleo_f401re no_gpio_nucleo_f401re \
            led1_nucleo_f401re; do
  mkdir -p "$code/generated/$name"
  cp "$work/$name/zephyr/zephyr.dts" "$code/generated/$name/" 2>/dev/null || true
  grep -n "^CONFIG_GPIO\|CONFIG_GPIO is not set" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-gpio.txt" 2>/dev/null || true
done
echo "capture: done"
