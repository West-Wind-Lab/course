#!/bin/bash
# Make the real build and run output lesson B16 shows, in the Docker image:
#
#   bash lessons/B16-build-errors/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted as
# /opt/zephyrproject/field and its build folder as /opt/zephyrproject/build,
# so the paths in the logs read like a user's workspace application (as in
# lesson B05 to 15). Logs are the output with the terminal colour codes
# removed, nothing else changed. Most builds here fail on purpose, one mistake
# each: a board name, a Kconfig typo, an option whose dependency is missing, a
# devicetree overlay with a syntax error and one with a label that does not
# exist, a missing #include, an alias the board does not have, an option read
# inside IS_ENABLED() that does not exist, a prj.conf without GPIO and one
# without HWINFO, and a buffer larger than the Nucleo's RAM; then DT Doctor on
# the two dts_ord errors, and a build folder made for one board asked for
# another. Variants of the app are copies with one line changed (sed, checked
# with grep). The Zephyr sources the video quotes are copied from the image
# into zephyr/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B16-build-errors
work=build/b16-capture
image=westwind
rm -rf "${work:?}" && mkdir -p "$work" "$code/logs" "$code/generated" "$code/zephyr"

variant() {  # variant NAME FILE SED_SCRIPT CHECK: a copy of the app, one change
  local name=$1 file=$2 script=$3 check=$4
  mkdir -p "$work/apps/$name" && cp -a "$code/field/." "$work/apps/$name/"
  sed -i "$script" "$work/apps/$name/$file"
  grep -q -- "$check" "$work/apps/$name/$file"
}
# main.c without the hwinfo header
variant no_include src/main.c '\|#include <zephyr/drivers/hwinfo.h>|d' '#include <zephyr/drivers/gpio.h>'
if grep -q "hwinfo.h" "$work/apps/no_include/src/main.c"; then echo "no_include: still there"; exit 1; fi
# main.c asking for an alias the Nucleo does not have
variant alias src/main.c 's/DT_ALIAS(led0)/DT_ALIAS(led1)/' 'DT_ALIAS(led1)'
# Kconfig with the dependency main.c cannot live with
variant depends Kconfig '/^config FIELD_BLINK_MS$/a\	depends on FIELD_BLINK' 'depends on FIELD_BLINK'
# The changed files, kept for the video (variants/<build>/)
mkdir -p "$code/variants/no_include" "$code/variants/alias" "$code/variants/depends"
cp "$work/apps/no_include/src/main.c" "$code/variants/no_include/main.c"
cp "$work/apps/alias/src/main.c" "$code/variants/alias/main.c"
cp "$work/apps/depends/Kconfig" "$code/variants/depends/Kconfig"

container() {  # container NAME APPDIR COMMAND: run COMMAND with NAME's build
  local name=$1 app=$2; shift 2
  docker run --rm --init -i \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    --env HOME=/tmp \
    --volume "$PWD/$app:/opt/zephyrproject/field" \
    --volume "$PWD/$code/experiments":/opt/zephyrproject/experiments \
    --volume "$PWD/$work/$name":/opt/zephyrproject/build \
    "$image" bash -c "cd /opt/zephyrproject && $*" 2>&1 \
    | sed 's/\x1b\[[0-9;]*[mK]//g'
  return "${PIPESTATUS[0]}"
}

build() {  # build NAME APPDIR BOARD [ARGS...]: log to code/logs/NAME.log
  local name=$1 app=$2 board=$3; shift 3
  mkdir -p "$work/$name"
  local extra="" rc=0
  [ $# -gt 0 ] && extra="-- $*"
  container "$name" "$app" "west build -b $board field $extra" < /dev/null \
    > "$code/logs/$name.log" || rc=$?
  echo "$name: exit $rc"
}

app=$code/field
# The app as it should be, on the three targets; native_sim with a fixed ID
# (without --device_id it would show the host's gethostid()).
build sim "$app" native_sim
rc=0
container sim "$app" "build/zephyr/zephyr.exe --stop_at=2 --device_id=45078" < /dev/null \
  > "$code/logs/sim.run.txt" || rc=$?
echo "sim: ran, exit $rc, $(wc -l < "$code/logs/sim.run.txt") lines"
build nucleo_f401re "$app" nucleo_f401re
build esp32 "$app" esp32_devkitc/esp32/procpu

# Before compiling: CMake, Kconfig and the devicetree.
build board_typo "$app" nucleo_f401
build kconfig_typo "$app" nucleo_f401re -DEXTRA_CONF_FILE=../experiments/typo.conf
build emul "$app" nucleo_f401re -DEXTRA_CONF_FILE=../experiments/emul.conf
build semicolon "$app" nucleo_f401re -DEXTRA_DTC_OVERLAY_FILE=../experiments/semicolon.overlay
build label "$app" nucleo_f401re -DEXTRA_DTC_OVERLAY_FILE=../experiments/label.overlay

# Compiling.
build no_include "$work/apps/no_include" nucleo_f401re
build alias "$work/apps/alias" nucleo_f401re
build depends "$work/apps/depends" nucleo_f401re -DEXTRA_CONF_FILE=../experiments/no_blink.conf
build no_blink "$app" nucleo_f401re -DEXTRA_CONF_FILE=../experiments/no_blink.conf

# Linking.
build no_gpio "$app" nucleo_f401re -DCONF_FILE=../experiments/prj_without_gpio.conf
build no_hwinfo "$app" nucleo_f401re -DCONF_FILE=../experiments/prj_without_hwinfo.conf
build big_f401 "$app" nucleo_f401re -DEXTRA_CONF_FILE=../experiments/big_buffer.conf
build big_esp32 "$app" esp32_devkitc/esp32/procpu -DEXTRA_CONF_FILE=../experiments/big_buffer.conf
build big_sim "$app" native_sim -DEXTRA_CONF_FILE=../experiments/big_buffer.conf

# DT Doctor (zephyr/doc/develop/sca/dtdoctor.rst) on the two dts_ord errors.
build no_gpio_doctor "$app" nucleo_f401re -DCONF_FILE=../experiments/prj_without_gpio.conf \
  -DZEPHYR_SCA_VARIANT=dtdoctor
build alias_doctor "$work/apps/alias" nucleo_f401re -DZEPHYR_SCA_VARIANT=dtdoctor

# A stale build folder: the Nucleo's build, then the ESP32 asked into the
# same folder, then the same with --pristine.
mkdir -p "$work/stale"
rc=0
container stale "$app" "west build -b nucleo_f401re field" < /dev/null \
  > "$code/logs/stale_first.log" || rc=$?
echo "stale_first: exit $rc"
rc=0
container stale "$app" "west build -b esp32_devkitc/esp32/procpu field" < /dev/null \
  > "$code/logs/stale.log" || rc=$?
echo "stale: exit $rc"
rc=0
container stale "$app" "west build -p -b esp32_devkitc/esp32/procpu field" < /dev/null \
  > "$code/logs/pristine.log" || rc=$?
echo "pristine: exit $rc"

# The Zephyr sources the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents cmake/modules/boards.cmake \
           scripts/kconfig/kconfig.py drivers/gpio/Kconfig.emul drivers/hwinfo/Kconfig \
           drivers/hwinfo/Kconfig.stm32 drivers/hwinfo/Kconfig.esp32 \
           drivers/hwinfo/Kconfig.native drivers/hwinfo/hwinfo_stm32.c \
           drivers/hwinfo/hwinfo_weak_impl.c drivers/hwinfo/hwinfo_native.c \
           include/zephyr/drivers/hwinfo.h include/zephyr/device.h \
           include/zephyr/devicetree.h include/zephyr/drivers/gpio.h \
           boards/st/nucleo_f401re/nucleo_f401re.dts dts/arm/st/f4/stm32f401Xe.dtsi \
           dts/arm/st/f4/stm32f401.dtsi cmake/modules/extensions.cmake \
           drivers/wifi/CMakeLists.txt doc/develop/sca/dtdoctor.rst \
           scripts/dts/dtdoctor_analyzer.py scripts/west_commands/build.py /out/zephyr/" || rc=$?
echo "sources: exit $rc"

# Generated files the video reads: lines of each .config (with their line
# numbers, as grep -n prints them), and the final devicetree.
for name in sim nucleo_f401re esp32 no_gpio no_hwinfo no_blink big_f401 big_esp32 big_sim; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_GPIO=\|CONFIG_GPIO is not set\|^CONFIG_HWINFO\|CONFIG_HWINFO is not set\|^CONFIG_FIELD\|CONFIG_FIELD_BLINK is not set\|^CONFIG_GPIO_EMUL\|^CONFIG_SRAM_SIZE" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-field.txt" 2>/dev/null || true
done
for name in sim nucleo_f401re esp32; do
  cp "$work/$name/zephyr/zephyr.dts" "$code/generated/$name/zephyr.dts" 2>/dev/null || true
done
# The node numbers behind __device_dts_ord_N: the ordinal list at the top of
# the GPIO-less build's devicetree_generated.h (lines as numbered there).
gen=$work/no_gpio/zephyr/include/generated/zephyr/devicetree_generated.h
awk '/Node dependency ordering/,/^ \*\/$/ {printf "%d:%s\n", NR, $0}' "$gen" \
  > "$code/generated/no_gpio/ordinals.txt"
echo "capture: done"
