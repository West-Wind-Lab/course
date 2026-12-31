#!/bin/bash
# Make the real output lesson A14 shows, in the Docker image:
#
#   bash lessons/A14-testing-at-scale/capture.sh
#
# Offline, in the image's own workspace. Twister runs the first try of the
# report on the PC and on "the board on the bench" (Espressif's emulated
# ESP32, played by station/bench/), then the final file, what GitHub runs
# after every change, the two halves of every night, and a quarantine. Logs
# are the output without the terminal colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A14-testing-at-scale
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp --env ZEPHYR_BASE=/opt/zephyrproject/zephyr \
  westwind bash -s <<'INSIDE'
set -uo pipefail
code=/work/lessons/A14-testing-at-scale
logs=$code/logs
cd "$code/station" || exit 1
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//; s/.*\r//'; }
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
tw() {  # tw NAME EXIT OPTION...
  local name=$1 want=$2 rc=0
  shift 2
  west twister -T tests -O "/tmp/$name" -j 2 -v "$@" < /dev/null > "/tmp/$name.out" 2>&1 || rc=$?
  plain < "/tmp/$name.out" | grep -v parsetab > "$logs/$name.log"
  [ "$rc" = "$want" ] || { cat "$logs/$name.log"; echo "$name: exit $rc, not $want"; exit 1; }
}
first=(-x=REPORT_C="$code/experiments/report_first.c")
bench=(--device-testing --hardware-map bench/map.yaml --flash-command "$PWD/bench/flash.sh")

tw pc 0 -p native_sim "${first[@]}"
has pc "station.report .*PASSED"
tw board 1 "${bench[@]}" "${first[@]}"
has board "station.report .*FAILED"
out=$(find /tmp/board -path '*station.report/handler.log')
plain < "$out" | sed -n '/Booting Zephyr/,$p' > "$logs/overflow.log"
has overflow "Stack overflow"
grep CONFIG_ZTEST_STACK_SIZE= "${out%/handler.log}/zephyr/.config" > "$logs/stack.log"
grep CONFIG_TEST_EXTRA_STACK_SIZE= "${out%/handler.log}/zephyr/.config" >> "$logs/stack.log"

tw good 0 "${bench[@]}"
has good "2 of 2 executed test configurations passed"
tw quarantine 0 "${bench[@]}" "${first[@]}" --quarantine-list bench/quarantine.yaml
has quarantine "SKIPPED: Quarantined"
tw change 0 --integration
tw night 0 --all
tw part-1 0 --all --subset 1/2
tw part-2 0 --all --subset 2/2
echo "8 Twister runs"
INSIDE
echo "capture: done"
