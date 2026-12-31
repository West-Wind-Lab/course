# I05: Pin control

What is on screen in the video is what is here. The video shortens the paths
in zephyr.dts's comments to file names, and says so. Everything was built for
the Nucleo; nothing was run on a board.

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
west build -p always -b nucleo_f401re lessons/I05-pin-control/radio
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
[I05-pin-control.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I05-pin-control.zip)
has the finished program for the NUCLEO-F401RE, and a text that says how to
put it on the board ([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I05-pin-control
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

| Path | What it is |
|------|------------|
| `radio/` | the app: sends a line on the port named by the alias `radio-uart` |
| `radio/boards/nucleo_f401re.overlay` | wakes USART6 (TX PC6, RX PC7, 9600 baud) and switches SPI1 off |
| `tools/pins.py` | lists the STM32 pins that more than one enabled node uses, from a build's `zephyr/edt.pickle` (`--all`: every pin). It reads pinctrl states and `*-gpios` properties, so a pin named only in driver code or in another kind of property is not seen |
| `firmware.toml`, `capture.sh` | the build `tools/build_lesson.py` checks; the script that makes the logs below |

To list the shared pins of a build of your own:

```
ZEPHYR_BASE=<zephyr> python3 tools/pins.py build
```

## Copied unchanged

`zephyr/` (Zephyr v4.5.0, Apache 2.0) and `hal_stm32/` (the hal_stm32
module that release names; see its own licence), at their upstream paths:
the board's and the chip's devicetree files, the UART binding, the pinmux
macros, the UART driver, the pin control page, and the F401R(D-E)
pinctrl file the board includes.

## Made by real runs (`capture.sh`)

| File in `logs/` | What it holds |
|------|---------------|
| `board.log`, `pins-board.txt` | hello_world for the Nucleo; its shared pins: PA0, PA5, PB6 |
| `radio.log`, `pins-radio.txt`, `pins-radio-all.txt` | the radio app; its shared pins (PA0, PA5) and all its pins |
| `nopinctrl.*` | no pinctrl-0: "'pinctrl-0' is marked as required" |
| `badpin.*` | `usart6_tx_pb6`: "undefined node label 'usart6_tx_pb6'" |
| `nostatus.*` | no `status = "okay"`: "'__device_dts_ord_73' undeclared" |

`generated/` holds USART6 in the radio build's final devicetree and its
macros in devicetree_generated.h.
