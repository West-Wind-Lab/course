# A11: MCUboot for production

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, on an emulated ESP32** with the real MCUboot. Make a key of your own and build the station
with it. Then a stranger's program, signed with MCUboot's test key, which everybody has:

```bash
imgtool keygen -k ~/own.pem -t rsa-2048
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu/qemu -d build/one lessons/A11-mcuboot-production/station -- '-DSB_CONFIG_BOOT_SIGNATURE_KEY_FILE="/home/you/own.pem"'
mkdir -p build/stranger && cp -r lessons/A11-mcuboot-production/station build/stranger/
cp lessons/A11-mcuboot-production/experiments/stranger.c build/stranger/station/src/main.c
sed -i 's/^VERSION_MAJOR = 1/VERSION_MAJOR = 6/' build/stranger/station/VERSION
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu/qemu -d build/two build/stranger/station
```

Send the stranger's file, which takes two or three minutes. The board receives all of it, looks at the
signature, and starts its old program again:

```bash
python3 lessons/A11-mcuboot-production/emulator.py build/one/station/zephyr/flash_image.bin build/one/station/zephyr/qemu_efuse_eco3.bin build \
  "wait:station 1.0.0" save:first "smp:send:upgrade build/two/station/zephyr/zephyr.signed.bin" \
  "wait:station 1.0.0" save:refused
cat build/send.log build/refused.log
```

You should see, among other lines:

```text
Upgrade complete.
station 1.0.0
```

The key here is in the container and goes away with it. Keep the key of a product outside your project, with a
copy in a safe place.

**For the NUCLEO-F401RE**

```bash
west build -p always --sysbuild -b nucleo_f401re lessons/A11-mcuboot-production/station
```

On Linux, plug the board in, start the container with its port, and build in it as above:

```sh
docker run -it --rm -v .:/work --device /dev/bus/usb westwind
```

Then, in the container, put the program on the board:

```sh
west flash -r openocd
```

On Windows and Mac, build as above, then flash
`build/mcuboot/zephyr/zephyr.hex` and
`build/station/zephyr/zephyr.signed.hex`, one after the other, from your own
system with STM32CubeProgrammer ([Put a program on a
board](../../README.md#put-a-program-on-a-board) says more).

**For the ESP32-DevKitC**

```bash
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu lessons/A11-mcuboot-production/station
```

On Linux, plug the board in, start the container with its port, and build in it as above:

```sh
docker run -it --rm -v .:/work --device /dev/ttyUSB0 westwind
```

Then, in the container, put the program on the board:

```sh
west flash
```

On Windows and Mac, build as above, then flash from your own system with
esptool (your port instead of `COM3`; [Put a program on a
board](../../README.md#put-a-program-on-a-board) says more):

```sh
esptool --port COM3 write-flash 0x1000 build/mcuboot/zephyr/zephyr.bin 0x20000 build/station/zephyr/zephyr.signed.bin
```

**Without building anything:**
[A11-mcuboot-production.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A11-mcuboot-production.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/A11-mcuboot-production
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/` | the station from I17: it receives updates, tests itself and confirms a new version |
| `experiments/stranger.c` | the stranger's program |
| `experiments/self_test_2.c`, `self_test_fails.c` | the self tests of version 2 and of the broken version 3 |
| `no-downgrade/` | the two settings against old versions, for MCUboot and for the station |
| `emulator.py` | an emulated ESP32 (Espressif's QEMU), its serial port and its power cuts, for `capture.sh` |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `key.log` | the warning about MCUboot's test key |
| `send-stranger.log`, `stranger.log` | the stranger's program on a board with the test key |
| `send-refused.log`, `refused.log` | the same file, sent to a board with our key |
| `cuts.log`, `after-cuts.log`, `again.log` | five power cuts in one swap, then version 2.0.0 |
| `send-old.log`, `old.log` | version 1.0.0 sent to 2.0.0: taken |
| `send-old-refused.log`, `old-refused.log` | the same with `no-downgrade/`: refused |
| `send-revert.log`, `revert.log` | a broken 3.0.0 with `no-downgrade/`: back to 2.0.0 |
| `send-overwrite.log`, `overwrite.log` | a broken 3.0.0 with overwrite only: no way back |
| `mcuboot.log` | MCUboot's size, with swap (`one`) and with overwrite only (`o1`) |
| `nucleo.log` | the Nucleo's build |

To make a key and use it (keep the key outside your project, and a copy in a
safe place):

    imgtool keygen -k ~/keys/own.pem -t rsa-2048
    west build --sysbuild -b nucleo_f401re station -- \
      -DSB_CONFIG_BOOT_SIGNATURE_KEY_FILE='"/home/you/keys/own.pem"'

Against old versions, add:

    -Dmcuboot_EXTRA_CONF_FILE=$PWD/no-downgrade/mcuboot.conf
    -Dstation_EXTRA_CONF_FILE=$PWD/no-downgrade/station.conf

and for overwrite only `-DSB_CONFIG_MCUBOOT_MODE_OVERWRITE_ONLY=y`.

`capture.sh` makes its key in the container, and the key goes away with it: no
key is in this folder.

**Nothing here was run on a board.** The updates ran on the emulated ESP32 with
the real MCUboot; the Nucleo and the ESP32 were built. A power cut is a killed
emulator: its flash file keeps every write that was done, so a cut in the middle
of one write or erase is not tested. This comparison looks at the version number
only (`MCUBOOT_DOWNGRADE_PREVENTION`); a hardware counter in the chip is
stronger, where there is one.
