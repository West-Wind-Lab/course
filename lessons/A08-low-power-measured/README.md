# A08: Low power, measured

What is on screen in the video is what is here.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, in the simulator:** twelve simulated seconds of the station, without power management and
with it, and how long a battery of 2000 mAh would last with each:

```bash
west build -p always -b native_sim lessons/A08-low-power-measured/station
build/zephyr/zephyr.exe -no-rt -stop_at=12 | tee /tmp/plain.log
west build -p always -b native_sim lessons/A08-low-power-measured/station -- -DEXTRA_CONF_FILE=stop.conf
build/zephyr/zephyr.exe -no-rt -stop_at=12 | tee /tmp/stop.log
python3 lessons/A08-low-power-measured/budget.py /tmp/plain.log /tmp/stop.log
```

You should see, among other lines:

```text
10 stops
16 days
961 days
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/A08-low-power-measured/station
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/A08-low-power-measured/deep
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
[A08-low-power-measured.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A08-low-power-measured.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once:

```bash
python3 tools/build_lesson.py lessons/A08-low-power-measured
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/` | the wind station, and a meter that adds up the time in each state (`meter.c`) |
| `station/stop.conf` | power management on |
| `station/poll.conf` | a thread that looks at a button again and again |
| `station/boards/` | the simulator's Stop state (the STM32F4's numbers); the RTC as the Nucleo's clock in Stop mode |
| `station/src/sim.c` | plays the Stop mode on native_sim, as Zephyr's own `samples/subsys/pm/latency` does |
| `deep/` | deep sleep on the ESP32 |
| `budget.py` | the average current: the run's times with the datasheet's currents |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `plain.log`, `stop.log`, `poll.log` | the three runs |
| `budget.log` | their average currents, and the days on 2000 mAh |
| `size-*.log` | the linker's memory tables for the boards |

To try it:

    west build -b native_sim station -- -DEXTRA_CONF_FILE=stop.conf
    ./build/zephyr/zephyr.exe -no-rt -stop_at=12

**Calculated, not measured.** The times are the kernel's real decisions in the
simulator, where code itself takes no time and only `k_busy_wait()` counts. The
currents are typical values from the datasheets (STM32F401xE, DocID025644
Rev 3, tables 25, 26, 28: 21.6 mA running, 5.3 mA in Sleep, 42 uA in Stop, at
25 degrees C and 3.3 V; ESP32 series v5.3, table 4-2: 0.8 mA in light sleep,
10 uA in deep sleep). The programs for the boards were built, not run. A real
board needs more: the wake-up itself, the RTC, pins, sensors, and on a dev
board the USB chip and the LEDs. Batteries also lose charge on their own.
