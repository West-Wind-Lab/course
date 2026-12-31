# I16: Storing data

What is on screen in the video is what is here.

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
west build -p always -b native_sim lessons/I16-storing-data/station
build/zephyr/zephyr.exe --flash_in_ram
```

You should see, among other lines:

```text
saved -300: ok
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/I16-storing-data/station
```

On Linux, plug the board in, start the container with its port, and build in it as above:

```sh
docker run -it --rm -v .:/work --device /dev/bus/usb westwind
```

Then, in the container, put the program on the board:

```sh
west flash -r openocd
```

On Windows and Mac, build as above, then flash `build/zephyr/zephyr.hex` from
your own system with STM32CubeProgrammer ([Put a program on a
board](../../README.md#put-a-program-on-a-board) says more).

**For the ESP32-DevKitC**

```bash
west build -p always -b esp32_devkitc/esp32/procpu lessons/I16-storing-data/station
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
[I16-storing-data.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I16-storing-data.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I16-storing-data
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/` | keeps a sensor's correction with settings, on ZMS |
| `station/boards/nucleo_f401re.overlay` | a 256 KB storage partition in the Nucleo's last two blocks, in place of the second image and the scratch area (a bootloader with updates needs those back) |
| `experiments/none.conf`, `nvs.conf` | the same app without a storage system, and with NVS |
| `experiments/big_blocks.overlay` | `native_sim` with the Nucleo's last two blocks, 128 KB each |
| `experiments/wear/` | saves 10,000 times and counts the simulated flash's erases |
| `zephyr/` | copies from Zephyr 4.5.0 (Apache 2.0), made by `capture.sh`: the Nucleo's devicetree, the chip's block sizes, its longest erase time |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` and `zephyr/` |

| Log | What it is |
|-----|------------|
| `none-1.log`, `none-2.log` | no storage system: the save fails, twice |
| `nvs-1.log`, `nvs-2.log` | NVS: saved, then loaded by the next run |
| `big-nvs.log` | NVS with 128 KB blocks: error -33 (`EDOM`) |
| `big-zms-1.log`, `big-zms-2.log` | ZMS with the same blocks: works |
| `wear.log`, `wear-once.log` | erases for 10,000 saves on four 4 KB blocks, without and with `CONFIG_ZMS_NO_DOUBLE_WRITE` |
| `nopart.log`, `nucleo.log` | the Nucleo's build without the overlay (its error) and with it |

"About ten thousand erases" is the usual minimum in the data sheets of
STM32F4 chips. "Four months": 10,000 saves cost 10 erases for each of the
four blocks, so 10,000 erases a block take ten million saves, or 116 days
at one a second.

Nothing here was run on a board: the big blocks were tried on `native_sim`.
