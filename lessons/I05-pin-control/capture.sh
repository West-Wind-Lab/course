#!/bin/bash
# Make the real output lesson I05 shows, in the Docker image:
#
#   bash lessons/I05-pin-control/capture.sh
#
# A user called "you" (HOME=/home/you, a folder under build/) builds in the
# image's own workspace, offline: Zephyr's hello_world for the Nucleo (the
# board as it comes), then the radio app, whose overlay wakes USART6 on
# PC6/PC7 and switches SPI1 off. tools/pins.py reads each build's devicetree
# (zephyr/edt.pickle) and lists the pins more than one node uses. Then the
# overlay broken on purpose, one edit at a time on a copy: no pinctrl-0, a pin
# USART6 cannot use, and no status = "okay". Logs are the output with the
# terminal colour codes removed, nothing else changed. The Zephyr and
# hal_stm32 files the video quotes are copied from the image into zephyr/ and
# hal_stm32/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/I05-pin-control
home=build/i05-capture
image=westwind
rm -rf "${home:?}" "$code/logs" "$code/generated"
mkdir -p "$home" "$code/logs" "$code/generated" "$code/zephyr" "$code/hal_stm32"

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

ws="cd /opt/zephyrproject"
pins="python3 /work/$code/tools/pins.py"
overlay=boards/nucleo_f401re.overlay
you "cp -r /work/$code/radio ~/radio"

# The board as it comes (hello_world has no overlay), and its shared pins.
step board.log "$ws && west build -b nucleo_f401re -d ~/build-board zephyr/samples/hello_world"
step pins-board.txt "$ws && $pins ~/build-board"

# The radio app: USART6 awake on PC6/PC7, SPI1 off.
step radio.log "$ws && west build -b nucleo_f401re -d ~/build-radio ~/radio"
step pins-radio.txt "$ws && $pins ~/build-radio"
step pins-radio-all.txt "$ws && $pins ~/build-radio --all"

# Broken on purpose, each on a fresh copy of the app.
broken() {  # broken NAME SED: the app with SED applied to its overlay, built
  local name=$1 edit=$2
  you "rm -rf ~/radio-$name && cp -r /work/$code/radio ~/radio-$name \
       && sed -i '$edit' ~/radio-$name/$overlay"
  step "$name.diff" "diff -u /work/$code/radio/$overlay ~/radio-$name/$overlay \
       | sed 's#/work/$code/#a/#; s#/home/you/radio-$name/#b/#'; true"
  step "$name.log" "$ws && west build -b nucleo_f401re -d ~/build-$name ~/radio-$name"
}
broken nopinctrl '/pinctrl-0 = /d; /pinctrl-names = /d'
broken badpin 's/usart6_tx_pc6/usart6_tx_pb6/'
broken nostatus '/status = "okay";/d'

# The files the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents \
           boards/st/nucleo_f401re/nucleo_f401re.dts dts/arm/st/f4/stm32f4.dtsi \
           dts/bindings/serial/st,stm32-uart-base.yaml \
           include/zephyr/dt-bindings/pinctrl/stm32-pinctrl.h \
           drivers/serial/uart_stm32.c doc/hardware/pinctrl/index.rst /out/zephyr/ \
           && cd /opt/zephyrproject/modules/hal/stm32 \
           && cp --parents 'dts/st/f4/stm32f401r(d-e)tx-pinctrl.dtsi' /out/hal_stm32/" || rc=$?
echo "sources: exit $rc"

# Generated files the video reads: USART6 in the radio build's final
# devicetree and in devicetree_generated.h.
awk '/usart6: serial@40011400 \{/,/^\t\t\};/' "$home/build-radio/zephyr/zephyr.dts" \
  > "$code/generated/usart6-zephyr-dts.txt"
grep -n "serial_40011400_P_status \|serial_40011400_P_current_speed \|serial_40011400_PINCTRL_" \
  "$home/build-radio/zephyr/include/generated/zephyr/devicetree_generated.h" \
  > "$code/generated/usart6-macros.txt" || true
echo "capture: done"
