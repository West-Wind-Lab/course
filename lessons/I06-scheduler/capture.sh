#!/bin/bash
# Make the real output lesson I06 shows, in the Docker image:
#
#   bash lessons/I06-scheduler/capture.sh
#
# Builds the three apps in the image's own workspace, offline, for native_sim
# and for QEMU's Cortex-M3 board (qemu_cortex_m3; the image's host tools hold
# QEMU), and runs each on both. Logs are the output with the terminal colour
# codes removed, nothing else changed. The Zephyr files the video quotes are
# copied into zephyr/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I06-scheduler
image=westwind
rm -rf "$code/logs" && mkdir -p "$code/logs" "$code/zephyr"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp "$image" bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/I06-scheduler
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
for app in states queue boot; do
  west build -b native_sim -d /tmp/sim-$app $code/$app 2>&1 | plain > $code/logs/$app-sim.log
  /tmp/sim-$app/zephyr/zephyr.exe --stop_at=2 2>&1 < /dev/null | plain > $code/logs/$app-sim.run.txt
  west build -b qemu_cortex_m3 -d /tmp/m3-$app $code/$app 2>&1 | plain > $code/logs/$app-m3.log
  # QEMU never ends by itself: stopped after five seconds
  timeout 5 west build -d /tmp/m3-$app -t run 2>&1 < /dev/null | plain > $code/logs/$app-m3.run.txt
  echo "$app: $(wc -l < $code/logs/$app-sim.run.txt) and $(wc -l < $code/logs/$app-m3.run.txt) lines"
done
grep -H '^CONFIG_SCHED_\(SIMPLE\|SCALABLE\|MULTIQ\)' /tmp/sim-queue/zephyr/.config /tmp/m3-queue/zephyr/.config > $code/logs/queue-config.txt
cd zephyr
cp --parents include/zephyr/kernel_structs.h include/zephyr/init.h kernel/init.c kernel/thread.c \
   doc/kernel/services/scheduling/index.rst $code/zephyr/
INSIDE
echo "capture: done"
