# I03: Kconfig in depth

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files, menuconfig's menu lines and terminal
lines all come from the files below.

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
west build -p always -b native_sim lessons/I03-kconfig-in-depth/node/app -t run -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I03-kconfig-in-depth/node
```

You should see, among other lines:

```text
node app on native_sim/native, a reading every 100 ms
uplink: 24.25 C
uplink: -0.50 C
```

```bash
west build -p always -b native_sim lessons/I03-kconfig-in-depth/node/app -t run -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I03-kconfig-in-depth/node -DFILE_SUFFIX=debug
```

You should see, among other lines:

```text
<dbg> payload.payload: 24250 -> "24.25 C"
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/I03-kconfig-in-depth/node/app -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I03-kconfig-in-depth/node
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/I03-kconfig-in-depth/node/app -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I03-kconfig-in-depth/node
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
[I03-kconfig-in-depth.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I03-kconfig-in-depth.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I03-kconfig-in-depth
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

`node/` is the node repository of lesson I02, its module grown a menu of
options:

| Path | What it is |
|------|------------|
| `node/west.yml`, `node/zephyr/module.yml` | as in lesson I02: the manifest (Zephyr v4.5.0 and four modules) and the module's description |
| `node/Kconfig` | the module's options in one menu, `menu "Node"`, reading each library's Kconfig file with `rsource` |
| `node/CMakeLists.txt` | the `include/` folder, and each library when its option is on |
| `node/lib/payload/Kconfig` | `menuconfig NODE_PAYLOAD` (a switch with a menu behind it); inside `if NODE_PAYLOAD`: `NODE_PAYLOAD_DECIMALS` (int, range 0 to 3, default 2), the choice `NODE_PAYLOAD_UNIT` (Celsius or Fahrenheit), and a log level from Zephyr's template (`module = NODE_PAYLOAD`, `module-str = payload`, `source "subsys/logging/Kconfig.template.log_config"`) |
| `node/lib/payload/payload.c` | `payload()` with those options: the digits kept after the point, the unit, a `LOG_DBG` of what it made (`LOG_MODULE_REGISTER(payload, CONFIG_NODE_PAYLOAD_LOG_LEVEL)`) |
| `node/lib/uplink/Kconfig` | `NODE_UPLINK` (`depends on ZBUS`) and `NODE_PERIOD_MS` (`default 100 if BOARD_NATIVE_SIM`, then `default 1000`) |
| `node/lib/uplink/uplink.c`, `node/include/node/uplink.h` | `uplink_send()`: publishes a reading's text on the zbus channel `node_uplink_chan` |
| `node/include/node/payload.h` | `payload()`'s header |
| `node/app/` | the application: `prj.conf` (the payload, zbus, the uplink), `prj_debug.conf` (used instead of it with `-DFILE_SUFFIX=debug`: the same, plus logging at debug for the payload), `boards/nucleo_f401re.conf` (a reading every 2000 ms on the Nucleo), `src/main.c` (a listener that prints what goes out, three readings sent with the period between them) |
| `tools/menutext.py` | prints menuconfig's screen text without curses, with Zephyr's own `menuconfig.py` functions: the menu lines on the way to the Node menu and three symbols' information pages |
| `firmware.toml` | the builds `tools/build_lesson.py` checks: the app for native_sim (with the lines it must print), the same with `FILE_SUFFIX=debug`, the Nucleo and the ESP32, in the image's own workspace with `-DEXTRA_ZEPHYR_MODULES` |
| `capture.sh` | makes the logs and generated files below, and copies the Zephyr files |

To build it in the node workspace of lesson I02:

```
west build -b native_sim node/app
build/zephyr/zephyr.exe
west build -b native_sim node/app -d build-debug -- -DFILE_SUFFIX=debug
west build -d build -t traceconfig     # build/zephyr/kconfig-trace.md
west build -t menuconfig               # the Node menu is under Modules
```

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (Zephyr tag v4.5.0, Apache 2.0),
copied by `capture.sh` from the image:

- `doc/build/kconfig/tips.rst`: the `select` pitfalls and recommendations
  ("Avoid selecting symbols with prompts or dependencies. Prefer `depends
  on`.", "Select simple helper symbols without prompts and dependencies
  however much you like.", the exemption for buses like I2C and SPI), and
  `imply`.
- `doc/build/kconfig/extensions.rst` and `doc/build/kconfig/setting.rst`:
  Zephyr's Kconfig extensions (`configdefault`) and how the configuration
  is set (the initial configuration, `Kconfig.defconfig`).
- `doc/develop/application/index.rst`: `FILE_SUFFIX` ("Optional suffix for
  filenames that will be added to Kconfig fragments and devicetree
  overlays"), with its `prj_mouse.conf` example.
- `subsys/logging/Kconfig.template.log_config`: the template behind every
  `CONFIG_<module>_LOG_LEVEL`.
- `subsys/zbus/Kconfig`: `menuconfig ZBUS`, `depends on MULTITHREADING`.

## Made by real runs

`capture.sh` (in the Docker image, as a user whose home is
`build/i03-capture/`, in the node workspace made as in lesson I02, offline),
into `logs/`:

| File | What it holds |
|------|---------------|
| `init.log`, `update.log` | `west init -l node`, `west update` (from the image's clones) |
| `sim.log`, `sim.run.txt`, `sim.trace.log` | the app for native_sim, its run ("node app on native_sim/native, a reading every 100 ms", "uplink: 24.25 C"), its `traceconfig` |
| `f401.log`, `f401.trace.log`, `esp32.log`, `esp32.trace.log` | the Nucleo (prj.conf, then `boards/nucleo_f401re.conf` merged) and the ESP32, with their traces |
| `menuconfig-sim.txt`, `menuconfig-debug.txt` | menuconfig's text for the prj.conf build and the debug build (`tools/menutext.py`) |
| `decimals5.log` | `-DCONFIG_NODE_PAYLOAD_DECIMALS=5`: "was assigned the value '5' but got the value '2'", "user value 5 ... ignored due to being outside the active range ([0, 3]) -- falling back on defaults", "Aborting due to Kconfig warnings" |
| `decimals1.log`, `decimals1.run.txt` | one decimal: "uplink: 24.2 C" |
| `fahrenheit.log`, `fahrenheit.run.txt` | `-DCONFIG_NODE_PAYLOAD_FAHRENHEIT=y`: "uplink: 75.65 F" |
| `debug.log`, `debug.run.txt` | `-DFILE_SUFFIX=debug`: only `prj_debug.conf` merged; the `<dbg>` lines of `payload()` |
| `nozbus.diff`, `nozbus.log` | prj.conf without `CONFIG_ZBUS=y`: the warning "was assigned the value 'y' but got the value 'n'. Check these unsatisfied dependencies: ZBUS (=n)", Kconfig going on, and the compile error in main.c (`CONFIG_NODE_PERIOD_MS` undeclared) |
| `select.diff`, `select.log`, `select.run.txt`, `select.trace.log` | `depends on ZBUS` changed to `select ZBUS`, still without `CONFIG_ZBUS=y`: it builds and runs |
| `select-nothreads.log` | the same for the Nucleo with `-DCONFIG_MULTITHREADING=n`: "ZBUS (defined at subsys/zbus/Kconfig:4) has direct dependencies MULTITHREADING with value n, but is currently being y-selected by the following symbols: - NODE_UPLINK", "Aborting due to Kconfig warnings" (native_sim keeps `MULTITHREADING` on whatever the build asks, so the capture uses the Nucleo) |
| `clean.txt` | the node repository after the experiments: nothing changed |

and into `generated/`, one folder per build (`sim`, `f401`, `esp32`,
`debug`, `select`, `fahrenheit`): `config-node.txt` (the node's lines of
`.config`, zbus and logging, with line numbers) and, for the builds with a
trace, `kconfig-trace.md`; `generated/sim/` also has `Kconfig.modules`
(the build's generated file that reads each module's Kconfig inside a
menu of its own) and `autoconf-node.txt` (the node's lines of
`autoconf.h`).
