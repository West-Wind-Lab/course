#!/bin/bash
# Make the real build and run output lesson B13 shows, in the Docker image:
#
#   bash lessons/B13-uart-two-boards/capture.sh
#
# Each build runs from /opt/zephyrproject with the app mounted under its own
# name and its build folder as /opt/zephyrproject/build, so the paths in the
# logs read like a user's workspace application (as in lesson B05 to 12).
# Build logs are the output with the terminal colour codes removed, nothing
# else changed. Two native_sim programs run at a time, joined by a
# pseudo-terminal (pair.sh), for a second and a half of simulated time. The
# Zephyr sources the video quotes are copied from the image into zephyr/ and
# modules/.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/B13-uart-two-boards
work=build/b13-capture
image=westwind
rm -rf "${work:?}" && mkdir -p "$work" "$code/logs" "$code/generated" "$code/zephyr" \
  "$code/modules"

container() {  # container NAME COMMAND: run COMMAND with NAME's build
  local name=$1; shift
  docker run --rm --init \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    --env HOME=/tmp \
    --volume "$PWD/$code/talk:/opt/zephyrproject/talk" \
    --volume "$PWD/$code/experiments":/opt/zephyrproject/experiments \
    --volume "$PWD/$work/$name":/opt/zephyrproject/build \
    "$image" bash -c "cd /opt/zephyrproject && $*" 2>&1 \
    | sed 's/\x1b\[[0-9;]*[mK]//g'
  return "${PIPESTATUS[0]}"
}

build() {  # build NAME BOARD [ARGS...]: log to code/logs/NAME.log
  local name=$1 board=$2; shift 2
  mkdir -p "$work/$name"
  local extra="" rc=0
  [ $# -gt 0 ] && extra="-- $*"
  container "$name" "west build -b $board talk $extra" \
    > "$code/logs/$name.log" || rc=$?
  echo "$name: exit $rc"
}

run_pair() {  # run_pair PAIR ANSWER ASK: two programs on one line
  local pair=$1 answer=$2 ask=$3 rc=0
  docker run --rm --init \
    --user "$(id -u):$(id -g)" --volume "$PWD":/work --workdir /work \
    "$image" bash "$code/pair.sh" "$work/$answer" "$work/$ask" 1.5 || rc=$?
  sed -e 's/\x1b\[[0-9;]*m//g' "$work/$answer/run.txt" > "$code/logs/$pair-answer.run.txt"
  sed -e 's/\x1b\[[0-9;]*m//g' "$work/$ask/run.txt" > "$code/logs/$pair-ask.run.txt"
  echo "$pair: ran, exit $rc, $(wc -l < "$code/logs/$pair-answer.run.txt") and" \
       "$(wc -l < "$code/logs/$pair-ask.run.txt") lines"
}

ask="-DEXTRA_CONF_FILE='../experiments/ask.conf;../experiments/irq.conf'"
tty="-DEXTRA_DTC_OVERLAY_FILE=../experiments/tty.overlay"

# The answering end three ways: polled, with interrupts, and slow with a
# short queue. The asking end: one line at a time, then all at once.
build answer_native_sim native_sim
build answer_irq_native_sim native_sim -DEXTRA_CONF_FILE=../experiments/irq.conf
build answer_slow_native_sim native_sim -DEXTRA_CONF_FILE=../experiments/slow.conf
build ask_native_sim native_sim "$ask" "$tty"
build ask_burst_native_sim native_sim \
  "-DEXTRA_CONF_FILE='../experiments/ask.conf;../experiments/irq.conf;../experiments/burst.conf'" "$tty"

run_pair polled answer_native_sim ask_native_sim
run_pair irq answer_irq_native_sim ask_native_sim
run_pair burst answer_native_sim ask_burst_native_sim
run_pair slow answer_slow_native_sim ask_burst_native_sim

# The boards: the Nucleo asks (with interrupts), the ESP32 answers (polled,
# and with interrupts).
build ask_nucleo_f401re nucleo_f401re "$ask"
build answer_esp32 esp32_devkitc/esp32/procpu
build answer_irq_esp32 esp32_devkitc/esp32/procpu -DEXTRA_CONF_FILE=../experiments/irq.conf

# The Zephyr sources the video quotes, at their upstream paths.
rc=0
docker run --rm --user "$(id -u):$(id -g)" --volume "$PWD/$code":/out "$image" \
  bash -c "cd /opt/zephyrproject/zephyr && cp --parents include/zephyr/drivers/uart.h \
           drivers/serial/uart_stm32.c drivers/serial/uart_esp32.c \
           drivers/serial/uart_native_pty.c drivers/serial/uart_native_tty.c \
           drivers/serial/Kconfig.esp32 \
           samples/drivers/uart/echo_bot/src/main.c \
           boards/st/nucleo_f401re/nucleo_f401re.dts \
           boards/st/nucleo_f401re/arduino_r3_connector.dtsi \
           boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts \
           boards/espressif/esp32_devkitc/esp32_devkitc-pinctrl.dtsi /out/zephyr/ && \
           cd /opt/zephyrproject && cp --parents \
           modules/hal/espressif/components/soc/esp32/include/soc/soc_caps.h \
           'modules/hal/stm32/dts/st/f4/stm32f401r(d-e)tx-pinctrl.dtsi' \
           modules/hal/stm32/stm32cube/stm32f4xx/drivers/include/stm32f4xx_ll_usart.h /out/" \
  || rc=$?
echo "sources: exit $rc"

# Generated files the video reads: lines of each .config (with their line
# numbers, as grep -n prints them), and the boards' final devicetree.
for name in answer_native_sim answer_irq_native_sim ask_native_sim ask_nucleo_f401re \
            answer_esp32; do
  mkdir -p "$code/generated/$name"
  grep -n "^CONFIG_SYS_CLOCK_TICKS_PER_SEC\|^CONFIG_SERIAL=\|^CONFIG_UART_INTERRUPT_DRIVEN\|^CONFIG_UART_NATIVE\|^CONFIG_TALK_\|^CONFIG_LOG_MODE" \
     "$work/$name/zephyr/.config" > "$code/generated/$name/config-uart.txt" 2>/dev/null || true
done
for name in ask_nucleo_f401re answer_esp32 ask_native_sim; do
  cp "$work/$name/zephyr/zephyr.dts" "$code/generated/$name/zephyr.dts"
done
echo "capture: done"
