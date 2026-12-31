# I24: From FreeRTOS, Arduino and STM32Cube

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, on an emulated Cortex-M3.** The motor and the logger, five seconds each time: first with the
right priorities, then with the numbers copied from FreeRTOS, where the higher number wins. Now the motor waits
for the logger:

```bash
west build -p always -b mps2/an385 lessons/I24-from-freertos-arduino/tasks
timeout 5 west build -t run < /dev/null
west build -p always -b mps2/an385 lessons/I24-from-freertos-arduino/tasks -- -DCONFIG_APP_LOGGER_PRIORITY=1
timeout 5 west build -t run < /dev/null
```

You should see, among other lines:

```text
motor: at 1010 ms
logger: at 1310 ms
motor: at 1310 ms
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/I24-from-freertos-arduino/tasks
west build -p always -b nucleo_f401re lessons/I24-from-freertos-arduino/blink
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
[I24-from-freertos-arduino.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I24-from-freertos-arduino.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I24-from-freertos-arduino
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `before/blink.ino` | the Arduino program, to compare (not built) |
| `before/tasks.c` | two tasks as in FreeRTOS, to compare (not built) |
| `blink/` | the same blinking LED in Zephyr, on the Nucleo's Arduino pin 13 |
| `tasks/` | the two tasks in Zephyr; `Kconfig` has their priorities and stack |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `right.log` | the motor at 3, the logger at 5: the motor is on time |
| `copied.log` | FreeRTOS' numbers, 3 and 1: the motor waits for the logger |
| `small.log` | FreeRTOS' 128 as the stack size: a fault |
| `blink.log` | pin 13 in the final devicetree, and the program's size |
| `hal.log` | where ST's HAL is in the workspace |

To try it:

    west build -b mps2/an385 tasks -t run
    west build -b mps2/an385 tasks -t run -- -DCONFIG_APP_LOGGER_PRIORITY=1
    west build -b mps2/an385 tasks -t run -- -DCONFIG_APP_STACK=128
    west build -b nucleo_f401re blink && west flash

The runs are real, on an emulated Arm board; the Nucleo's programs were
built, not run on the board.
