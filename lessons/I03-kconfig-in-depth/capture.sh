#!/bin/bash
# Make the real output lesson I03 shows, in the Docker image:
#
#   bash lessons/I03-kconfig-in-depth/capture.sh
#
# A user called "you" (HOME=/home/you, a folder under build/) makes the node
# workspace from node as lesson I02 did: git init and a commit, west init -l
# node, west update, offline (each project comes from the image's own
# workspace with --path-cache, at the revisions the manifests name). Then the
# app with the node module's new options: built for the three boards with each
# build's Kconfig trace (west build -t traceconfig), values given on the
# command line, the FILE_SUFFIX=debug build, the app without CONFIG_ZBUS, and
# the uplink's "depends on ZBUS" changed to "select ZBUS" (and that for the
# Nucleo without threads). An edit to the node repository is undone with git
# before the next step. menuconfig's screen text comes from tools/menutext.py,
# run with the menuconfig target's environment. Logs are the output with the
# terminal colour codes removed, nothing else changed. The Zephyr files the
# video quotes are copied from the image into zephyr/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I03-kconfig-in-depth
home=build/i03-capture
image=westwind
rm -rf "${home:?}" "$code/logs" "$code/generated"
mkdir -p "$home" "$code/logs" "$code/generated" "$code/zephyr"

you() {  # you COMMAND: run COMMAND in bash as "you", in /home/you, offline
  docker run --rm --init -i --network none \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work \
    --env HOME=/home/you \
    --volume "$PWD/$home":/home/you --workdir /home/you \
    "$image" bash -c "$*" < /dev/null 2>&1 | sed 's/\x1b\[[0-9;]*[mK]//g'
  return "${PIPESTATUS[0]}"
}

step() {  # step NAME COMMAND: COMMAND's output to code/logs/NAME, exit noted
  local name=$1 rc=0; shift
  you "$@" > "$code/logs/$name" || rc=$?
  echo "$name: exit $rc"
}

# Git as a user has it (the image's workspace belongs to root: safe.directory).
you "git config --global user.name You && git config --global user.email you@example.com \
     && git config --global init.defaultBranch main \
     && git config --global --add safe.directory '*'"

# The workspace, as in lesson I02.
ws="unset ZEPHYR_BASE; cd ~/node-workspace"
you "mkdir -p node-workspace && cp -r /work/$code/node node-workspace/node \
     && cd node-workspace/node && git init -q && git add -A \
     && git commit -qm 'The node project, with options'"
step init.log "$ws && west init -l node"
step update.log "$ws && west update --path-cache /opt/zephyrproject"

# The app on the three boards, and where each value came from.
sim="west build -b native_sim node/app"
step sim.log "$ws && $sim -d build-sim"
step sim.run.txt "$ws && build-sim/zephyr/zephyr.exe --stop_at=1"
step sim.trace.log "$ws && west build -d build-sim -t traceconfig"
step f401.log "$ws && west build -b nucleo_f401re node/app -d build-f401"
step f401.trace.log "$ws && west build -d build-f401 -t traceconfig"
step esp32.log "$ws && west build -b esp32_devkitc/esp32/procpu node/app -d build-esp32"
step esp32.trace.log "$ws && west build -d build-esp32 -t traceconfig"

# menuconfig's text, for the prj.conf build and (below) the debug build.
menutext() {  # menutext BUILD: menutext.py with BUILD's menuconfig environment
  echo "$ws && eval \"\$(ninja -C $1 -t commands menuconfig | tail -1 \
    | sed 's#[^ ]*/scripts/kconfig/menuconfig.py#/work/$code/tools/menutext.py#')\""
}
step menuconfig-sim.txt "$(menutext build-sim)"

# Values on the command line: one out of range, one decimal, Fahrenheit.
step decimals5.log "$ws && $sim -d build-d5 -- -DCONFIG_NODE_PAYLOAD_DECIMALS=5"
step decimals1.log "$ws && $sim -d build-d1 -- -DCONFIG_NODE_PAYLOAD_DECIMALS=1"
step decimals1.run.txt "$ws && build-d1/zephyr/zephyr.exe --stop_at=1"
step fahrenheit.log "$ws && $sim -d build-f -- -DCONFIG_NODE_PAYLOAD_FAHRENHEIT=y"
step fahrenheit.run.txt "$ws && build-f/zephyr/zephyr.exe --stop_at=1"

# FILE_SUFFIX=debug: prj_debug.conf instead of prj.conf (the payload's log
# level at debug).
step debug.log "$ws && $sim -d build-debug -- -DFILE_SUFFIX=debug"
step debug.run.txt "$ws && build-debug/zephyr/zephyr.exe --stop_at=1"
step menuconfig-debug.txt "$(menutext build-debug)"

# The app without CONFIG_ZBUS=y: the uplink "depends on ZBUS".
you "cd ~/node-workspace/node && sed -i '/CONFIG_ZBUS/d' app/prj.conf"
step nozbus.diff "cd ~/node-workspace/node && git diff"
step nozbus.log "$ws && $sim -d build-nozbus"
you "cd ~/node-workspace/node && git checkout -q -- ."

# The uplink with "select ZBUS" instead, and still no CONFIG_ZBUS=y; then
# the same for the Nucleo without threads (ZBUS depends on MULTITHREADING;
# native_sim keeps MULTITHREADING on whatever the build asks).
you "cd ~/node-workspace/node && sed -i 's/depends on ZBUS/select ZBUS/' lib/uplink/Kconfig \
     && sed -i '/CONFIG_ZBUS/d' app/prj.conf"
step select.diff "cd ~/node-workspace/node && git diff"
step select.log "$ws && $sim -d build-select"
step select.run.txt "$ws && build-select/zephyr/zephyr.exe --stop_at=1"
step select.trace.log "$ws && west build -d build-select -t traceconfig"
step select-nothreads.log "$ws && west build -b nucleo_f401re node/app -d build-select-nt \
     -- -DCONFIG_MULTITHREADING=n"
you "cd ~/node-workspace/node && git checkout -q -- ."
step clean.txt "cd ~/node-workspace/node && git status --short && echo 'nothing changed'"

# The Zephyr files the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents \
           doc/build/kconfig/tips.rst doc/build/kconfig/extensions.rst \
           doc/build/kconfig/setting.rst doc/develop/application/index.rst \
           subsys/logging/Kconfig.template.log_config subsys/zbus/Kconfig \
           /out/zephyr/" || rc=$?
echo "sources: exit $rc"

# Generated files the video reads.
ws_dir=$home/node-workspace
for pair in sim:sim f401:f401 esp32:esp32 debug:debug select:select f:fahrenheit; do
  b=${pair%%:*} out=$code/generated/${pair##*:}
  mkdir -p "$out"
  grep -n "NODE_\|^CONFIG_ZBUS=\|^# CONFIG_ZBUS is\|^CONFIG_LOG=" "$ws_dir/build-$b/zephyr/.config" \
    > "$out/config-node.txt" || true
  if [ -f "$ws_dir/build-$b/zephyr/kconfig-trace.md" ]; then
    cp "$ws_dir/build-$b/zephyr/kconfig-trace.md" "$out/"
  fi
done
cp "$ws_dir/build-sim/Kconfig/Kconfig.modules" "$code/generated/sim/"
grep -n "CONFIG_NODE_" "$ws_dir/build-sim/zephyr/include/generated/zephyr/autoconf.h" \
  > "$code/generated/sim/autoconf-node.txt"
echo "capture: done"
