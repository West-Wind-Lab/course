#!/bin/bash
# Make the real output lesson A06 shows, in the Docker image:
#
#   bash lessons/A06-tracing-the-scheduler/capture.sh
#
# The program on native_sim, without a trace, with one (trace.conf), and with
# the reader first (first.conf); Zephyr's own converter to the timeline
# format; the size on the Nucleo without tracing and with two ways out (ITM,
# SystemView); the ESP32's build with the trace in RAM.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A06-tracing-the-scheduler
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none --user "$(id -u):$(id -g)" \
  --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A06-tracing-the-scheduler
logs=$code/logs
plain() { sed -u 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
build() { # build DIR BOARD [CONF...]
  local dir=$1 board=$2; shift 2
  west build -b "$board" -d "/tmp/$dir" "$code/late" -- "-DEXTRA_CONF_FILE=$(IFS=';'; echo "$*")" \
    < /dev/null 2>&1 | plain > "/tmp/$dir.log"
  local rc=${PIPESTATUS[0]}
  [ "$rc" = 0 ] || { tail -n 20 "/tmp/$dir.log"; echo "$dir: the build failed"; exit 1; }
  ! grep -A2 "got the value 'n'" "/tmp/$dir.log" || { echo "$dir: a setting dropped out"; exit 1; }
}
run() { # run DIR [ARG...]
  local dir=$1; shift
  "/tmp/$dir/zephyr/zephyr.exe" -no-rt -stop_at=0.4 "$@" 2>&1 | plain > "$logs/$dir.log"
}
convert() { # the timeline; the metadata (what each note means) is Zephyr's own file
  python3 zephyr/scripts/tracing/ctf2perfetto.py "$logs/$1.ctf" \
    --metadata zephyr/subsys/tracing/ctf/tsdl/metadata -o "$logs/$1.json" \
    | sed 's|/.*/||' > "$logs/$1-convert.log"
}
sizes() { grep -E "^Memory region|^ +[A-Za-z0-9_]+: +[0-9]+ B" "/tmp/$1.log" > "$logs/$1.log"; }

build quiet native_sim
run quiet; has quiet "reader: 7 ms late"
build late native_sim trace.conf
run late "-trace-file=$logs/late.ctf"; has late "reader: 7 ms late"
convert late; has late-convert "wrote"
build first native_sim trace.conf first.conf
run first "-trace-file=$logs/first.ctf"; has first "reader: 0 ms late"
convert first; has first-convert "wrote"

for way in none itm systemview; do
  if [ $way = none ]; then build size-none nucleo_f401re; else build size-$way nucleo_f401re $way.conf; fi
  sizes size-$way; has size-$way FLASH
done
build size-esp32 esp32_devkitc/esp32/procpu ram.conf
sizes size-esp32; has size-esp32 FLASH
echo "the reader was 7 ms late; the trace shows why; with the reader first, 0 ms"
INSIDE
echo "capture: done"
