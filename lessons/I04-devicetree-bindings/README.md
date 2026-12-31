# I04: Devicetree bindings and their macros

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
west build -p always -b native_sim lessons/I04-devicetree-bindings/node/app -t run -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I04-devicetree-bindings/node
```

You should see, among other lines:

```text
sensor: outdoor (enum index 1), offset -150, always on, 3 readings
uplink: 24.10 C
uplink: -0.65 C
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/I04-devicetree-bindings/node/app -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I04-devicetree-bindings/node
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/I04-devicetree-bindings/node/app -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I04-devicetree-bindings/node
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
[I04-devicetree-bindings.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I04-devicetree-bindings.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I04-devicetree-bindings
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

`node/` is the node repository of lesson I03, with a binding for the node's
sensor:

| Path | What it is |
|------|------------|
| `node/zephyr/module.yml` | as in lesson I02, plus `settings: dts_root: .`, so the build looks for bindings in the module's `dts/bindings` |
| `node/dts/bindings/sensor/westwind,node-sensor.yaml` | the binding: a description, `compatible: "westwind,node-sensor"`, and four properties: `location` (string, `required: true`, `enum` indoor or outdoor), `offset-milli` (int, `default: 0`), `low-power` (boolean), `readings` (array) |
| `node/dts/bindings/vendor-prefixes.txt` | the module's vendor prefix, `westwind`, in the format of Zephyr's own list |
| `node/app/boards/native_sim.overlay` | the node `node_sensor: node-sensor`: outdoor, offset -150, three stand-in readings |
| `node/app/boards/nucleo_f401re.overlay`, `node/app/boards/esp32_devkitc_esp32_procpu.overlay` | the same node with other values (the Nucleo: indoor, low power, no offset, two readings) |
| `node/app/src/main.c` | reads the node with `DT_NODELABEL`, `DT_PROP`, `DT_ENUM_IDX` and `DT_PROP_LEN`, prints its values and sends each reading, plus the offset, through I03's payload and uplink |
| `node/lib/`, `node/include/`, `node/Kconfig`, `node/CMakeLists.txt`, `node/west.yml`, `node/app/prj.conf` | as in lesson I03 |
| `firmware.toml` | the builds `tools/build_lesson.py` checks: the app for native_sim (with the lines it must print), the Nucleo and the ESP32, in the image's own workspace with `-DEXTRA_ZEPHYR_MODULES` |
| `capture.sh` | makes the logs and generated files below, and copies the Zephyr files |

To build it in the node workspace of lesson I02:

```
west build -b native_sim node/app
build/zephyr/zephyr.exe
grep node_sensor build/zephyr/include/generated/zephyr/devicetree_generated.h
```

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (Zephyr tag v4.5.0, Apache 2.0),
copied by `capture.sh` from the image:

- `doc/build/dts/dt-vs-kconfig.rst`: "devicetree mainly deals with
  hardware, and Kconfig with software".
- `doc/build/dts/bindings-intro.rst`: where the build looks for bindings
  (`dts/bindings` in Zephyr, the app, the board, shields, `DTS_ROOT`, and
  "any module that defines a `dts_root` in its build settings").
- `doc/build/dts/bindings-syntax.rst`: `required`, `type`, `default`,
  `enum`.
- `doc/build/dts/macros.bnf`: the grammar of the generated macro names
  (`DT_N`, the path, `_P_` and the property).
- `doc/develop/modules.rst`: the module's build settings, `dts_root`.
- `dts/bindings/vendor-prefixes.txt`: Zephyr's vendor list and its format.

## Made by real runs

`capture.sh` (in the Docker image, as a user whose home is
`build/i04-capture/`, in the node workspace made as in lesson I02, offline),
into `logs/`:

| File | What it holds |
|------|---------------|
| `init.log`, `update.log` | `west init -l node`, `west update` (from the image's clones) |
| `sim.log`, `sim.run.txt` | the app for native_sim and its run ("sensor: outdoor (enum index 1), offset -150, always on, 3 readings", "uplink: 24.10 C") |
| `f401.log`, `esp32.log` | the Nucleo and the ESP32, each with its overlay |
| `novendor.log` | the module without `vendor-prefixes.txt`: "node '/node-sensor' compatible 'westwind,node-sensor' has unknown vendor prefix 'westwind'" (a warning; the build goes on) |
| `norequired.diff`, `norequired.log` | the overlay without `location`: "devicetree error: 'location' is marked as required in 'properties:' in '.../westwind,node-sensor.yaml', but does not appear in <Node /node-sensor ...>" |
| `enum.diff`, `enum.log` | `location = "attic"`: "value of property 'location' ... ('attic') is not in 'enum' list in ... (['indoor', 'outdoor'])" |
| `typo.diff`, `typo.log` | the compatible misspelled (`westwind,node-sensr`): no devicetree error; the compiler stops at "'DT_N_S_node_sensor_P_readings' undeclared" |
| `nodtsroot.diff`, `nodtsroot.log` | `module.yml` without `settings` and `dts_root`: the same compile error |
| `clean.txt` | the node repository after the experiments: nothing changed |

and into `generated/`: `sim/`, `f401/` and `esp32/node-sensor-macros.txt`
(every line of that build's `devicetree_generated.h` that names the sensor
node or its compatible, with line numbers) and
`sim/zephyr-dts-node.txt` (the node in native_sim's final devicetree,
`zephyr.dts`).
