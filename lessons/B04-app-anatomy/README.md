# B04: What an application is made of

What is on screen in the video is what is here.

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
west build -p always -b native_sim lessons/B04-app-anatomy/my_app -t run
```

You should see, among other lines:

```text
*** Booting Zephyr OS build v4.5.0 ***
Board: native_sim/native
led0 is pin 0
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/B04-app-anatomy/my_app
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

**Without building anything:**
[B04-app-anatomy.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B04-app-anatomy.zip)
has the finished program for the NUCLEO-F401RE, and a text that says how to
put it on the board ([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B04-app-anatomy
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `my_app/` | written for this video: Zephyr's `samples/basic/blinky` (v4.5.0) cut down, plus two `printk` lines that print `CONFIG_BOARD_TARGET` and the pin of `led0`; `CMakeLists.txt` as Zephyr 4.5's application docs lay it out |
| `my_app/boards/nucleo_f401re.conf` | written for this video: `CONFIG_FPU=y`, for the Nucleo only |
| `capture.sh` | the script that made everything below, in the Docker image (how to run it: its header) |
| `captured/*.txt` | terminal sessions, real output of `capture.sh`: each command after a `~/my_app$` prompt, then what it printed |
| `build_nucleo/.config`, `zephyr.dts`, `autoconf.h` | copied unchanged from `build/zephyr/` (and `include/generated/zephyr/`) of `west build -p -b nucleo_f401re` in `my_app`, Zephyr 4.5.0, SDK 1.0.1 |
| `build_nucleo/devicetree_generated.h.excerpt` | excerpt of that build's `devicetree_generated.h` (22,296 lines): its lines 1-5, then lines 8426 and 8449; the two `* ...` / `*/` lines mark the cut |
| `build_nucleo/CMakeCache.txt.excerpt` | four lines of that build's `CMakeCache.txt`, `grep -n` style (line number first) |
| `build_nucleo/runners.yaml` | copied unchanged from that build's `build/zephyr/` |
| `build_nucleo/zephyr.map.excerpt` | the line of that build's `zephyr.map` that names `main`, `grep -n` style |
| `upstream/hello_world/prj.conf` | Zephyr's `samples/hello_world/prj.conf`, copied unchanged from v4.5.0 (one comment line) |

The capture ran with a scratch folder mounted as `/home/user`, so paths read
like a viewer's (`/home/user/my_app`); Zephyr itself is in
`/opt/zephyrproject` in the image (`~/zephyrproject` on a usual install).
The hand edits of the failure scenes are made with `sed` in `capture.sh`;
on screen they are drawn as an editor. The ESP32 file-name runs
(`captured/08_naming.txt`) are CMake-only: they show which board files the
build merges, not a full ESP32 build (my_app has no `led0` on the ESP32).

What the sessions show (all Zephyr 4.5.0):

- `01_layout`: the four files of my_app.
- `02`, `03`: first build for native_sim, and `west build -t run` (stopped
  with SIGINT after 2.5 s, as Ctrl-C would).
- `04`: `west build -b nucleo_f401re` in a native_sim build folder (west
  refuses), then `-p`.
- `05`: the Nucleo build folder: listings, sizes, greps.
- `06`, `07`: a hand edit of `.config` (`CONFIG_BOOT_BANNER=n`) works, is
  lost when `prj.conf` changes; the same line in `prj.conf` survives a
  pristine build.
- `08`: board file names: `boards/esp32_devkitc.conf` is skipped without a
  warning for `esp32_devkitc/esp32/procpu`; `esp32_devkitc_procpu.conf`
  and `esp32_devkitc_esp32_procpu.conf` are merged; `native_sim.conf` with
  `native_sim_native.conf` is a CMake error; `app.overlay` is skipped when
  `boards/native_sim.overlay` exists.
- `08` also: `boards/native_sim_native.conf` alone and
  `boards/nucleo_f401re_stm32f401xe.conf` (the full names) are merged too.
- `09`: neither target turns on `CONFIG_GPIO` by default, the Nucleo leaves
  `CONFIG_FPU` off, and a missing `prj.conf` is a CMake error.
- `10`: a hand edit of `zephyr.dts`: `ninja: no work to do`, the header
  still says pin 5.

The upstream parts are Apache-2.0, as their headers say.

`python3 tools/build_lesson.py lessons/B04-app-anatomy` builds `firmware.toml`
(my_app for native_sim, checking what it prints, and for nucleo_f401re).

The video also names `boards/nrf54h20dk_nrf54h20_cpuppr.overlay`, the board
file in Zephyr v4.5.0's own `samples/basic/blinky/boards/` (shown by name
only, not copied).

Last run, 2026-12-17: `tools/build_lesson.py` 2 of 2 builds pass; native_sim
prints `*** Booting Zephyr OS build v4.5.0 ***`, `Board: native_sim/native`
and `led0 is pin 0`, as the video shows. The Nucleo image uses 23,340 bytes of
flash (memory report in `captured/04_switch_board.txt`).
