# I14: A board of your own

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/I14-own-board/node/app -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I14-own-board/node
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

**For the lesson's own board** (an invented one: it builds, and there is nothing to flash)

```bash
west build -p always -b wind_node lessons/I14-own-board/node/app -- -DEXTRA_ZEPHYR_MODULES=/work/lessons/I14-own-board/node
```

**Without building anything:**
[I14-own-board.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I14-own-board.zip)
has the finished program for the NUCLEO-F401RE, and a text that says how to
put it on the board ([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I14-own-board
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `node/boards/westwind/wind_node/` | the board: an invented sensor node with the Nucleo's STM32F401RE, an LED on PB1, a console on USART1 and no crystal |
| `node/zephyr/module.yml` | the module, with `board_root` |
| `node/app/` | prints the board's name and blinks LED 0 |
| `zephyr/nucleo_f401re.dts` | a copy of Zephyr 4.5.0's file (Apache 2.0), made by `capture.sh`, for the comparison |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` and `zephyr/` |

| Log | What it is |
|-----|------------|
| `wind_node.log`, `nucleo_f401re.log` | the two builds; `*.config.txt`: the board's name and its clock |
| `noroot.log` | the board without its module: "No board named" |
| `nochip.log` | a chip the board does not have, and the valid names |
| `renamed.log` | an old name that still works, with a warning (that build then stops: the image lacks the chip's files) |
| `removed.log`, `guide.txt` | a name Zephyr 4.5 removed, and its line in the migration guide |

The builds name the module with `-DEXTRA_ZEPHYR_MODULES`; the video leaves
that out, because in a workspace like I02's the manifest does it.

Nothing here was run on a board: wind_node does not exist, and the program
printed nothing on QEMU's nearest machine (netduinoplus2).
