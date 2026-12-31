# I22: Project: a connected sensor node

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work --name roof --cap-add NET_ADMIN --device /dev/net/tun westwind
```

This lesson needs a few more options than the others: they are in that line.

**On your computer, in the simulator.** The container plays the PC. In a second terminal on your computer, start
the PC's side of the network, a virtual network card that gives addresses and names (as root in the container,
like `sudo` in the video):

```bash
docker exec -it roof bash lessons/I22-sensor-node/pc/network.sh
```

Back in the container: the broker, and somebody who listens to every topic. The node runs in the background here,
for 40 seconds; after 20 it is told to measure every two seconds:

```bash
mosquitto -c lessons/I22-sensor-node/pc/broker.conf > /tmp/broker.txt 2>&1 &
sleep 1
mosquitto_sub -h 192.0.2.1 -t 'roof/#' -v &
west build -p always -b native_sim lessons/I22-sensor-node/node -- -DEXTRA_CONF_FILE=network.conf
build/zephyr/zephyr.exe -rt -flash=build/node.flash -stop_at=40 &
sleep 20
mosquitto_pub -h 192.0.2.1 -t roof/interval -m 2
wait %3
```

You should see, among other lines:

```text
node 1.0.0, a reading every 5 s
broker: 0
roof/temperature 21.5
interval 2: saved
```

Start it again with the same `-flash=build/node.flash` and it remembers the two seconds.

The options in the first line let the container make the network card, and give it a name for the second terminal.
The card is in the container only: your computer's network stays as it is.

The node's tests, with Twister:

```bash
west twister -T lessons/I22-sensor-node/node/tests -p native_sim -O /tmp/twister
```

You should see, among other lines:

```text
1 of 1 executed test configurations passed
```

**For the ESP32-DevKitC**

```bash
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu lessons/I22-sensor-node/node -- '-DEXTRA_CONF_FILE=network.conf;update.conf;wifi.conf.example'
```

For your own Wi-Fi: copy `wifi.conf.example` to `wifi.conf` beside it, write
the name and the password into the copy, and name the copy in the command.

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
esptool --port COM3 write-flash 0x1000 build/mcuboot/zephyr/zephyr.bin 0x20000 build/node/zephyr/zephyr.signed.bin
```

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I22-sensor-node
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `node/src/node.h` | what the parts share: the channel `readings`, the interval |
| `node/src/sensor.c` | reads the sensor with I13's driver and publishes |
| `node/src/interval.c` | the seconds between two readings, checked and kept in flash |
| `node/src/network.c`, `node/src/uplink.c` | the network (I18) and the broker (I19) |
| `node/src/main.c` | prints the readings, and decides if a new version is good |
| `node/network.conf`, `node/update.conf`, `node/sysbuild.conf` | what the network and the updates (I17) need |
| `node/tests/` | the node's parts with Ztest (I15) |
| `experiments/sensor_bug.c` | the mistake of the version that goes back |
| `pc/network.sh`, `pc/broker.conf` | the PC's side, as in I19 |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

The driver comes from I13's module (`../I13-out-of-tree-driver/thermo`).

| Log | What it is |
|-----|------------|
| `first.log`, `second.log` | the node in the simulator, and its second start |
| `events.log` | what `mosquitto_sub -t 'roof/#' -v` got |
| `tests.log` | the tests' result |
| `one.log`, `send-two.log`, `two.log` | an emulated ESP32 updated to 2.0.0 |
| `send-broken.log`, `broken.log` | the version with the mistake, and the way back |
| `esp.log` | the ESP32's memory with everything in it |

To try it in the simulator, on Linux (packages iproute2, dnsmasq-base,
mosquitto, mosquitto-clients), each in its own terminal:

    sudo bash pc/network.sh
    mosquitto -c pc/broker.conf
    mosquitto_sub -h 192.0.2.1 -t 'roof/#' -v
    west build -b native_sim node -- -DEXTRA_CONF_FILE=network.conf
    ./build/zephyr/zephyr.exe -rt
    mosquitto_pub -h 192.0.2.1 -t roof/interval -m 2

On the ESP32: your Wi-Fi in `node/wifi.conf` (copy `wifi.conf.example`; Git
ignores it), your PC's address as `BROKER` in `src/uplink.c` and in
`pc/broker.conf`, and a sensor I13's driver knows. Nothing is encrypted and
nobody needs a password: for your own network only.

The emulated sensor always says 21.5. The simulator's and the emulator's runs
are real; the ESP32's program was built, not run on a board.
