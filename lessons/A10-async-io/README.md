# A10: Asynchronous I/O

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
west build -p always -b native_sim lessons/A10-async-io/serial -t run
```

You should see, among other lines:

```text
[wind 10.4]
[wind 12.6]
[wind 13.1]
```

```bash
west build -p always -b native_sim lessons/A10-async-io/pressure -t run
```

You should see, among other lines:

```text
1013 hPa
997 hPa
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/A10-async-io/serial
west build -p always -b nucleo_f401re lessons/A10-async-io/pressure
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
[A10-async-io.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A10-async-io.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/A10-async-io
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `serial/` | the wind sensor on a UART: the asynchronous API, two buffers, a message queue |
| `serial/pieces.conf` | the trap: every piece counts as a line |
| `serial/src/sensor.c` | the wind sensor of the simulator (an emulated UART) |
| `pressure/` | a BMP581 air pressure sensor as a stream (RTIO, data ready pin) |
| `pressure/src/weather.c` | the weather of the simulator (an emulated BMP581 and its pin) |
| `*/boards/` | the simulator's devices; the Nucleo's DMA streams (USART1 on D10 and PB7) and its I2C sensor (ready pin on D4) |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `whole.log`, `pieces.log` | the serial runs, seven simulated seconds |
| `air.log` | the stream |
| `size-nucleo-*.log` | the linker's memory tables |

To try it:

    west build -b native_sim serial -- -DEXTRA_CONF_FILE=pieces.conf
    ./build/zephyr/zephyr.exe -no-rt -stop_at=7

**Run in the simulator only.** There is no DMA in native_sim: the emulated UART
plays its part, with the same API and the same events. The Nucleo programs
were built, not run on a board. The 87 microseconds per byte are calculated
(115200 baud, ten bits per byte).
