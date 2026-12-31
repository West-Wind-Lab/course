#!/bin/bash
# Make the real output lesson A09 shows, in the Docker image:
#
#   bash lessons/A09-power-aware-drivers/capture.sh
#
# I13's thermometer on native_sim, with a fake chip that can sleep: without
# power management, with it, and with a driver that does not wait after the
# chip wakes up (the module, copied, minus one line). budget.py turns the
# times into a current. The builds for the Nucleo.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A09-power-aware-drivers
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A09-power-aware-drivers
logs=$code/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
build() { # build DIR BOARD MODULE [CONF...]
  local dir=$1 board=$2 app=$3; shift 3
  west build -b "$board" -d "/tmp/$dir" "$app/app" -- "-DEXTRA_CONF_FILE=$(IFS=';'; echo "$*")" \
    < /dev/null 2>&1 | plain > "/tmp/$dir.log"
  local rc=${PIPESTATUS[0]}
  [ "$rc" = 0 ] || { tail -n 20 "/tmp/$dir.log"; echo "$dir: the build failed"; exit 1; }
  ! grep -A2 "got the value 'n'" "/tmp/$dir.log" || { echo "$dir: a setting dropped out"; exit 1; }
}
sizes() { grep -E "^Memory region|^ +[A-Za-z0-9_]+: +[0-9]+ B" "/tmp/$1.log" > "$logs/$1.log"; }
run() { # run NAME: eleven simulated seconds
  timeout 20 "/tmp/$1/zephyr/zephyr.exe" -no-rt -stop_at=11 2>&1 | plain | grep -v "^Stopped at\|^$" > "$logs/$1.log"
  has "$1" "the chip was awake for"
}

build always native_sim "$code/thermo"; run always
build pm native_sim "$code/thermo" pm.conf; run pm

cp -r "$code/thermo" /tmp/hasty-src
sed -i '/k_msleep(MEASURE_MS);/d' /tmp/hasty-src/drivers/sensor/thermo/thermo.c
diff -u "$code/thermo/drivers/sensor/thermo/thermo.c" /tmp/hasty-src/drivers/sensor/thermo/thermo.c \
  | tail -n +3 > "$logs/hasty.diff"
build hasty native_sim /tmp/hasty-src pm.conf; run hasty
python3 "$code/budget.py" "$logs/always.log" "$logs/pm.log" > "$logs/budget.log"

build size-nucleo nucleo_f401re "$code/thermo"; sizes size-nucleo; has size-nucleo FLASH
build size-nucleo-pm nucleo_f401re "$code/thermo" pm.conf; sizes size-nucleo-pm; has size-nucleo-pm FLASH
cat "$logs/budget.log"
INSIDE
echo "capture: done"
