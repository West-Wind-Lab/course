#!/bin/bash
# Make the real output lesson I15 shows, in the Docker image:
#
#   bash lessons/I15-testing/capture.sh
#
# Offline, in the image's own workspace: the test of the average, with the
# first try (one test fails), the second (all pass, one write out of bounds),
# the second with each sanitizer, and the final file with both. Then Twister
# runs every test on native_sim and an emulated Cortex-M3, and the average's
# once more with the second try. Logs are the output with the terminal colour
# codes removed.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I15-testing
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I15-testing
tests=$code/station/tests
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/.*\r//'; }
run() {  # run NAME EXIT [OPTION...]: build the average's test, run it, logs/NAME.log
  local name=$1 want=$2 rc=0
  shift 2
  west build -b native_sim -d "/tmp/$name" "$tests/average" -- "$@" < /dev/null \
    > "/tmp/$name.build" 2>&1 || { tail -n 20 "/tmp/$name.build"; echo "$name: the build failed"; exit 1; }
  "/tmp/$name/zephyr/zephyr.exe" < /dev/null > "/tmp/$name.out" 2>&1 || rc=$?
  plain < "/tmp/$name.out" > "$code/logs/$name.log"
  [ "$rc" = "$want" ] || { echo "$name: exit $rc, not $want"; exit 1; }
}
twister() {  # twister NAME EXIT TESTS [OPTION...]
  local name=$1 want=$2 folder=$3 rc=0
  shift 3
  west twister -T "$folder" -O "/tmp/$name" -p native_sim -p qemu_cortex_m3 -j 2 "$@" \
    < /dev/null > "/tmp/$name.out" 2>&1 || rc=$?
  plain < "/tmp/$name.out" > "$code/logs/$name.log"
  [ "$rc" = "$want" ] || { tail -n 20 "$code/logs/$name.log"; echo "$name: exit $rc, not $want"; exit 1; }
}

second=-DAVERAGE_C=$code/experiments/average_second.c
run first 1 "-DAVERAGE_C=$code/experiments/average_first.c"
run second 0 "$second"
run asan 1 "$second" -DCONFIG_ASAN=y
run ubsan 0 "$second" -DCONFIG_UBSAN=y
run final 0 -DCONFIG_ASAN=y -DCONFIG_UBSAN=y
twister twister 0 "$tests"
twister twister-bug 1 "$tests/average" -x=AVERAGE_C="$code/experiments/average_second.c"
for word in "first:FAIL - test_one_reading" "asan:global-buffer-overflow" \
            "ubsan:index 4 out of bounds" "twister-bug:sanitizers .*FAILED"; do
  grep -q "${word#*:}" "$code/logs/${word%%:*}.log" || { echo "${word%%:*}: another error"; exit 1; }
done
if grep -qE "runtime error|Sanitizer" "$code/logs/final.log"; then
  echo "final: a sanitizer complains"; exit 1
fi
echo "5 test runs, 2 Twister runs"
INSIDE
echo "capture: done"
