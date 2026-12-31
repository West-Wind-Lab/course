# I12: The device driver model

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, in the simulator.** The program prints the fields of the board's LED device and turns on two
LEDs, one of which does not exist. `initlevels` lists what starts before `main()`, and in which order:

```bash
west build -p always -b native_sim/native/64 lessons/I12-driver-model/driver
build/zephyr/zephyr.exe -stop_at=2
west build -t initlevels
```

You should see, among other lines:

```text
name   leds
led_on(leds, 0): 0
led_on(leds, 7): -22
PRE_KERNEL_1
led_gpio_init
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/I12-driver-model/driver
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
[I12-driver-model.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I12-driver-model.zip)
has the finished program for the NUCLEO-F401RE, and a text that says how to
put it on the board ([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I12-driver-model
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `driver/` | prints the fields of the board's LED device, then turns on LED 0 and an LED that does not exist |
| `driver/two.overlay` | a second group of LEDs (`-DEXTRA_DTC_OVERLAY_FILE=two.overlay`) |
| `driver/early.conf` | starts the LED driver before the GPIO driver (`-DEXTRA_CONF_FILE=early.conf`): the build stops on purpose |
| `zephyr/` | copies of the three Zephyr 4.5.0 files the lesson reads (Apache 2.0), made by `capture.sh` |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` and `zephyr/`, on native_sim |

| Log | What it is |
|-----|------------|
| `plain.run.txt` | the run |
| `*.order.txt` | `west build -t initlevels`: what starts, in which order |
| `*.prio.txt` | the two init priorities, from the build's `.config` |
| `two.nm.txt` | the LED driver's names in the program with two groups of LEDs |
| `early.log`, `early.run.txt` | the build that stops, and its program, run anyway |
| `nucleo.nm.txt` | the devices and the LED driver in the Nucleo's program (`r` = read-only, in flash) |

The build that stops has already linked the program when it checks the order,
so `zephyr.exe` is there and runs. In the video the names of the init entries
and the log's time stamps are left out.

Nothing here was run on a real board; the app is built for the Nucleo too.
