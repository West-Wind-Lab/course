#!/bin/bash
# Make the real output lesson I04 shows, in the Docker image:
#
#   bash lessons/I04-devicetree-bindings/capture.sh
#
# A user called "you" (HOME=/home/you, a folder under build/) makes the node
# workspace from node as lesson I02 did: git init and a commit, west init -l
# node, west update, offline (each project comes from the image's own
# workspace with --path-cache, at the revisions the manifests name). Then the
# app with the node module's sensor binding: built for the three boards (each
# with its overlay) and run on native_sim, and broken on purpose, one edit at
# a time: the module without its vendor-prefixes.txt, the overlay without its
# required location, with a location outside the enum, with the compatible
# misspelled, and module.yml without dts_root. An edit to the node repository
# is undone with git before the next step. Logs are the output with the
# terminal colour codes removed, nothing else changed. The Zephyr files the
# video quotes are copied from the image into zephyr/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I04-devicetree-bindings
home=build/i04-capture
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

edit() {  # edit COMMAND: change the node repository (in node/)
  you "cd ~/node-workspace/node && $*"
}

undo() {  # undo: the node repository as committed
  you "cd ~/node-workspace/node && git reset -q --hard"
}

# Git as a user has it (the image's workspace belongs to root: safe.directory).
you "git config --global user.name You && git config --global user.email you@example.com \
     && git config --global init.defaultBranch main \
     && git config --global --add safe.directory '*'"

# The workspace, as in lesson I02.
ws="unset ZEPHYR_BASE; cd ~/node-workspace"
you "mkdir -p node-workspace && cp -r /work/$code/node node-workspace/node \
     && cd node-workspace/node && git init -q && git add -A \
     && git commit -qm 'The node project, with its sensor binding'"
step init.log "$ws && west init -l node"
step update.log "$ws && west update --path-cache /opt/zephyrproject"

# The app on the three boards, each with its overlay; native_sim runs.
sim="west build -b native_sim node/app"
step sim.log "$ws && $sim -d build-sim"
step sim.run.txt "$ws && build-sim/zephyr/zephyr.exe --stop_at=1"
step f401.log "$ws && west build -b nucleo_f401re node/app -d build-f401"
step esp32.log "$ws && west build -b esp32_devkitc/esp32/procpu node/app -d build-esp32"

# Broken on purpose, one edit at a time.
overlay=app/boards/native_sim.overlay
edit "rm dts/bindings/vendor-prefixes.txt"
step novendor.log "$ws && $sim -d build-novendor"
undo
edit "sed -i '/location = /d' $overlay"
step norequired.diff "cd ~/node-workspace/node && git diff"
step norequired.log "$ws && $sim -d build-norequired"
undo
edit "sed -i 's/location = \"outdoor\"/location = \"attic\"/' $overlay"
step enum.diff "cd ~/node-workspace/node && git diff"
step enum.log "$ws && $sim -d build-enum"
undo
edit "sed -i 's/\"westwind,node-sensor\"/\"westwind,node-sensr\"/' $overlay"
step typo.diff "cd ~/node-workspace/node && git diff"
step typo.log "$ws && $sim -d build-typo"
undo
edit "sed -i '/settings:/d; /dts_root:/d' zephyr/module.yml"
step nodtsroot.diff "cd ~/node-workspace/node && git diff"
step nodtsroot.log "$ws && $sim -d build-nodtsroot"
undo
step clean.txt "cd ~/node-workspace/node && git status --short && echo 'nothing changed'"

# The Zephyr files the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents \
           doc/build/dts/bindings-intro.rst doc/build/dts/bindings-syntax.rst \
           doc/build/dts/macros.bnf doc/build/dts/dt-vs-kconfig.rst \
           doc/develop/modules.rst dts/bindings/vendor-prefixes.txt \
           /out/zephyr/" || rc=$?
echo "sources: exit $rc"

# Generated files the video reads: the sensor node's macros in each build's
# devicetree_generated.h, and the node in native_sim's final devicetree.
ws_dir=$home/node-workspace
for b in sim f401 esp32; do
  mkdir -p "$code/generated/$b"
  grep -n "node_sensor\|westwind_node_sensor" \
    "$ws_dir/build-$b/zephyr/include/generated/zephyr/devicetree_generated.h" \
    > "$code/generated/$b/node-sensor-macros.txt"
done
awk '/node_sensor: node-sensor \{/,/\};/' "$ws_dir/build-sim/zephyr/zephyr.dts" \
  > "$code/generated/sim/zephyr-dts-node.txt"
echo "capture: done"
