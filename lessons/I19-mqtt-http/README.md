# I19: MQTT and HTTP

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
docker exec -it roof bash lessons/I19-mqtt-http/pc/network.sh
```

Back in the container: the broker, and somebody who listens to every topic. The station runs in the background
here, for 30 seconds, so that you can ask for its web page:

```bash
mosquitto -c lessons/I19-mqtt-http/pc/broker.conf > /tmp/broker.txt 2>&1 &
sleep 1
mosquitto_sub -h 192.0.2.1 -t 'roof/#' -v &
west build -p always -b native_sim lessons/I19-mqtt-http/station
build/zephyr/zephyr.exe -rt -stop_at=30 &
sleep 20
curl -s -m 5 http://192.0.2.62/temperature
wait %3
```

You should see, among other lines:

```text
my address is 192.0.2.62
connected to the broker
roof/status online
roof/temperature 21.
{"temperature": 
```

If your station prints another address, use that one with `curl`.

The options in the first line let the container make the network card, and give it a name for the second terminal.
The card is in the container only: your computer's network stays as it is.

**For the ESP32-DevKitC**

```bash
west build -p always -b esp32_devkitc/esp32/procpu lessons/I19-mqtt-http/station -- -DEXTRA_CONF_FILE=wifi.conf.example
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
esptool --port COM3 write-flash 0x1000 build/zephyr/zephyr.bin
```

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I19-mqtt-http
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/src/main.c` | waits for the network (as in I18), starts the web server, publishes; connects again after an error |
| `station/src/publish.c` | MQTT: connect with a last will, publish every five seconds |
| `station/src/web.c`, `station/sections-rom.ld` | the web page `/temperature` |
| `station/boards/`, `station/wifi.conf.example` | as in I18 |
| `pc/network.sh` | the PC's side for native_sim, as in I18 |
| `pc/broker.conf` | the broker's settings: open to everybody in the network |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `station.log` | the station: its address, connected |
| `events.log` | what `mosquitto_sub -t 'roof/#' -v` got, with the seconds; the last line is the last will |
| `will-seconds.log` | how long the broker waited after the station stopped |
| `page.log`, `other.log` | curl's answer from the page; the status of a page that does not exist |
| `broker-gone.log` | the broker is stopped and started again |
| `few.log`, `few-curl.log` | the same program with Zephyr's default of 4 connections |
| `esp.log` | the ESP32's memory |

To try it in the simulator, on Linux (packages iproute2, dnsmasq-base,
mosquitto, mosquitto-clients, curl), each in its own terminal:

    sudo bash pc/network.sh
    mosquitto -c pc/broker.conf
    mosquitto_sub -h 192.0.2.1 -t 'roof/#' -v
    west build -b native_sim station && ./build/zephyr/zephyr.exe -rt
    curl http://ADDRESS/temperature        # the address the station prints

On the ESP32, see I18's README: your Wi-Fi in `wifi.conf`, your PC's address
as `BROKER` in `src/publish.c`, and in `pc/broker.conf` the PC's address, too.

Nothing here is encrypted, and nobody needs a password: anybody in the
network can read and write every topic. For a product, use TLS
(`CONFIG_MQTT_LIB_TLS`) and a user name.

The station can also fetch pages from others: `CONFIG_HTTP_CLIENT`, with
Zephyr's sample `samples/net/sockets/http_client`.

The temperature is made up (`temperature()` in main.c). The simulator's runs
are real; the ESP32's program was built, not run on a board.
