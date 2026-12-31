# A09: Power-aware drivers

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
west build -p always -b native_sim lessons/A09-power-aware-drivers/thermo/app -t run
```

You should see, among other lines:

```text
20.500 C
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/A09-power-aware-drivers/thermo/app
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
[A09-power-aware-drivers.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/A09-power-aware-drivers.zip)
has the finished program for the NUCLEO-F401RE, and a text that says how to
put it on the board ([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/A09-power-aware-drivers
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `thermo/` | the module from I13 (`lessons/I13-out-of-tree-driver`), now with power management |
| `thermo/drivers/sensor/thermo/thermo.c` | the driver: `thermo_pm_action()`, get and put |
| `thermo/drivers/sensor/thermo/thermo_emul.c` | the fake chip: it sleeps, and needs 100 ms for a new value |
| `thermo/app/` | reads once a second; `weather.c` makes it one degree colder every second |
| `thermo/app/pm.conf` | runtime power management on |
| `budget.py` | the average current: the run's times with the datasheets' currents |
| `firmware.toml` | what `tools/build_lesson.py` builds |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `always.log`, `pm.log` | without and with `pm.conf` |
| `hasty.diff`, `hasty.log` | the driver without its wait: it always reads the old value |
| `budget.log` | the average currents, and the days on 2000 mAh |
| `size-*.log` | the linker's memory tables for the Nucleo |

To try it:

    west build -b native_sim thermo/app -- -DEXTRA_CONF_FILE=pm.conf
    ./build/zephyr/zephyr.exe -no-rt -stop_at=11

**Calculated, not measured.** The station's 87 uA are from A08. The sensor's
currents are the LM75B's typical values (TI, SNIS153D: 250 uA awake, 4 uA in
shutdown, a new value every 100 ms, at 25 degrees C; up to 300 ms over the
whole range, so a product should wait longer). The fake chip is our own: like
the LM75B it has a shutdown bit in register 1, and like it, it starts awake.
The program for the Nucleo was built, not run.
