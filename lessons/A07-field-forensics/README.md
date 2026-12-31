# A07: Field forensics

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, on an emulated Cortex-M3.** The station crashes, starts again, and sends the dump it kept
in its flash; two scripts of Zephyr open it in GDB:

```bash
west build -p always -b mps2/an385 lessons/A07-field-forensics/station -- -DEXTRA_CONF_FILE=dump.conf
timeout 12 west build -t run < /dev/null | tee /tmp/crash.txt
$ZEPHYR_BASE/scripts/coredump/coredump_serial_log_parser.py /tmp/crash.txt /tmp/crash.bin
$ZEPHYR_BASE/scripts/coredump/coredump_gdbserver.py build/zephyr/zephyr.elf /tmp/crash.bin > /tmp/server.txt 2>&1 &
sleep 4
$ZEPHYR_SDK_INSTALL_DIR/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi-gdb -q -batch -x lessons/A07-field-forensics/crash.gdb build/zephyr/zephyr.elf
```

You should see, among other lines:

```text
Division by zero
a dump from last time
return sum / count
```

For the hang, build with `'-DEXTRA_CONF_FILE=dump.conf;hang.conf'` and use `hang.gdb`.

**In the simulator:** a bug on the desk, found by the address sanitizer:

```bash
west build -p always -b native_sim lessons/A07-field-forensics/desk -- -DEXTRA_CONF_FILE=asan.conf
timeout 20 build/zephyr/zephyr.exe -no-rt -stop_at=0.2
```

You should see, among other lines:

```text
heap-buffer-overflow
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/A07-field-forensics/station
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/A07-field-forensics/station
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
[A07-field-forensics.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A07-field-forensics.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/A07-field-forensics
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/` | the wind station: it crashes (`main.c`), or hangs (`sender.c`, with `hang.conf`), and sends its dump home (`dump.c`) |
| `station/dump.conf` | the core dump of all threads, into the flash |
| `station/dump-small.conf` | only the thread that crashed: for the ESP32, whose ready place is 4 KiB and which cannot dump all threads in Zephyr 4.5.0. A hang is not found this way |
| `station/boards/` | where the dump goes: a simulated flash on the emulated board, the last 128 KiB on the Nucleo; the ESP32 has a place already |
| `desk/` | two bugs, found with `assert.conf` and `asan.conf` |
| `crash.gdb`, `hang.gdb` | the GDB sessions |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `crash.log`, `hang.log` | both runs, with the dump as text |
| `*-parse.log`, `*-gdb.log` | the dump back in a file, and GDB on it |
| `desk.log`, `desk-assert.log`, `desk-asan.log` | the desk program as it is, with asserts, with the sanitizer |
| `size-*.log` | the linker's memory tables, without and with the dump |

To try it:

    west build -b mps2/an385 station -- -DEXTRA_CONF_FILE=dump.conf
    west build -t run | tee crash.log
    $ZEPHYR_BASE/scripts/coredump/coredump_serial_log_parser.py crash.log crash.bin
    $ZEPHYR_BASE/scripts/coredump/coredump_gdbserver.py build/zephyr/zephyr.elf crash.bin
    # and in a second terminal: arm-zephyr-eabi-gdb -x crash.gdb build/zephyr/zephyr.elf

The runs are real, on an emulated Cortex-M3 (QEMU). The emulated board has no
flash, so the overlay simulates one in RAM that survives the restart. The
programs for the Nucleo and the ESP32 were built, not run. The task watchdog
here runs without a hardware watchdog behind it; a product should have one
(`CONFIG_TASK_WDT_HW_FALLBACK`).
