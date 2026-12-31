#!/bin/sh
# "Flash" the emulated board: Twister calls flash.sh --build-dir DIR --board-id ID
cp "$2/zephyr/flash_image.bin" "/tmp/$4.flash" && cp "$2/zephyr/qemu_efuse_eco3.bin" "/tmp/$4.efuse"
