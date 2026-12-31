#!/bin/bash
# Make the real build and run output lesson I01 shows, in the Docker image:
#
#   bash lessons/I01-beyond-the-samples/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted as
# /opt/zephyrproject/node and its build folder as /opt/zephyrproject/build, so
# the paths in the logs read like a user's workspace application (as in lesson
# B05 to 18). Logs are the output with the terminal colour codes removed,
# nothing else changed. The node in miniature on native_sim, run twice on the
# same flash file (the boot counter), and built for the ESP32; its payload
# test, with the finished payload() and with the first, naive one; and a
# sysbuild build with MCUboot, which this workspace cannot make (README.md,
# "MCUboot"). The Zephyr sources the video quotes are copied from the image
# into zephyr/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I01-beyond-the-samples
work=build/i01-capture
image=westwind
rm -rf "${work:?}" && mkdir -p "$work" "$code/logs" "$code/generated" "$code/zephyr"

container() {  # container NAME COMMAND: run COMMAND with NAME's build folder
  local name=$1; shift
  docker run --rm --init -i \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    --env HOME=/tmp \
    --volume "$PWD/$code/node:/opt/zephyrproject/node" \
    --volume "$PWD/$code/experiments":/opt/zephyrproject/experiments \
    --volume "$PWD/$work/$name":/opt/zephyrproject/build \
    "$image" bash -c "cd /opt/zephyrproject && $*" 2>&1 \
    | sed 's/\x1b\[[0-9;]*[mK]//g'
  return "${PIPESTATUS[0]}"
}

build() {  # build NAME BOARD SOURCE [ARGS...]: log to code/logs/NAME.log
  local name=$1 board=$2 source=$3; shift 3
  mkdir -p "$work/$name"
  local extra="" rc=0
  [ $# -gt 0 ] && extra="-- $*"
  container "$name" "west build -b $board $source $extra" < /dev/null \
    > "$code/logs/$name.log" || rc=$?
  echo "$name: exit $rc"
}

run() {  # run NAME OUT ARGS...: the native_sim build NAME, to OUT.run.txt
  local name=$1 out=$2 rc=0; shift 2
  container "$name" "build/zephyr/zephyr.exe $*" < /dev/null \
    > "$code/logs/$out.run.txt" || rc=$?
  echo "$out: ran, exit $rc, $(wc -l < "$code/logs/$out.run.txt") lines"
}

# The node on native_sim: its flash options, then two runs on one flash
# file (a fresh one first): the boot counter goes from 1 to 2.
build sim native_sim node
container sim "build/zephyr/zephyr.exe --help" < /dev/null > "$code/logs/sim.help.txt" || true
rm -f "$work/sim/flash.bin"
run sim sim1 --stop_at=4.5 --flash=build/flash.bin
run sim sim2 --stop_at=2.5 --flash=build/flash.bin
# The same source for the ESP32 (its partition table has a storage partition).
build esp32 esp32_devkitc/esp32/procpu node

# The payload test on native_sim, then with the first, naive payload().
build test native_sim node/tests/payload
run test test
build naive native_sim node/tests/payload \
  -DPAYLOAD_C=/opt/zephyrproject/experiments/naive_payload.c
run naive naive

# MCUboot with sysbuild: this workspace leaves out the crypto modules
# MCUboot needs (the image's west project filter), so it stops at Kconfig.
build mcuboot_f401 nucleo_f401re "--sysbuild zephyr/samples/hello_world" \
  -DSB_CONFIG_BOOTLOADER_MCUBOOT=y

# The Zephyr sources the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents \
           include/zephyr/zbus/zbus.h doc/services/zbus/index.rst \
           doc/build/sysbuild/index.rst \
           boards/espressif/common/system-requirements.rst \
           include/zephyr/settings/settings.h \
           boards/st/nucleo_f401re/nucleo_f401re.dts /out/zephyr/" || rc=$?
echo "sources: exit $rc"

# Generated files the video reads: lines of each .config (with their line
# numbers, as grep -n prints them), and the final devicetree.
for name in sim esp32; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_ZBUS=\|^CONFIG_SETTINGS=\|^CONFIG_SETTINGS_NVS=\|^CONFIG_NVS=\|^CONFIG_NODE\|^CONFIG_FLASH=\|^CONFIG_BOARD_TARGET" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-node.txt" 2>/dev/null || true
  cp "$work/$name/zephyr/zephyr.dts" "$code/generated/$name/zephyr.dts" 2>/dev/null || true
done
echo "capture: done"
