# A13: Two cores, AMP on the ESP32

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, on an emulated ESP32:** one program for each core. Build both, put them into one flash file,
and let them run for 16 seconds. Each core has its own serial port, a file here:

```bash
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu/qemu lessons/A13-two-cores/station
cp build/station/zephyr/flash_image.bin build/flash.bin
dd if=build/sensor/zephyr/zephyr.signed.bin of=build/flash.bin bs=4096 seek=$((0x2c0000 / 4096)) conv=notrunc
timeout 16 $ESPRESSIF_QEMU_PATH/qemu-system-xtensa -nographic -machine esp32 -monitor none \
  -drive file=build/flash.bin,if=mtd,format=raw \
  -drive file=build/station/zephyr/qemu_efuse_eco3.bin,if=none,format=raw,id=efuse \
  -global driver=nvram.esp32.efuse,property=drive,value=efuse \
  -serial file:build/station.txt -serial file:build/sensor.txt
cat build/station.txt build/sensor.txt
```

You should see, among other lines:

```text
wind 4:
measured 12
```

**One program on both cores**, on an emulated PC with two cores:

```bash
ZEPHYR_TOOLCHAIN_VARIANT=host west build -p always -b qemu_x86_64 lessons/A13-two-cores/together
ZEPHYR_TOOLCHAIN_VARIANT=host timeout 15 west build -t run < /dev/null
```

You should see, among other lines:

```text
both done after
```

**For the ESP32-DevKitC**

```bash
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu lessons/A13-two-cores/station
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
esptool --port COM3 write-flash 0x1000 build/mcuboot/zephyr/zephyr.bin 0x20000 build/station/zephyr/zephyr.signed.bin 0x2c0000 build/sensor/zephyr/zephyr.signed.bin
```

**Without building anything:**
[A13-two-cores.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A13-two-cores.zip)
has the finished program for the ESP32-DevKitC, and a text that says how to
put it on the board ([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/A13-two-cores
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/` | the program of the main core (PROCPU): listens to the wind, gets busy, can crash |
| `station/sensor/` | the program of the second core (APPCPU): measures (a made-up wind) |
| `station/sysbuild.cmake` | adds the second program to the build |
| `station/shared/wind.h` | what a message looks like, for both |
| `station/shared/awake.h` | one shared word: the sensor is awake |
| `station/shared/patient_mbox.c` | our small mailbox driver that tries again |
| `station/shared/link.dtsi` | the memory both cores see, and the bell between them |
| `station/sensor/last.ld` | eight spare bytes at the end of the data, see below |
| `together/` | the other way, SMP: one program, two threads, on an emulated PC |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `one.log`, `both.log` | the same work with one core and with two |
| `pair-station.log`, `pair-sensor.log` | the two serial ports |
| `early-*.log` | without the waits at the start |
| `crash-*.log` | the station stops with a panic; the sensor goes on |
| `size.log`, `real-build.log` | the build for the real board |

To try it on an ESP32-DevKitC:

    west build --sysbuild -b esp32_devkitc/esp32/procpu station
    west flash

The second core prints on UART1: TX is GPIO 17. Connect it to a second
USB serial adapter (3.3 V, GND to GND).

**Four things that cost us time** (Zephyr 4.5.0, its sample
`zbus/proxy_agent_ipc` has them on this chip)

- The sample's shared memory lies in the second program's data. `link.dtsi`
  puts it elsewhere.
- A signal sent before the other core has registered for it is lost, and it is
  not sent again. The sensor writes "I am awake" into one shared word
  (`awake.h`), the station waits for that, and the sensor gives it 200 ms to
  get ready. A fixed wait on both sides worked at first, and failed when the
  second core started a little later.
- Two signals that come close together: the ESP32's mailbox driver answers
  "busy" when the other core has not taken the first one yet, and the link does
  not try again. Some starts failed. `patient_mbox.c` tries again for up to
  10 ms; after that, twelve starts out of twelve were clean.
- The last eight bytes of the second program's data may not be loaded. That was
  the list of shadow channels. `last.ld` puts eight spare bytes there.

Zephyr's main branch has had fixes for all four since 16 November 2026 (pull
request 125550, "soc: espressif: fix esp32 amp images and mbox doorbells").
On 24 December 2026 they were not in the 4.5 branch. With a Zephyr that has
them, you should not need `awake.h`, `patient_mbox.c`, `last.ld` or the moved
memory; we have not tried that.

**Nothing here was run on a board.** The two programs ran on Espressif's
emulated ESP32, `together` on an emulated PC.
