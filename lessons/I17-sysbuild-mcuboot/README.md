# I17: Sysbuild and MCUboot

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, on an emulated ESP32** with the real MCUboot: version 1.0.0 starts, gets version 2.0.0 over
its serial port, tests itself and keeps it. Build both versions; the second is a copy with another number:

```bash
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu/qemu -d build/one lessons/I17-sysbuild-mcuboot/station
mkdir -p build/new && cp -r lessons/I17-sysbuild-mcuboot/station build/new/
sed -i 's/^VERSION_MAJOR = 1/VERSION_MAJOR = 2/' build/new/station/VERSION
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu/qemu -d build/two build/new/station
```

`emulator.py` is the board. It takes one step after the other, and keeps what the board prints in `build`. The
update takes two or three minutes, because an emulated board reads its flash slowly:

```bash
python3 lessons/I17-sysbuild-mcuboot/emulator.py build/one/station/zephyr/flash_image.bin build/one/station/zephyr/qemu_efuse_eco3.bin build \
  "wait:station 1.0.0" save:first "smp:send:upgrade build/two/station/zephyr/zephyr.signed.bin" \
  "wait:station 2.0.0" save:second off "wait:station 2.0.0" save:after-a-power-cut
cat build/first.log build/second.log build/after-a-power-cut.log
```

You should see, among other lines:

```text
station 1.0.0
station 2.0.0
confirmed
```

A real board gets its update with `smpmgr`, which is in the image (start the container with
`--device /dev/ttyACM0` for the Nucleo, and close your serial terminal first):

```sh
smpmgr --port /dev/ttyACM0 upgrade build/station/zephyr/zephyr.signed.bin
```

**For the NUCLEO-F401RE**

```bash
west build -p always --sysbuild -b nucleo_f401re lessons/I17-sysbuild-mcuboot/station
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
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu lessons/I17-sysbuild-mcuboot/station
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
[I17-sysbuild-mcuboot.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I17-sysbuild-mcuboot.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I17-sysbuild-mcuboot
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/` | a program that receives updates (MCUmgr over a UART), tests itself and confirms a new version |
| `station/sysbuild.conf` | adds MCUboot to the build |
| `station/VERSION` | the version MCUboot and the program see |
| `station/boards/` | the serial port for updates, for each board |
| `experiments/self_test_fails.c` | the broken version's `self_test.c` |
| `emulator.py` | an emulated ESP32 (Espressif's QEMU) and its serial port, for `capture.sh` |
| `zephyr/` | copies from Zephyr 4.5.0 (Apache 2.0), made by `capture.sh`: the partitions of both boards |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` and `zephyr/` |

| Log | What it is |
|-----|------------|
| `files.log`, `key.log` | the two files of one build; the warning about MCUboot's test key |
| `one.log` | MCUboot starts version 1.0.0 |
| `send-two.log`, `two.log`, `two-again.log` | 2.0.0 sent, started and confirmed; still there after a power cut |
| `send-broken.log`, `broken.log`, `state-broken.log` | 2.0.0 with a failing test: it restarts, and 1.0.0 is back |
| `send-stranger.log`, `stranger.log` | 2.0.0 signed with another key: received, not started |
| `nucleo.log`, `nucleo-swap.log`, `esp-swap.log` | the Nucleo's build; how each board swaps its slots |

To try it on a board:

    west build --sysbuild -b nucleo_f401re station
    west flash
    # change VERSION, build again, then:
    smpmgr --port /dev/ttyACM0 upgrade build/station/zephyr/zephyr.signed.bin

`smpmgr` is a Python package (`pip install smpmgr`), one of the tools
Zephyr's MCUmgr page lists. Close your serial terminal first: only one
program can use the port.

The self test only helps when the new version gets that far. One that hangs
needs a watchdog to restart it; then MCUboot goes back in the same way.

Nothing here was run on a board: the updates ran on the emulated ESP32, with
the real MCUboot. The Nucleo and the ESP32 were built.
