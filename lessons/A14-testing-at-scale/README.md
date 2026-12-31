# A14: Testing at scale

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer:** the tests in the simulator, then the same report on an emulated board, which Twister takes
for a real one on the bench:

```bash
cd lessons/A14-testing-at-scale/station
west twister -T tests -p native_sim -O /tmp/pc
west twister -T tests -O /tmp/board --device-testing --hardware-map bench/map.yaml --flash-command $PWD/bench/flash.sh
cd /work
```

You should see, among other lines:

```text
2 of 2 executed test configurations passed
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/A14-testing-at-scale/station/tests/report
west build -p always -b nucleo_f401re lessons/A14-testing-at-scale/station/tests/wire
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
[A14-testing-at-scale.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A14-testing-at-scale.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/A14-testing-at-scale
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/` | the repository of the lesson: its manifest `west.yml`, two sources, three tests |
| `station/tests/report/` | the daily report; passes on the PC, needs a small stack on the chip |
| `station/tests/wire/` | a test for a board with a wire between two pins (D7 and D8 on the Nucleo) |
| `station/bench/nucleo.yaml` | a hardware map for a real Nucleo (the id is an example) |
| `station/bench/map.yaml`, `flash.sh`, `board.sh` | the emulated ESP32 that plays the board |
| `station/bench/quarantine.yaml` | a test we know is broken |
| `station/.github/workflows/tests.yml` | what GitHub runs after a change, and at night |
| `experiments/report_first.c` | the first try, with 4096 bytes on the stack |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `pc.log`, `board.log`, `overflow.log` | the first try on the PC and on the board, and what the board said |
| `stack.log` | the size of the test's stack |
| `good.log` | the final file on the board |
| `change.log`, `night.log` | the two commands of the workflow |
| `part-1.log`, `part-2.log` | the night, in two halves |
| `quarantine.log` | the broken test, skipped |

With a real Nucleo:

    west twister --generate-hardware-map map.yaml     # then write the platform's name into it
    west twister -T station/tests --device-testing --hardware-map map.yaml

**What to change for a product**

- The workflow names its actions by version (`@v7`, `@v1`). For a product, name
  the exact commit instead, as Zephyr's own example application does.
- The gate itself is a setting of the repository on GitHub (Settings, Rules):
  require the check `every-change` before merging into `main`.
- Never give a public repository a runner on your own computer: anybody can
  open a pull request, and its code runs there.

**What was not run:** no board was attached; the ESP32 is emulated, the Nucleo
versions are only built. The workflow has not run on GitHub: it was checked
with actionlint, and its two Twister commands ran here (`capture.sh`).
