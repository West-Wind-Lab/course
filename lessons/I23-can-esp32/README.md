# I23: CAN on the ESP32

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, in the simulator:** the engine and the dashboard in one program, on a CAN bus of its own. It
runs for four seconds here; without `-stop_at=4` it runs until `Ctrl+C`:

```bash
west build -p always -b native_sim lessons/I23-can-esp32/car
build/zephyr/zephyr.exe -rt -stop_at=4
```

You should see, among other lines:

```text
speed 50.5 km/h
```

**For the ESP32-DevKitC** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b esp32_devkitc/esp32/procpu lessons/I23-can-esp32/car -- -DEXTRA_CONF_FILE=engine.conf
west build -p always -b esp32_devkitc/esp32/procpu lessons/I23-can-esp32/car -- -DEXTRA_CONF_FILE=dashboard.conf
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

The engine is one board and the dashboard another. Flash the first program onto one, then start the container with
the port of the other, usually `--device /dev/ttyUSB1`, and do the same with the second program.

**Without building anything:**
[I23-can-esp32.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I23-can-esp32.zip)
has the finished programs for the ESP32-DevKitC, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I23-can-esp32
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `car/src/car.h` | the IDs and units both sides agree on |
| `car/src/engine.c` | sends speed, turns and temperature, twice a second |
| `car/src/dashboard.c` | the filter, the queue, and what happens in silence |
| `car/src/main.c` | loopback for one board, and the start |
| `car/Kconfig` | which part this board is, the mask, how often it sends |
| `car/engine.conf`, `car/dashboard.conf` | one part per board |
| `car/boards/esp32_devkitc_esp32_procpu.overlay` | the ESP32's CAN controller, on GPIO 5 (TX) and GPIO 4 (RX) |
| `car/linux.overlay` | the simulator on a Linux CAN bus (below) |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `normal.log` | both parts in the simulator |
| `wide.log` | the same with the mask 0x7f0 |
| `quiet.log` | the engine stops after three rounds |
| `engine.log`, `dashboard.log` | the memory of the two ESP32 programs |

In the simulator:

    west build -b native_sim car
    ./build/zephyr/zephyr.exe -rt

On two ESP32 boards, each with a 3.3 V CAN transceiver (for example an
SN65HVD230 module: TX to GPIO 5, RX to GPIO 4, 3V3, GND), CANH to CANH, CANL
to CANL, the grounds joined, and 120 ohm between CANH and CANL at both ends
(many modules have it on board):

    west build -b esp32_devkitc/esp32/procpu car -- -DEXTRA_CONF_FILE=engine.conf
    west build -b esp32_devkitc/esp32/procpu car -- -DEXTRA_CONF_FILE=dashboard.conf

Try it on the table, not on the bus of a real car.

Two simulators on a virtual Linux CAN bus (needs root once; not run for this
lesson):

    sudo modprobe vcan
    sudo ip link add dev vcan0 type vcan
    sudo ip link set vcan0 up
    west build -b native_sim -d build/engine car -- -DEXTRA_CONF_FILE=engine.conf -DEXTRA_DTC_OVERLAY_FILE=linux.overlay
    west build -b native_sim -d build/dashboard car -- -DEXTRA_CONF_FILE=dashboard.conf -DEXTRA_DTC_OVERLAY_FILE=linux.overlay

The simulator's runs are real; the ESP32's programs were built, not run on a
board. In QEMU's ESP32 a board alone on the bus does not hear its own
messages, so it cannot play both parts there.
