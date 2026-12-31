#!/usr/bin/env bash
# Captures every terminal session and build file that lesson B04 shows, so the
# text on screen is real output (README.md). Runs in the Docker image (Zephyr
# 4.5.0, SDK 1.0.1) with a scratch folder mounted as /home/user, so the paths
# read like a viewer's (~/my_app). From the repo root:
#
#   mkdir -p build/b04/home && docker run --rm -i --init \
#     --user $(id -u):$(id -g) -v "$PWD":/work -v "$PWD/build/b04/home":/home/user \
#     -w /home/user -e HOME=/home/user \
#     westwind bash /work/lessons/B04-app-anatomy/capture.sh
#
# Output: captured/*.txt (terminal sessions) and build_nucleo/ (files copied
# from the nucleo_f401re build). The hand edits of the failure scene are made
# with sed here; on screen they are an editor.
set -uo pipefail
CODE=/work/lessons/B04-app-anatomy
OUT=$CODE/captured
mkdir -p "$OUT"
cd "$HOME" || exit 1
exec 3>&1

# One session = one file; every command is echoed after a prompt.
session() { exec >"$OUT/$1.txt" 2>&1; }
run() { echo "~/my_app\$ $*"; eval "$@"; }

fresh_app() { rm -rf "$HOME/my_app" && cp -r "$CODE/my_app" "$HOME/my_app" && cd "$HOME/my_app"; }

# ---- 01: the application folder --------------------------------------------
fresh_app
session 01_layout
run "find . -type f | sort"

# ---- 02: first build, native_sim, and running it -----------------------------
session 02_build_native_sim
run "west build -b native_sim"
# The program runs until Ctrl-C: SIGINT after 2.5 s stands in for it.
{
  echo "~/my_app\$ west build -t run"
  timeout -s INT 2.5 west build -t run
  echo "^C"
} >"$OUT/03_run_native_sim.txt" 2>&1

# ---- 04: switching board, without and with a pristine build -------------------
session 04_switch_board
run "west build -b nucleo_f401re"
run "west build -p -b nucleo_f401re"

# ---- 05: the build folder ---------------------------------------------------
session 05_build_folder
run "ls build"
run "ls -A build/zephyr"
run "ls -l build/zephyr/zephyr.elf build/zephyr/zephyr.bin build/zephyr/zephyr.hex build/zephyr/zephyr.map"
run "ls build/zephyr/include/generated/zephyr | head -20"
run "find build -type f | wc -l"
run "du -sh build"
run "grep -n 'CONFIG_GPIO=\|CONFIG_FPU=\|CONFIG_BT is\|CONFIG_BOARD_TARGET' build/zephyr/.config"
run "grep -n 'CONFIG_GPIO \|CONFIG_FPU \|CONFIG_BOARD_TARGET' build/zephyr/include/generated/zephyr/autoconf.h"
run "grep -n 'led0 =\|gpios = < &gpioa 0x5' build/zephyr/zephyr.dts"
run "grep -n 'define DT_N_ALIAS_led0 \|led_2_P_gpios_IDX_0_VAL_pin ' build/zephyr/include/generated/zephyr/devicetree_generated.h"
run "grep -n '^BOARD:\|^CMAKE_BUILD_TYPE\|^CONF_FILE:\|^DTC_OVERLAY_FILE:' build/CMakeCache.txt"
run "wc -l build/build.ninja"
run "grep -n ' main$' build/zephyr/zephyr.map"

# Copies of the files the build-folder scenes read (build_nucleo/).
B=$CODE/build_nucleo
mkdir -p "$B"
cp build/zephyr/.config "$B/.config"
cp build/zephyr/zephyr.dts "$B/zephyr.dts"
cp build/zephyr/include/generated/zephyr/autoconf.h "$B/autoconf.h"
H=build/zephyr/include/generated/zephyr/devicetree_generated.h
# Lines 1-5 of the header, then the two lines the video shows (their line
# numbers are in captured/05_build_folder.txt).
{
  sed -n '1,5p' "$H"
  echo " * ... (excerpt of $(wc -l <"$H") lines)"
  echo " */"
  grep 'define DT_N_ALIAS_led0 ' "$H"
  grep 'led_2_P_gpios_IDX_0_VAL_pin ' "$H"
} >"$B/devicetree_generated.h.excerpt"
grep -n '^BOARD:\|^CONF_FILE:\|^DTC_OVERLAY_FILE:\|^CMAKE_GENERATOR:' build/CMakeCache.txt \
  >"$B/CMakeCache.txt.excerpt"
cp build/zephyr/runners.yaml "$B/runners.yaml"
grep -n ' main$' build/zephyr/zephyr.map >"$B/zephyr.map.excerpt"

# ---- 06: the classic failure: a hand edit of .config, lost --------------------
fresh_app
session 06_failure
run "west build -p -b native_sim > /dev/null"
run "grep -n BOOT_BANNER= build/zephyr/.config"
echo "# (edit in an editor: CONFIG_BOOT_BANNER=y -> CONFIG_BOOT_BANNER=n)"
run "sed -i 's/^CONFIG_BOOT_BANNER=y/CONFIG_BOOT_BANNER=n/' build/zephyr/.config"
run "west build | grep -i configuration"
run "build/zephyr/zephyr.exe --stop_at=1"
echo "# (a week later: one new line in prj.conf)"
run "echo CONFIG_LOG=y >> prj.conf"
run "west build | grep -i configuration"
run "grep -n BOOT_BANNER= build/zephyr/.config"
run "build/zephyr/zephyr.exe --stop_at=1"

# ---- 07: the fix: the setting goes into prj.conf ------------------------------
session 07_fix
run "echo CONFIG_BOOT_BANNER=n >> prj.conf"
run "cat prj.conf"
run "west build | grep -i configuration"
run "build/zephyr/zephyr.exe --stop_at=1"
run "west build -p -b native_sim | grep -i configuration"
run "build/zephyr/zephyr.exe --stop_at=1"

# ---- 08: which board files does the build pick up? ----------------------------
# CMake only (no compile): the Kconfig lines say which fragments were merged.
fresh_app
session 08_naming
esp=esp32_devkitc/esp32/procpu
for name in esp32_devkitc esp32_devkitc_procpu esp32_devkitc_esp32_procpu; do
  rm -f boards/esp32_devkitc*.conf
  echo "# CONFIG_BOOT_BANNER=n" >"boards/$name.conf"
  run "ls boards"
  run "west build -p -b $esp --cmake-only | grep -i 'merged configuration'"
done
rm -f boards/esp32_devkitc*.conf
echo "# native_sim, both spellings at once:"
echo "CONFIG_ASSERT=y" >boards/native_sim.conf
cp boards/native_sim.conf boards/native_sim_native.conf
run "ls boards"
run "west build -p -b native_sim --cmake-only 2>&1 | grep -A3 'CMake Error'"
rm -f boards/native_sim_native.conf
run "west build -p -b native_sim --cmake-only | grep -i 'merged configuration'"
rm -f boards/native_sim.conf
echo "# native_sim_native.conf alone:"
echo "CONFIG_ASSERT=y" >boards/native_sim_native.conf
run "west build -p -b native_sim --cmake-only | grep -i 'merged configuration'"
rm -f boards/native_sim_native.conf
echo "# the Nucleo, full name instead of the short one:"
mv boards/nucleo_f401re.conf boards/nucleo_f401re_stm32f401xe.conf
run "ls boards"
run "west build -p -b nucleo_f401re --cmake-only | grep -i 'merged configuration'"
mv boards/nucleo_f401re_stm32f401xe.conf boards/nucleo_f401re.conf
echo "# app.overlay together with a board overlay:"
printf '/ {\n\tchosen { };\n};\n' >app.overlay
run "ls . boards"
run "west build -p -b native_sim --cmake-only | grep -i 'overlay'"
cp app.overlay boards/native_sim.overlay
run "ls . boards"
run "west build -p -b native_sim --cmake-only | grep -i 'overlay'"

# ---- 09: what the boards do without our lines, and without prj.conf ----------
fresh_app
session 09_defaults
run ": > prj.conf"
run "rm boards/nucleo_f401re.conf"
run "west build -p -b nucleo_f401re --cmake-only > /dev/null"
run "grep -n 'CONFIG_GPIO is\|CONFIG_FPU is' build/zephyr/.config"
run "west build -p -b native_sim --cmake-only > /dev/null"
run "grep -n 'CONFIG_GPIO is' build/zephyr/.config"
run "rm prj.conf"
run "west build -p -b native_sim --cmake-only 2>&1 | grep -A2 'CMake Error'"

# ---- 10: a hand edit of zephyr.dts: the build does not even notice -----------
fresh_app
session 10_dts_edit
run "west build -b nucleo_f401re > /dev/null"
run "grep -n 'gpios = < &gpioa 0x5' build/zephyr/zephyr.dts"
echo "# (edit in an editor: pin 0x5 -> 0x6)"
run "sed -i 's/gpios = < &gpioa 0x5 0x0 >/gpios = < \\&gpioa 0x6 0x0 >/' build/zephyr/zephyr.dts"
run "grep -n 'gpios = < &gpioa 0x6' build/zephyr/zephyr.dts"
run "west build"
run "grep -n 'led_2_P_gpios_IDX_0_VAL_pin ' build/zephyr/include/generated/zephyr/devicetree_generated.h"

exec >&3 2>&1
echo "capture: done ($OUT)"
