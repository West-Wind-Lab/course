# A12: Over-the-air updates and security

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, in the simulator.** The container is the station and the server. First the certificate of
the server, and the file it offers: version 2.0.0 of lesson A11's station, signed:

```bash
mkdir -p build/www build/update && cp -r lessons/A11-mcuboot-production/station build/update/
sed -i 's/^VERSION_MAJOR = 1/VERSION_MAJOR = 2/' build/update/station/VERSION
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu -d build/file build/update/station
cp build/file/station/zephyr/zephyr.signed.bin build/www/station.bin
openssl req -x509 -newkey rsa:2048 -nodes -keyout ~/ours.key -out lessons/A12-ota-security/station/server.pem -days 3650 -subj "/CN=station updates" -addext "subjectAltName=IP:127.0.0.1"
```

Then start the server and the station, which fetches the file over https into its second slot:

```bash
python3 lessons/A12-ota-security/pc/serve.py build/www 8443 lessons/A12-ota-security/station/server.pem ~/ours.key > /tmp/server.txt 2>&1 &
west build -p always -b native_sim -d build/station lessons/A12-ota-security/station -- '-DCONFIG_APP_URL="https://127.0.0.1:8443/station.bin"'
build/station/zephyr/zephyr.exe -rt --flash=/tmp/flash.bin -stop_at=12
```

You should see, among other lines:

```text
100%
in slot 1
```

The station trusts one server: the one whose certificate was in `station/server.pem` when you built it. Its
secret key, `~/ours.key`, is in the container and goes away with it.

A password in the flash, in secure storage:

```bash
west build -p always -b native_sim -d build/secret lessons/A12-ota-security/secret -- -DEXTRA_CONF_FILE=secure.conf
build/secret/zephyr/zephyr.exe --flash=/tmp/secret.bin -stop_at=1
```

You should see, among other lines:

```text
the password is roof-1234
```

**For the ESP32-DevKitC**

```bash
west build -p always --sysbuild -b esp32_devkitc/esp32/procpu lessons/A12-ota-security/station -- -Dstation_EXTRA_CONF_FILE=wifi.conf.example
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
esptool --port COM3 write-flash 0x1000 build/mcuboot/zephyr/zephyr.bin 0x20000 build/station/zephyr/zephyr.signed.bin
```

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/A12-ota-security
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/src/update.c` | fetches a new version into the second slot (`fota_http`, new in Zephyr 4.5) |
| `station/src/main.c` | waits for the network, confirms a new version that reaches it |
| `station/server.pem` | our server's certificate, made by `capture.sh`; its secret key is not here |
| `station/boards/`, `station/wifi.conf.example` | the PC's network for the simulator; the ESP32's Wi-Fi, as in I18 |
| `secret/` | a password in the flash: `plain.c` as a setting, `secure.c` in secure storage (`secure.conf`) |
| `phone/bluetooth.conf` | for A11's station: updates from a phone, after a pairing |
| `pc/serve.py` | a small web server: http or https, slow like a weak link, can go on in the middle of a file |
| `pc/listen.py` | the listener between the station and the server |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` and `station/server.pem` |

| Log | What it is |
|-----|------------|
| `http.log`, `https.log` | the two downloads |
| `heard-http.log`, `heard-https.bin` | what the listener wrote down (the first 256 bytes for https) |
| `other.log` | a server with another certificate |
| `cut-1.log`, `cut-2.log`, `server.log` | a power cut, the second start, and what the server was asked for |
| `keep.log`, `keep.bin` | the password as a setting; the first bytes of the storage partition |
| `keep-secure.log`, `keep-secure.bin`, `key.log` | the same in secure storage; where its key comes from |
| `esp.log`, `size.log` | the ESP32's memory; the size of the file |

To try it on the PC, make a certificate and serve a folder with your signed
file (`zephyr.signed.bin` from A11, as `station.bin`):

    openssl req -x509 -newkey rsa:2048 -nodes -keyout ours.key -out station/server.pem \
      -days 3650 -subj "/CN=station updates" -addext "subjectAltName=IP:127.0.0.1"
    python3 pc/serve.py www 8443 station/server.pem ours.key
    west build -b native_sim station -- -DCONFIG_APP_URL='"https://127.0.0.1:8443/station.bin"'
    ./build/zephyr/zephyr.exe -rt --flash=flash.bin

**What to change for a product**

- The password is a text in `update.c` to keep the lesson short. Read it from
  secure storage, give every station its own, and let the server check it
  (`serve.py` does not).
- The station fetches the file at every start. Ask the server for the version
  first.
- Certificates end. Without a clock, the station does not check the date.
- Sign with your own key (A11). The certificate protects the way, the
  signature protects the file: you need both.
- The simulator's random numbers are the same after every start. https is not
  safe there.
- Zephyr's default key for secure storage comes from the device's ID, or from
  the number of the entry: it is easy to guess, as its warning says.

**Nothing here was run on a board.** The downloads ran in the simulator, where
no MCUboot runs: `capture.sh` compares the second slot with the file, byte for
byte. The ESP32 versions (Wi-Fi, Bluetooth, secure storage) were built.
