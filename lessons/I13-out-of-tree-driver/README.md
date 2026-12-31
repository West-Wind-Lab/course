# I13: Write an out-of-tree driver

What is on screen in the video is what is here.

`thermo/` is a Zephyr module with a driver for an invented chip: a
thermometer at I2C address 0x48 that has one register (0), the temperature
in two bytes, 256 steps per degree.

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
west build -p always -b native_sim lessons/I13-out-of-tree-driver/thermo/app -t run
```

You should see, among other lines:

```text
21.500 C
0.500 C
-5.500 C
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/I13-out-of-tree-driver/thermo/app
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
[I13-out-of-tree-driver.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I13-out-of-tree-driver.zip)
has the finished program for the NUCLEO-F401RE, and a text that says how to
put it on the board ([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I13-out-of-tree-driver
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `thermo/zephyr/module.yml` | makes the folder a module (I02) |
| `thermo/dts/bindings/sensor/westwind,thermo.yaml` | the binding (I04) |
| `thermo/drivers/sensor/thermo/` | Kconfig options, the driver, the emulated chip |
| `thermo/include/thermo/emul.h` | sets the emulated chip's temperature |
| `thermo/app/` | reads the chip three times; `src/weather.c` makes the emulated chip colder between readings |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/`, on native_sim |

| Log | What it is |
|-----|------------|
| `good.run.txt` | the run |
| `nochip.run.txt` | the run without the emulated chip |
| `unsigned.diff`, `unsigned.run.txt` | the mistake of the video, made in a copy, and its run |
| `nosensor.log` | the build without `CONFIG_SENSOR`, which fails |

`app/CMakeLists.txt` adds the module by itself (`ZEPHYR_EXTRA_MODULES`), so
the app builds in any workspace; in a workspace like I02's, the manifest does
that. The video leaves out the boot messages and shows build and run as one
command.

Nothing here was run on a real board; the app is built for the Nucleo too.
