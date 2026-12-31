#!/bin/sh
# Play the emulated board: start it from its flash; its serial port is ours
exec "$ESPRESSIF_QEMU_PATH/qemu-system-xtensa" -nographic -machine esp32 -monitor none \
  -drive file=/tmp/emulated-1.flash,if=mtd,format=raw \
  -drive file=/tmp/emulated-1.efuse,if=none,format=raw,id=efuse \
  -global driver=nvram.esp32.efuse,property=drive,value=efuse -serial stdio
