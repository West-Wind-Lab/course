# I18: Networking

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
docker exec -it roof bash lessons/I18-networking/pc/network.sh
```

Back in the container, `nc` receives what the station sends (`d`: it leaves the keyboard to you):

```bash
nc -lkd 4242 &
west build -p always -b native_sim lessons/I18-networking/station
build/zephyr/zephyr.exe -rt -stop_at=20
```

You should see, among other lines:

```text
my address is 192.0.2.
sent
temperature 21.5
```

The station runs for 20 seconds here; without `-stop_at=20` it runs until `Ctrl+C`. The second terminal shows
the address it got and the name it asked for.

The options in the first line let the container make the network card, and give it a name for the second terminal.
The card is in the container only: your computer's network stays as it is.

**For the ESP32-DevKitC**

```bash
west build -p always -b esp32_devkitc/esp32/procpu lessons/I18-networking/station -- -DEXTRA_CONF_FILE=wifi.conf.example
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
python3 tools/build_lesson.py lessons/I18-networking
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/` | waits for the network, then sends a line to the PC every ten seconds |
| `station/boards/` | what only the simulator or only the ESP32 needs |
| `station/wifi.conf.example` | the Wi-Fi's name and password: copy it to `wifi.conf` (Git ignores that) |
| `pc/network.sh` | the PC's side for native_sim: a virtual network card, addresses and names |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `station.log` | the station: its address, sent, not sent (nc stopped), sent again |
| `pc.log` | what nc received on the PC |
| `network.log` | dnsmasq: the station's address (DHCP) and the name it asked for (DNS) |
| `esp.log`, `esp-wifi.log` | the ESP32's memory; the Wi-Fi name in its build |

To try it in the simulator, on Linux (packages iproute2, dnsmasq-base,
netcat-openbsd), with three terminals:

    sudo bash pc/network.sh
    nc -lk 4242
    west build -b native_sim station && ./build/zephyr/zephyr.exe -rt

A firewall on the PC can block the station's questions: allow the card
`zeth`.

On the ESP32:

    cp station/wifi.conf.example station/wifi.conf    # your network in it
    # in src/main.c, SERVER is your PC's address, like "192.168.1.20"
    west build -b esp32_devkitc/esp32/procpu station -- -DEXTRA_CONF_FILE=wifi.conf
    west flash

The Wi-Fi driver needs Espressif's blobs (`west blobs fetch hal_espressif`,
lesson B03). The password is stored in the program as plain text: whoever has
the board can read it from the flash. The connection is not encrypted either.

The simulator's runs are real, in a container with a network of its own. The
ESP32's program was built, not run on a board.
