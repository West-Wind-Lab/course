# A06: Tracing the scheduler

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, in the simulator:** the program records what the scheduler does, and a script of Zephyr
turns the recording into a timeline:

```bash
west build -p always -b native_sim lessons/A06-tracing-the-scheduler/late -- -DEXTRA_CONF_FILE=trace.conf
build/zephyr/zephyr.exe -stop_at=0.4 -trace-file=build/late.ctf
$ZEPHYR_BASE/scripts/tracing/ctf2perfetto.py build/late.ctf --metadata $ZEPHYR_BASE/subsys/tracing/ctf/tsdl/metadata -o build/late.json
ls -l build/late.json
```

You should see, among other lines:

```text
build/late.json
```

`build/late.json` is on your computer too: open it at https://ui.perfetto.dev. For the version in which the
reader goes first, add `first.conf`: `'-DEXTRA_CONF_FILE=trace.conf;first.conf'`.

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/A06-tracing-the-scheduler/late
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/A06-tracing-the-scheduler/late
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
[A06-tracing-the-scheduler.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A06-tracing-the-scheduler.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/A06-tracing-the-scheduler
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `late/` | the reader and the writer (both only keep the processor busy) |
| `late/first.conf` | the reader goes first |
| `late/trace.conf` | tracing into a file, on native_sim |
| `late/itm.conf`, `systemview.conf`, `ram.conf` | other ways out, for real boards |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `quiet.log` | the program without tracing |
| `late.log`, `late.ctf`, `late.json` | with tracing: its output, the recording, the timeline |
| `first.log`, `first.ctf`, `first.json` | the same with the reader first |
| `*-convert.log` | what ctf2perfetto.py said |
| `size-*.log` | the linker's memory tables |

To try it:

    west build -b native_sim late -- -DEXTRA_CONF_FILE=trace.conf
    build/zephyr/zephyr.exe -stop_at=0.4 -trace-file=late.ctf
    $ZEPHYR_BASE/scripts/tracing/ctf2perfetto.py late.ctf \
        --metadata $ZEPHYR_BASE/subsys/tracing/ctf/tsdl/metadata -o late.json

Then open late.json at https://ui.perfetto.dev.

On native_sim, code takes no time by itself; only k_busy_wait() does. So the
timeline is clean, and the same in every run. The programs for the Nucleo and
the ESP32 were built, not run.
