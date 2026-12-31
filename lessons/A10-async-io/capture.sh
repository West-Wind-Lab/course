#!/bin/bash
# Make the real output lesson A10 shows, in the Docker image:
#
#   bash lessons/A10-async-io/capture.sh
#
# The wind on an emulated UART, twice: pieces taken as lines, and whole lines.
# The air pressure as a stream, with an emulated sensor. The builds for the
# Nucleo.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A10-async-io
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A10-async-io
logs=$code/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
build() { # build DIR BOARD APP [CONF...]
  local dir=$1 board=$2 app=$3; shift 3
  west build -b "$board" -d "/tmp/$dir" "$code/$app" -- "-DEXTRA_CONF_FILE=$(IFS=';'; echo "$*")" \
    < /dev/null 2>&1 | plain > "/tmp/$dir.log"
  local rc=${PIPESTATUS[0]}
  [ "$rc" = 0 ] || { tail -n 20 "/tmp/$dir.log"; echo "$dir: the build failed"; exit 1; }
  ! grep -A2 "got the value 'n'" "/tmp/$dir.log" || { echo "$dir: a setting dropped out"; exit 1; }
}
sizes() { grep -E "^Memory region|^ +[A-Za-z0-9_]+: +[0-9]+ B" "/tmp/$1.log" > "$logs/$1.log"; }

run() { # run NAME: seven simulated seconds
  timeout 20 "/tmp/$1/zephyr/zephyr.exe" -no-rt -stop_at=7 2>&1 | plain | sed "s|^Stopped at .*||" \
    | sed '/^$/d' > "$logs/$1.log"
}

build whole native_sim serial; run whole
for line in 10.4 12.6 13.1; do has whole "\[wind $line\]"; done
build pieces native_sim serial pieces.conf; run pieces
has pieces "\[wind 1\]"; has pieces "\[2.6\]"
build air native_sim pressure; run air
has air "1013 hPa"; has air " 997 hPa"

build size-nucleo-serial nucleo_f401re serial; sizes size-nucleo-serial; has size-nucleo-serial FLASH
build size-nucleo-pressure nucleo_f401re pressure; sizes size-nucleo-pressure; has size-nucleo-pressure FLASH
cat "$logs/whole.log" "$logs/pieces.log" "$logs/air.log"
INSIDE
echo "capture: done"
