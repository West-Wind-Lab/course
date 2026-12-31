#!/bin/bash
# Make the real output lesson I02 shows, in the Docker image:
#
#   bash lessons/I02-your-own-workspace/capture.sh
#
# A user called "you" (HOME=/home/you, a folder under build/) makes a
# workspace from the node repository in node, the way the video does: git init
# and a commit (standing in for a clone), west init -l node, west update, then
# builds and runs. The container has no network: west update takes each
# project from the image's own workspace (--path-cache), at the revisions the
# manifests name, which are the ones a viewer's west update fetches from
# GitHub. Then: the same build without zephyr/module.yml, with ZEPHYR_BASE
# pointing at the image's workspace, a teammate's workspace made with west
# init -m from a bare copy of the repository (standing in for a server), and
# the app built in the image's workspace with EXTRA_ZEPHYR_MODULES. Logs are
# the output with the terminal colour codes removed, nothing else changed. The
# Zephyr documents the video quotes are copied from the image into zephyr/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I02-your-own-workspace
home=build/i02-capture
image=westwind
rm -rf "${home:?}" && mkdir -p "$home" "$code/logs" "$code/generated" "$code/zephyr"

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

# The workspace: the repository, west init -l, west update, what it holds.
ws="unset ZEPHYR_BASE; cd ~/node-workspace"
you "mkdir -p node-workspace && cp -r /work/$code/node node-workspace/node \
     && cd node-workspace/node && git init -q && git add -A && git commit -qm 'The node project'"
step init.log "$ws && west init -l node"
step update.log "$ws && west update --path-cache /opt/zephyrproject"
step list.txt "$ws && west list"
step list-short.txt "$ws && west list -f '{name:14} {path:28} {revision}'"
step freeze.yml "$ws && west manifest --freeze"

# The app for native_sim, run; the Nucleo and the ESP32.
step sim.log "$ws && west build -b native_sim node/app -d build-sim"
step sim.run.txt "$ws && build-sim/zephyr/zephyr.exe --stop_at=1"
step f401.log "$ws && west build -b nucleo_f401re node/app -d build-f401"
step esp32.log "$ws && west build -b esp32_devkitc/esp32/procpu node/app -d build-esp32"

# Without zephyr/module.yml: the module's Kconfig is never read.
step nomod.log "$ws && mv node/zephyr/module.yml /tmp/ \
     && west build -b native_sim node/app -d build-nomod; rc=\$?; \
     mv /tmp/module.yml node/zephyr/; exit \$rc"

# ZEPHYR_BASE left pointing at another workspace (the image's).
step zephyr_base.log "cd ~/node-workspace && ZEPHYR_BASE=/opt/zephyrproject/zephyr \
     west build -b native_sim node/app -d build-zb"

# A teammate: west init -m from a bare copy (the "server"), west update.
step teammate-init.log "unset ZEPHYR_BASE; mkdir -p server \
     && git clone -q --bare node-workspace/node server/node.git \
     && west init -m file:///home/you/server/node.git --mr main teammate"
step teammate-update.log "unset ZEPHYR_BASE; cd teammate && west update --path-cache /opt/zephyrproject"
step teammate-freeze.yml "unset ZEPHYR_BASE; cd teammate && west manifest --freeze"
step freeze-diff.txt "diff /work/$code/logs/freeze.yml /work/$code/logs/teammate-freeze.yml \
     && echo 'the same, line for line'"

# The module in another workspace (the image's), named on the command line.
step extra.log "cd /opt/zephyrproject && west build -b native_sim -d ~/build-extra \
     ~/node-workspace/node/app -- -DEXTRA_ZEPHYR_MODULES=/home/you/node-workspace/node"
step extra.run.txt "/home/you/build-extra/zephyr/zephyr.exe --stop_at=1"

# The Zephyr documents the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents \
           doc/develop/west/workspaces.rst doc/develop/modules.rst \
           doc/develop/application/index.rst /out/zephyr/" || rc=$?
echo "sources: exit $rc"

# Generated files the video reads.
mkdir -p "$code/generated/sim"
cp "$home/node-workspace/build-sim/zephyr_modules.txt" "$code/generated/sim/"
grep -n "^CONFIG_NODE_PAYLOAD\|^CONFIG_ZEPHYR_NODE_MODULE\|^CONFIG_BOARD_TARGET" \
   "$home/node-workspace/build-sim/zephyr/.config" > "$code/generated/sim/config-node.txt"
echo "capture: done"
