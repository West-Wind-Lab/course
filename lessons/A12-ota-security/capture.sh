#!/bin/bash
# Make the real output lesson A12 shows, in the Docker image:
#
#   bash lessons/A12-ota-security/capture.sh
#
# Offline, in the image's own workspace. Makes our server's certificate
# (station/server.pem; its secret key stays in the container and goes away
# with it) and a signed file to download, then runs the station for native_sim
# against pc/serve.py: over http and https with pc/listen.py in between, with
# a cut in the middle, and with another server. Keeps a password in the flash
# with and without secure storage, and looks for it there. The ESP32 versions
# are built, not run. Logs are the output without the terminal colour codes.
set -euo pipefail
cd "$(dirname "$0")/../.."             # the top of the repository
code=lessons/A12-ota-security
rm -rf "$code/logs" && mkdir -p "$code/logs"

docker run --rm --init -i --network none \
  --user "$(id -u):$(id -g)" --volume "$PWD":/work \
  --env HOME=/tmp \
  westwind bash -s <<'INSIDE'
set -uo pipefail
cd /opt/zephyrproject
code=/work/lessons/A12-ota-security
logs=$code/logs
plain() { sed 's/\x1b\[[0-9;]*[mK]//g; s/\r$//'; }
must() {  # must NAME BOARD APP [OPTION...]: /tmp/NAME, /tmp/NAME.log
  local name=$1 board=$2 app=$3
  shift 3
  west build -b "$board" -d "/tmp/$name" "$app" -- "$@" < /dev/null 2>&1 \
    | plain > "/tmp/$name.log" || { tail -n 20 "/tmp/$name.log"; echo "$name: the build failed"; exit 1; }
  if grep -q "got the value 'n'" "/tmp/$name.log"; then
    grep -A2 "got the value 'n'" "/tmp/$name.log"; echo "$name: a setting was dropped"; exit 1
  fi
}
has() { grep -q -- "$2" "$logs/$1.log" || { echo "$1: no '$2'"; cat "$logs/$1.log"; exit 1; }; }
hasnot() { if grep -q -- "$2" "$logs/$1.log"; then echo "$1: '$2'"; exit 1; fi; }
certificate() {  # certificate NAME: /tmp/keys/NAME.pem and its secret NAME.key
  openssl req -x509 -newkey rsa:2048 -nodes -keyout "/tmp/keys/$1.key" -out "/tmp/keys/$1.pem" \
    -days 3650 -subj "/CN=station updates" -addext "subjectAltName=IP:127.0.0.1,IP:192.0.2.1" \
    2> /dev/null || exit 1
}

mkdir -p /tmp/keys /tmp/www
certificate ours
certificate other
cp /tmp/keys/ours.pem "$code/station/server.pem" || exit 1

# the file on the server: A11's station, version 2.0.0, signed (test key)
cp -r /work/lessons/A11-mcuboot-production/station /tmp/two || exit 1
sed -i 's/^VERSION_MAJOR = 1/VERSION_MAJOR = 2/' /tmp/two/VERSION || exit 1
west build --sysbuild -b esp32_devkitc/esp32/procpu -d /tmp/file /tmp/two < /dev/null > /tmp/file.log 2>&1 \
  || { tail -n 20 /tmp/file.log; exit 1; }
cp /tmp/file/two/zephyr/zephyr.signed.bin /tmp/www/station.bin || exit 1
stat -c %s /tmp/www/station.bin > "$logs/size.log"

must http native_sim "$code/station" '-DCONFIG_APP_URL="http://127.0.0.1:8000/station.bin"'
must https native_sim "$code/station" '-DCONFIG_APP_URL="https://127.0.0.1:8443/station.bin"'
must other native_sim "$code/station" '-DCONFIG_APP_URL="https://127.0.0.1:8444/station.bin"'
python3 "$code/pc/serve.py" /tmp/www 9000 > /tmp/server.log &
python3 "$code/pc/serve.py" /tmp/www 9443 /tmp/keys/ours.pem /tmp/keys/ours.key > /dev/null &
python3 "$code/pc/serve.py" /tmp/www 8444 /tmp/keys/other.pem /tmp/keys/other.key > /dev/null 2>&1 &
python3 "$code/pc/listen.py" 8000 9000 /tmp/heard-http &
python3 "$code/pc/listen.py" 8443 9443 /tmp/heard-https &
sleep 4

run() {  # run NAME LOG SECONDS: the flash is /tmp/LOG.flash
  "/tmp/$1/zephyr/zephyr.exe" -rt "--flash=/tmp/$2.flash" "-stop_at=$3" < /dev/null 2>&1 | plain > "$logs/$2.log"
}
run http http 8
cp /tmp/heard-http "$logs/heard-http.log"
run https https 8
head -c 256 /tmp/heard-https > "$logs/heard-https.bin"
run other other 8
: > /tmp/server.log
run http cut 1.3
cp "$logs/cut.log" /tmp/cut-1.log
run http cut 8
mv "$logs/cut.log" "$logs/cut-2.log"
mv /tmp/cut-1.log "$logs/cut-1.log"
tr -d '\0' < /tmp/server.log > "$logs/server.log"  # emptied while the server writes to it

has http "100%"; has http "in slot 1"; has https "in slot 1"; has cut-2 "in slot 1"
has other "no update"; hasnot other "%$"; hasnot cut-1 "100%"
has heard-http "roof-1234"
if grep -aq "roof-1234" /tmp/heard-https; then echo "the password was heard over https"; exit 1; fi
size=$(cat "$logs/size.log")
for one in http cut; do  # the slot holds the file, byte for byte
  cmp -n "$size" -i $((0x75000)):0 "/tmp/$one.flash" /tmp/www/station.bin \
    || { echo "$one: another file in slot 1"; exit 1; }
done

must keep native_sim "$code/secret"
must keep-secure native_sim "$code/secret" -DEXTRA_CONF_FILE=secure.conf
for one in keep keep-secure; do
  run "$one" "$one" 1
  has "$one" "the password is roof-1234"
  tail -c +$((0xfc000 + 1)) "/tmp/$one.flash" | head -c 64 > "$logs/$one.bin"
  strings -n 5 "/tmp/$one.flash" > "$logs/$one-strings.log"
done
has keep-strings "roof-1234"; hasnot keep-secure-strings "roof-1234"; has keep-secure "insecure"
grep "ITS_TRANSFORM_AEAD_KEY_PROVIDER.*=y" /tmp/keep-secure/zephyr/.config > "$logs/key.log" || exit 1

west build --sysbuild -b esp32_devkitc/esp32/procpu -d /tmp/esp "$code/station" -- \
  -Dstation_EXTRA_CONF_FILE=wifi.conf.example < /dev/null 2>&1 | plain > /tmp/esp.log \
  || { tail -n 20 /tmp/esp.log; echo "esp: the build failed"; exit 1; }
grep -A7 "mcuboot_hdr" /tmp/esp.log > "$logs/esp.log" || exit 1
west build --sysbuild -b esp32_devkitc/esp32/procpu -d /tmp/phone /tmp/two -- \
  "-Dtwo_EXTRA_CONF_FILE=$code/phone/bluetooth.conf" < /dev/null 2>&1 | plain > /tmp/phone.log \
  || { tail -n 20 /tmp/phone.log; echo "phone: the build failed"; exit 1; }
grep -q "^CONFIG_MCUMGR_TRANSPORT_BT_PERM_RW_AUTHEN=y" /tmp/phone/two/zephyr/.config || exit 1
must esp-secret esp32_devkitc/esp32/procpu "$code/secret" -DEXTRA_CONF_FILE=secure.conf
echo "downloaded, cut, listened, refused, hidden; the ESP32 built"
INSIDE
echo "capture: done"
