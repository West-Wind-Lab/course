# I11: Debugging with GDB

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, on an emulated Cortex-M3.** The crash, and the line of code it came from:

```bash
west build -p always -b mps2/an385 lessons/I11-gdb/crash
timeout 5 west build -t run < /dev/null | tee /tmp/crash.txt
tools=$ZEPHYR_SDK_INSTALL_DIR/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi
$tools-addr2line -f -p -e build/zephyr/zephyr.elf $(sed -n 's/.*r14\/lr: *\(0x[0-9a-f]*\).*/\1/p' /tmp/crash.txt)
```

The same crash with a core dump in its log (without colours, which the script that reads it does not know),
opened in GDB:

```bash
west build -p always -b mps2/an385 lessons/I11-gdb/crash -- -DEXTRA_CONF_FILE=dump.conf -DCONFIG_LOG_BACKEND_SHOW_COLOR=n
timeout 5 west build -t run < /dev/null > /tmp/dump.txt
python3 $ZEPHYR_BASE/scripts/coredump/coredump_serial_log_parser.py /tmp/dump.txt /tmp/core.bin
python3 $ZEPHYR_BASE/scripts/coredump/coredump_gdbserver.py build/zephyr/zephyr.elf /tmp/core.bin > /tmp/server.txt 2>&1 &
sleep 3
$tools-gdb -q -batch -x lessons/I11-gdb/session.gdb build/zephyr/zephyr.elf
```

You should see, among other lines:

```text
ZEPHYR FATAL ERROR
do_job at
name = 0x
"pressure", run = 0x0
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/I11-gdb/crash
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/I11-gdb/crash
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
[I11-gdb.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I11-gdb.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/I11-gdb
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `crash/` | a worker thread runs jobs from a queue; the third job, "pressure", has no function, so the worker jumps to address zero |
| `crash/dump.conf` | the options that write a core dump into the log (`-DEXTRA_CONF_FILE=dump.conf`) |
| `session.gdb` | the GDB session |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/`, on QEMU's MPS2 AN385 (a Cortex-M3) |

| Log | What it is |
|-----|------------|
| `crash.run.txt` | the run, with the crash |
| `addr2line.txt` | the return address (r14/lr) of that crash, as a line of code |
| `dump.run.txt` | the run with the core dump in the log (`#CD:` lines) |
| `parser.txt` | `coredump_serial_log_parser.py`: the log becomes a file |
| `gdb.txt` | GDB on that file, through `coredump_gdbserver.py` |

GDB's first frame is nonsense: the program was at address zero, and GDB takes
the first function it finds there. The frames after it are right. In the video
each thread's line is cut after its state and priority.

Nothing here was run on a real board. The app is built for the Nucleo and
the ESP32 too; the ESP32's own GDB is in the SDK, and Zephyr's script knows
its core dumps, but the lesson does not run it.
