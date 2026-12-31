# I02: Your own workspace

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
west build -p always -b native_sim lessons/I02-your-own-workspace/node/app -t run -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I02-your-own-workspace/node
```

You should see, among other lines:

```text
node app on native_sim/native: 24.25 C
```

**The workspace of the video.** The commands above build the app in the workspace of the image. The lesson makes
one of its own, and that works in the container, too: `ZEPHYR_BASE` points at the image's workspace, so take it
away first; with `--path-cache` the modules come from the image, not from the internet:

```bash
unset ZEPHYR_BASE
mkdir ~/node-workspace && cp -r lessons/I02-your-own-workspace/node ~/node-workspace/ && cd ~/node-workspace
west init -l node
west update --path-cache /opt/zephyrproject
west list -f '{name:14} {path:28} {revision}'
west build -b native_sim node/app
build/zephyr/zephyr.exe -stop_at=1
```

You should see, among other lines:

```text
=== Initialized. Now run "west update"
zephyr         zephyr                       v4.5.0
node app on native_sim/native: 24.25 C
```

This workspace is in the container and goes away with it.

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/I02-your-own-workspace/node/app -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I02-your-own-workspace/node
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/I02-your-own-workspace/node/app -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I02-your-own-workspace/node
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
[I02-your-own-workspace.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I02-your-own-workspace.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I02-your-own-workspace
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

`node/` is the start of the series project's repository (I22), and the
manifest repository of its workspace (west's T2 layout, as Zephyr's
example-application):

| Path | What it is |
|------|------------|
| `node/west.yml` | the manifest: one remote (Zephyr's organisation on GitHub), the project `zephyr` at `v4.5.0`, importing from Zephyr's own manifest only `cmsis_6`, `hal_stm32`, `hal_espressif` and `picolibc` (`name-allowlist`), and `self: path: node` |
| `node/zephyr/module.yml` | makes the repository a Zephyr module named `node`, with its CMake file and Kconfig file at the top |
| `node/CMakeLists.txt`, `node/Kconfig` | what the module adds: the `include/` folder for every target, the payload library when `CONFIG_NODE_PAYLOAD` is on, and that option |
| `node/lib/payload/` | the library: `Kconfig` (the option `NODE_PAYLOAD`), `CMakeLists.txt` (`zephyr_library()`, its source), `payload.c` (I01's `payload()`) |
| `node/include/node/payload.h` | its header, `#include <node/payload.h>` |
| `node/app/` | the application: `prj.conf` turns `CONFIG_NODE_PAYLOAD` on, `src/main.c` prints `payload(24250)` with the board target |
| `firmware.toml` | the builds `tools/build_lesson.py` checks: the app for native_sim (with the line it must print), the Nucleo and the ESP32, in the image's own workspace with `-DEXTRA_ZEPHYR_MODULES` |
| `capture.sh` | makes the logs and generated files below, and copies the Zephyr documents |

To make the workspace yourself, with the repository on a server of yours:

```
west init -m <your repository> --mr main node-workspace
cd node-workspace
west update
west build -b native_sim node/app
build/zephyr/zephyr.exe
```

or, from a clone you already have in `node-workspace/node`: `west init -l
node`, then `west update`. A workspace made this way has five projects
(zephyr and four modules), not the 69 of B02's. Building for the ESP32
works without its blobs; Wi-Fi and Bluetooth need them (`west blobs fetch
hal_espressif`, B03). Keep `ZEPHYR_BASE` unset in your shell, or the build
uses the Zephyr it names (logs/zephyr_base.log).

## How the capture makes the workspace offline

The Docker image has no network during the capture (`--network none`). `west
update --path-cache /opt/zephyrproject` takes each project from the image's
own workspace instead of GitHub, at the revision the manifests name, so `west
list` and `west manifest --freeze` show what a viewer's `west update` gives.
`logs/update.log` shows "cloning from /opt/zephyrproject/..." where a viewer's
shows GitHub; the video shows only the lines that are the same for both ("===
updating ...", "HEAD is now at ..."). The image's clones are shallow, so the
folder sizes differ from a viewer's, and the video quotes none.

`git init` and a commit stand in for `git clone`; the "server" of the video is
a bare clone in `/home/you/server/node.git`, and the teammate's workspace is
made from it with `west init -m file:///home/you/server/node.git --mr main
teammate`.

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (Zephyr tag v4.5.0, Apache 2.0),
copied by `capture.sh` from the image:

- `doc/develop/west/workspaces.rst`: the three topologies ("T2: star
  topology, a Zephyr application is the manifest repository").
- `doc/develop/modules.rst`: `module.yml` ("Neither is required: `cmake`
  defaults to `zephyr`, and `kconfig` defaults to `zephyr/Kconfig`"), the
  build settings `board_root` and `dts_root`, how the build finds modules
  with `west list`, and `EXTRA_ZEPHYR_MODULES`.
- `doc/develop/application/index.rst`: the example-application and its
  workspace ("This will create a new workspace with the T2 topology").

## Made by real runs

`capture.sh` (in the Docker image, as a user whose home is
`build/i02-capture/`), into `logs/`:

| File | What it holds |
|------|---------------|
| `init.log` | `west init -l node` |
| `update.log` | `west update` (from the image's clones, see above) |
| `list.txt`, `freeze.yml` | `west list` and `west manifest --freeze` |
| `sim.log`, `sim.run.txt` | the app for native_sim, and its run |
| `f401.log`, `esp32.log` | the app for the Nucleo and the ESP32 |
| `nomod.log` | the same build with `zephyr/module.yml` moved away: "attempt to assign the value 'y' to the undefined symbol NODE_PAYLOAD", "Aborting due to Kconfig warnings" |
| `zephyr_base.log` | the build with `ZEPHYR_BASE` set to the image's workspace: "Zephyr version: 4.5.0 (/opt/zephyrproject/zephyr)", and the module missing |
| `teammate-init.log`, `teammate-update.log`, `teammate-freeze.yml`, `freeze-diff.txt` | the teammate's workspace and the comparison of the two frozen manifests |
| `extra.log`, `extra.run.txt` | the app built in the image's workspace with `-DEXTRA_ZEPHYR_MODULES` |

and into `generated/sim/`: `zephyr_modules.txt` (the modules the native_sim
build found, `node` first) and `config-node.txt` (`CONFIG_NODE_PAYLOAD`,
`CONFIG_ZEPHYR_NODE_MODULE`, the board target, with line numbers).
