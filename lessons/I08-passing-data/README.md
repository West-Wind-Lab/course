# I08: Passing data: queues, pipes and zbus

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
west build -p always -b native_sim lessons/I08-passing-data/queue -t run
```

You should see, among other lines:

```text
no room for 8
no room for 10
lost 2 of 10
```

```bash
west build -p always -b native_sim lessons/I08-passing-data/pipe -t run
```

You should see, among other lines:

```text
20 ms  16 bytes
 4 bytes
 7 bytes
line: 24.20 C
```

```bash
west build -p always -b native_sim lessons/I08-passing-data/bus -t run
```

You should see, among other lines:

```text
listener         1, in main
listener         4, in an interrupt
msg subscriber   2
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/I08-passing-data/queue
west build -p always -b nucleo_f401re lessons/I08-passing-data/pipe
west build -p always -b nucleo_f401re lessons/I08-passing-data/bus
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
[I08-passing-data.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I08-passing-data.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I08-passing-data
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `queue/` | a message queue with four places: a sensor puts a reading every 10 ms and never waits, an uplink needs 25 ms for each |
| `pipe/` | two lines of text written to a pipe in three pieces, twice: read with `K_FOREVER`, then with a 5 ms timeout; the reader collects bytes until the end of a line |
| `bus/` | one zbus channel with a listener, a subscriber and a message subscriber; three publishes from `main()`, one from a timer |
| `firmware.toml` | what `tools/build_lesson.py` builds; the native_sim runs are checked |
| `capture.sh` | makes `logs/`: the three apps on native_sim and on QEMU's Cortex-M3 |

The three apps set `CONFIG_SYS_CLOCK_TICKS_PER_SEC=1000`: the emulators'
default is 100, and a 5 or 25 ms sleep would be rounded up to whole ticks
of 10 ms.

Zephyr 4.5.0 has no `CONFIG_PIPES`: pipes are always there, and setting the
option stops the build.

`k_pipe_read()` returns early only at its timeout or when the pipe is
closed: with `K_FOREVER` it waits until all the bytes asked for are there
(`kernel/pipe.c`), although its documentation says "up to".

Nothing here was run on a real board.
