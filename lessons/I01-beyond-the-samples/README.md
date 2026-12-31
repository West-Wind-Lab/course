# I01: Beyond the samples

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, in the simulator** (`Ctrl+C` stops a program)

```bash
west build -p always -b native_sim lessons/I01-beyond-the-samples/node
build/zephyr/zephyr.exe --flash_in_ram
```

You should see, among other lines:

```text
node: boot 1
logger: reading 1: 24.00 C
uplink: would publish node/temperature 24.00
logger: reading 2: 24.25 C
```

```bash
west build -p always -b native_sim lessons/I01-beyond-the-samples/node/tests/payload -t run
```

You should see, among other lines:

```text
SUITE PASS - 100.00% [payload]: pass = 3, fail = 0
```

**MCUboot, too.** The video only draws it, but the image can build it. This is Zephyr's `hello_world` with the
bootloader in front of it, for the Nucleo:

```bash
west build -p always -b nucleo_f401re --sysbuild $ZEPHYR_BASE/samples/hello_world -- -DSB_CONFIG_BOOTLOADER_MCUBOOT=y
ls build/mcuboot/zephyr/zephyr.hex build/hello_world/zephyr/zephyr.signed.hex
```

You should see, among other lines:

```text
build/hello_world/zephyr/zephyr.signed.hex
build/mcuboot/zephyr/zephyr.hex
```

**For the ESP32-DevKitC**

```bash
west build -p always -b esp32_devkitc/esp32/procpu lessons/I01-beyond-the-samples/node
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
esptool --port COM3 write-flash 0x1000 build/zephyr/zephyr.bin
```

**Without building anything:**
[I01-beyond-the-samples.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I01-beyond-the-samples.zip)
has the finished program for the ESP32-DevKitC, and a text that says how to
put it on the board ([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I01-beyond-the-samples
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

The I22 node in miniature, `node/`: what the series project does with a
real sensor, Wi-Fi and MQTT, done here with a table and log lines, so it
runs on native_sim.

| Path | What it is |
|------|------------|
| `node/src/node.h` | `struct reading` (its number and the temperature in thousandths of a degree) and the channel it travels on, `reading_chan` |
| `node/src/main.c` | the channel (`ZBUS_CHAN_DEFINE`: the message type, no validator, no user data, the observers `logger` and `uplink`, a first message of zeros); a boot counter kept with the settings subsystem: `settings_load()` hands the saved `node/boots` to `boots_set()`, `main()` adds one, saves it with `settings_save_one()` and logs "boot N" |
| `node/src/source.c` | the publisher (priority 5): a periodic `k_timer` of `CONFIG_NODE_PERIOD_MS` (1000), and on each expiry the next value of a table, published with `zbus_chan_pub()`. In I22 a driver of your own (I13) reads a real sensor instead |
| `node/src/logger.c` | a listener (`ZBUS_LISTENER_DEFINE`): zbus calls `on_reading()` in the publisher's thread, inside `zbus_chan_pub()`; it logs the reading |
| `node/src/uplink.c` | a subscriber (`ZBUS_SUBSCRIBER_DEFINE`, a queue of 4 notices) with its own thread (priority 6): `zbus_sub_wait()`, then `zbus_chan_read()`; it logs what it would publish. In I22 it sends the reading over MQTT (I19) |
| `node/src/payload.c`, `payload.h` | `payload()`: a reading as text, "24.50" for 24500, two decimals cut rather than rounded, a minus sign below zero |
| `node/tests/payload/` | a Ztest suite for `payload()` (`src/main.c`: whole degrees, below zero, cut not rounded), built for native_sim; `PAYLOAD_C` picks the file under test; `testcase.yaml` for Twister (I15) |
| `node/Kconfig`, `node/prj.conf`, `node/CMakeLists.txt` | the app's option `NODE_PERIOD_MS`; zbus, logging, the flash map, NVS and the settings subsystem on NVS |
| `experiments/naive_payload.c` | the first try at `payload()`: `milli / 1000` is 0 between 0 and -1 degree, and 0 has no sign, so -500 prints as "0.50"; the test catches it |
| `firmware.toml` | the builds `tools/build_lesson.py` checks, with the lines the native_sim runs must print |
| `capture.sh` | makes the logs and generated files below, and copies the Zephyr files |

To try it on native_sim (in the container, from this lesson's folder):

```
west build -b native_sim node
build/zephyr/zephyr.exe --stop_at=4.5     # boot 1
build/zephyr/zephyr.exe --stop_at=2.5     # boot 2: flash.bin kept the counter
west build -b native_sim node/tests/payload -d build-test
build-test/zephyr/zephyr.exe
```

native_sim keeps its flash in a file, `flash.bin` in the current folder
unless `--flash=<path>` says otherwise (`zephyr.exe --help`), so a setting
survives the program's restart as it survives a board's reset;
`--flash_in_ram` starts from an erased flash every time (`firmware.toml`
uses it, so its check always sees "boot 1").

On the ESP32: `west build -b esp32_devkitc/esp32/procpu node`, then
`west flash`; its partition table has a storage partition, which the
settings subsystem keeps its data in. The Nucleo's has none (mcuboot,
image-0, image-1, image-scratch), so the node is not built for it; I16
adds one.

## MCUboot

The video draws sysbuild and MCUboot, and does not build them: the workspace it was made with had only
the modules the beginner series needed. `logs/mcuboot_f401.log` is the attempt (`west build -b nucleo_f401re
--sysbuild zephyr/samples/hello_world -- -DSB_CONFIG_BOOTLOADER_MCUBOOT=y`): MCUboot's Kconfig selects
`MBEDTLS`, whose dependency was not there, and the build stops with "Aborting due to Kconfig warnings". The
image has these modules now, and the same command builds: see "Run it with Docker" above. MCUboot itself is
lesson I17.

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (Zephyr tag v4.5.0, Apache 2.0),
copied by `capture.sh` from the image:

- `include/zephyr/zbus/zbus.h` ("The observer can be notified
  synchronously or asynchronously and it is called listener and subscriber
  respectively"), `doc/services/zbus/index.rst` ("The VDED execution always
  happens in the publisher's context").
- `doc/build/sysbuild/index.rst` ("Sysbuild supports MCUboot natively").
- `boards/espressif/common/system-requirements.rst` (the ESP32's RF blobs).
- `include/zephyr/settings/settings.h` (`settings_load()`,
  `settings_save_one()`, `SETTINGS_STATIC_HANDLER_DEFINE`).
- `boards/st/nucleo_f401re/nucleo_f401re.dts` (the Nucleo's partitions).

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from
`/opt/zephyrproject`, with the app mounted as `node`, `experiments/` as
`/opt/zephyrproject/experiments` and the build folder as
`/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. Logs are the output with the terminal colour codes
removed, nothing else changed: `logs/sim.log`, `esp32.log`, `test.log`,
`naive.log`, `mcuboot_f401.log`; `sim.help.txt` (`zephyr.exe --help`);
`sim1.run.txt` and `sim2.run.txt` (two runs of the node on one flash file,
4.5 and 2.5 simulated seconds, the first on a fresh file); `test.run.txt`
and `naive.run.txt` (the payload test with the finished and the naive
`payload()`).

- `generated/*/config-node.txt` are the app's, zbus's, the settings
  subsystem's and the board target's lines of each build's `.config`, as
  `grep -n` prints them.
- `generated/*/zephyr.dts` are the final devicetrees.

To make them again: `bash lessons/I01-beyond-the-samples/capture.sh` from the
repository root.
