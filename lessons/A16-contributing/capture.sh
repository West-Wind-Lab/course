#!/bin/bash
# Make the real output lesson A16 shows:
#
#   bash lessons/A16-contributing/capture.sh
#
# Builds the image (Dockerfile here; needs the network), then works offline in
# a copy of Zephyr's repository inside the container. Nothing is pushed or
# sent. "Ada Example" is made up. A line that starts with "$ " in a log is the
# command that made the lines below it.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A16-contributing
image=westwind-a16
docker build -q -t "$image" - < "$code/Dockerfile"

# Only now: a render that is running reads these files.
rm -rf "$code/logs" "$code/before" "$code/after" && mkdir -p "$code/logs" "$code/before" "$code/after"
docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp "$image" bash -s <<'INSIDE'
set -uo pipefail
code=/work/lessons/A16-contributing
logs=$code/logs
# The author's address is public in Zephyr's history; a video need not show it.
plain() { sed 's/\x1b\[[0-9;?]*[a-zA-Z]//g; s/\r$//; s/<[^@>]*@espressif.com>/<...@espressif.com>/'; }
die() { echo "capture: $*"; exit 1; }
has() { grep -q -- "$2" "$logs/$1.log" || { cat "$logs/$1.log"; die "$1: no '$2'"; }; }
hasnot() { ! grep -q -- "$2" "$logs/$1.log" || die "$1: has '$2'"; }
show() {  # show NAME EXIT COMMAND: the command line and what it prints
  local name=$1 want=$2 rc=0
  echo "\$ $3" >> "$logs/$name.log"
  bash -c "$3" < /dev/null > /tmp/show.out 2>&1 || rc=$?
  plain < /tmp/show.out >> "$logs/$name.log"
  [ "$rc" = "$want" ] || { cat "$logs/$name.log"; die "$name: exit $rc, not $want"; }
}

# A workspace of our own, with a repository that we may write to.
base=/opt/zephyrproject
mkdir -p /tmp/ws/.west && cp $base/.west/config /tmp/ws/.west/
git clone -q --shared --no-checkout $base/zephyr /tmp/ws/zephyr 2> /dev/null
for d in "$base"/*; do [ "$(basename "$d")" = zephyr ] || ln -s "$d" /tmp/ws/; done
cd /tmp/ws/zephyr || exit 1
git remote set-url origin https://github.com/zephyrproject-rtos/zephyr
git fetch -q $base/zephyr '+refs/remotes/origin/*:refs/remotes/origin/*' 'refs/tags/*:refs/tags/*'
git config --global core.abbrev 9
git config user.name "Ada Example"
git config user.email ada@example.com
export ZEPHYR_BASE=/tmp/ws/zephyr GIT_PAGER=cat
file=soc/espressif/esp32/default_appcpu.ld
fix=b658b1498329

show main 0 "git log --format='%h %cs %s' v4.5.0..origin/main -- $file"
has main "$(git log -1 --format=%h $fix) 2026-11-16 soc: espressif: load the whole appcpu dram data section"
show branch 0 "git log --format='%h %cs %s' v4.5.0..origin/v4.5-branch -- $file"
[ "$(wc -l < "$logs/branch.log")" = 1 ] || die "the branch has changes to $file"

# A13's two programs, without that lesson's way around the lost bytes.
cp -r /work/lessons/A13-two-cores/station /tmp/app
rm /tmp/app/sensor/last.ld
sed -i '/last\.ld/d' /tmp/app/sensor/CMakeLists.txt
sample() {  # sample NAME: build both programs and run them in Espressif's QEMU
  local name=$1 image=/tmp/$1/app/zephyr qemu
  west build -p --sysbuild -b esp32_devkitc/esp32/procpu/qemu -d "/tmp/$name" /tmp/app \
    > /tmp/build.out 2>&1 < /dev/null || { tail -n 40 /tmp/build.out; die "$name does not build"; }
  cp "$image/flash_image.bin" /tmp/flash.bin
  dd if="/tmp/$name/sensor/zephyr/zephyr.signed.bin" of=/tmp/flash.bin bs=4096 \
    seek=$((0x2c0000 / 4096)) conv=notrunc status=none
  qemu=$ESPRESSIF_QEMU_PATH/qemu-system-xtensa
  timeout 14 "$qemu" -nographic -machine esp32 -monitor none \
    -drive file=/tmp/flash.bin,if=mtd,format=raw \
    -drive file="$image/qemu_efuse_eco3.bin",if=none,format=raw,id=efuse \
    -global driver=nvram.esp32.efuse,property=drive,value=efuse \
    -serial "file:/tmp/$name.0" -serial "file:/tmp/$name.1" < /dev/null > /dev/null 2>&1
  plain < "/tmp/$name.0" > "$logs/$name-main.log"
  plain < "/tmp/$name.1" > "$logs/$name-sensor.log"
}

show switch 0 "git switch -c appcpu-data origin/v4.5-branch"
cp $file "$code/before/"
sample before
has before-main "DRAM segment.*( 10616) load"
hasnot before-main "wind"
has before-sensor "is not a shadow channel"

show pick 0 "git cherry-pick -x -s $fix"
cp $file "$code/after/"
show diff 0 "git show --format= HEAD -- $file"
show message 0 "git log -1 --format=%B"
has message "cherry picked from commit $fix"
has message "Signed-off-by: Ada Example"
sample after
has after-main "DRAM segment.*( 10624) load"
has after-main "wind 20:"

# The checker: a careless commit, then ours. The full run needs optional
# modules that this image does not have (its Kconfig test complains about them).
checks="-m Gitlint -m Checkpatch -m GitDiffCheck"
git switch -q -c careless origin/v4.5-branch
sed -i 's/LONG(_data_end - _data_start)/LONG(_data_end - ADDR(.dram0.data))  /' $file
git commit -qam "Fixed the linker script."
show careless 3 "./scripts/ci/check_compliance.py -c HEAD~1.. $checks -o /tmp/r.xml"
git switch -q appcpu-data
show ours 0 "./scripts/ci/check_compliance.py -c HEAD~1.. $checks -o /tmp/r.xml"
hasnot ours "ERROR"
show maintainer 0 "./scripts/get_maintainer.py path $file"
has maintainer "maintainers: sylvioalves"
echo "13 logs"
INSIDE
