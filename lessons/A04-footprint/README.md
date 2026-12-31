# A04: Footprint

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer.** The size of the station for the NUCLEO-F401RE, as it is and after the diet; the tables are
at the end of each build. `rom_report` lists what takes the flash:

```bash
west build -p always -b nucleo_f401re lessons/A04-footprint/station
west build -t rom_report
west build -p always -b nucleo_f401re lessons/A04-footprint/station -- '-DEXTRA_CONF_FILE=sensors.conf;shell.conf;lto.conf;ram.conf'
```

Then the small station, on an emulated Cortex-M3:

```bash
west build -p always -b mps2/an385 lessons/A04-footprint/station -- '-DEXTRA_CONF_FILE=shell.conf;lto.conf;ram.conf'
timeout 5 west build -t run < /dev/null
```

You should see, among other lines:

```text
FLASH:       72204 B       128 KB     55.09%
FLASH:       40044 B       128 KB     30.55%
wind: 4.1 m/s
```

**On the NUCLEO-F401RE** the station is made for a board with MCUboot (lesson I17): it lies above it in the flash, and
alone it would not start. `--sysbuild` below builds both.

**For the NUCLEO-F401RE**

```bash
west build -p always --sysbuild -b nucleo_f401re lessons/A04-footprint/station -- -DSB_CONFIG_BOOTLOADER_MCUBOOT=y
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/A04-footprint/station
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
[A04-footprint.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A04-footprint.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/A04-footprint
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/` | a small wind station: a shell command, a log, 1000 values |
| `station/debug.conf` | the two debug lines that make it too big |
| `station/sensors.conf`, `shell.conf`, `lto.conf`, `ram.conf` | one saving each |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `0-debug.log` | the linker's error, Nucleo, with debug.conf |
| `1-release.log` ... `5-ram.log` | the memory table of each step, each on top of the ones before |
| `rom.log`, `ram.log` | `west build -t rom_report` and `ram_report` of step 1 |
| `esp32.log`, `esp32-small.log` | the ESP32's memory table before and after |
| `run.log` | the small station on the emulated Arm board (shell prompts removed) |

To try it:

    west build -b nucleo_f401re station -- -DEXTRA_CONF_FILE="sensors.conf;shell.conf;lto.conf;ram.conf"
    west build -t rom_report

The Nucleo and ESP32 programs were built and measured, not run. A debug build
without optimization also needs bigger stacks.
