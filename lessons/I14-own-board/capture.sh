#!/bin/bash
# Make the real output lesson I14 shows, in the Docker image:
#
#   bash lessons/I14-own-board/capture.sh
#
# Offline, in the image's own workspace: the app built for the wind_node board
# and for the Nucleo; then three builds that must fail (the board without its
# module, a chip the board does not have, a board name that Zephyr 4.5
# removed) and one that starts with an old name (only its warning matters: the
# image lacks that chip's files). A copy of the Nucleo's devicetree is kept
# for comparison. Logs are the output with the terminal colour codes removed.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I14-own-board
rm -rf "$code/logs" "$code/zephyr" && mkdir -p "$code/logs" "$code/zephyr"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I14-own-board
module=-DEXTRA_ZEPHYR_MODULES=$code/node
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
build() {  # build NAME BOARD [OPTION...]: /tmp/NAME, logs/NAME.log
  local name=$1 board=$2
  shift 2
  west build -b "$board" -d "/tmp/$name" "$code/node/app" -- "$@" < /dev/null 2>&1 \
    | plain > "$code/logs/$name.log"
}
must() { build "$@" || { echo "$1: the build failed"; exit 1; }; }
fails() {
  if build "$@"; then echo "$1: the build should have failed"; exit 1; fi
}

cp zephyr/boards/st/nucleo_f401re/nucleo_f401re.dts "$code/zephyr/" || exit 1
sed -n '\#esp32_devkitc_wroom/esp32/procpu#,+1p' zephyr/doc/releases/migration-guide-4.5.rst \
  > "$code/logs/guide.txt"
[ -s "$code/logs/guide.txt" ] || { echo "guide: the line is gone"; exit 1; }
for board in wind_node nucleo_f401re; do
  must $board $board "$module"
  grep -E '^CONFIG_(BOARD_TARGET|SYS_CLOCK_HW_CYCLES_PER_SEC)=' "/tmp/$board/zephyr/.config" \
    > "$code/logs/$board.config.txt"
done
fails noroot wind_node
fails nochip wind_node/stm32f401xc "$module"
fails removed esp32_devkitc_wroom/esp32/procpu
fails renamed rpi_pico2/rp2350a/m33
for word in "noroot:No board named" "nochip:not found" "removed:No board named" "renamed:Deprecated BOARD"; do
  grep -q "${word#*:}" "$code/logs/${word%%:*}.log" || { echo "${word%%:*}: another error"; exit 1; }
done
echo "2 boards built, 4 names checked"
INSIDE
echo "capture: done"
