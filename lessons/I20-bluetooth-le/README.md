# I20: Bluetooth LE

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, over a simulated radio.** The image has BabbleSim: the station, the program that plays the
phone and the radio are three programs. Build the first two:

```bash
west build -p always -b nrf52_bsim -d build/station lessons/I20-bluetooth-le/station
west build -p always -b nrf52_bsim -d build/phone lessons/I20-bluetooth-le/phone
```

The radio writes a folder beside its own, so run it in a copy. It stops after 40 simulated seconds, which take
a moment:

```bash
mkdir -p /tmp/bsim/results/roof && cp -r $BSIM_OUT_PATH/bin $BSIM_OUT_PATH/lib /tmp/bsim/
cd /tmp/bsim/bin
export USER=you
/work/build/station/zephyr/zephyr.exe -s=roof -d=0 &
/work/build/phone/zephyr/zephyr.exe -s=roof -d=1 &
./bs_2G4_phy_v1 -s=roof -D=2 -sim_length=40e6
cd /work
```

You should see, among other lines:

```text
found: roof station
read: 21.50
notified: 21.60
written: 0
```

**For the ESP32-DevKitC**

```bash
west build -p always -b esp32_devkitc/esp32/procpu lessons/I20-bluetooth-le/station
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
[I20-bluetooth-le.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I20-bluetooth-le.zip)
has the finished program for the ESP32-DevKitC, and a text that says how to
put it on the board ([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I20-bluetooth-le
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/` | the station as a Bluetooth LE peripheral: one service with the temperature (read, notify) and the interval (read, write) |
| `station/src/roof.h` | the UUIDs, for both programs |
| `phone/` | plays the phone in the simulator: finds, connects, reads, subscribes, writes, leaves, comes back |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `good-station.log`, `good-phone.log` | both sides of one run, with the simulated time in seconds |
| `once-station.log`, `once-phone.log` | the same with a station without its `.recycled` line: found only once |
| `esp.log` | the ESP32's memory |

To try it over the simulated radio, get BabbleSim once
(`west config manifest.group-filter -- +babblesim`, `west update`, `make
everything` in `tools/bsim`; Zephyr's page for the board nrf52_bsim), then:

    west build -b nrf52_bsim -d build/station station
    west build -b nrf52_bsim -d build/phone phone
    # in $BSIM_OUT_PATH/bin, each in its own terminal:
    .../build/station/zephyr/zephyr.exe -s=roof -d=0
    .../build/phone/zephyr/zephyr.exe -s=roof -d=1
    ./bs_2G4_phy_v1 -s=roof -D=2 -sim_length=40e6

On the ESP32 (the blobs from B03 are needed):

    west build -b esp32_devkitc/esp32/procpu station
    west flash

and an app such as nRF Connect on the phone. The temperature is in hundredths
of a degree, low byte first, as the standard value 0x2A6E says.

Anybody in range can connect and write: there is no pairing here. Zephyr has
it with `CONFIG_BT_SMP` and the `_ENCRYPT` and `_AUTHEN` permissions.

The simulator's runs use Zephyr's own Bluetooth host and controller on both
sides. The ESP32's program was built, not run on a board; there, Espressif's
controller does the radio part.
