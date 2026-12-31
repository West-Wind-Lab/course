# I09: Concurrency bugs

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
west build -p always -b native_sim lessons/I09-concurrency-bugs/deadlock -t run
```

You should see, among other lines:

```text
t_show     pending
t_adjust   pending
```

```bash
west build -p always -b native_sim lessons/I09-concurrency-bugs/chain -t run
```

You should see, among other lines:

```text
low: priority 5
high: has the lock, after 19 ms
```

```bash
west build -p always -b native_sim lessons/I09-concurrency-bugs/wait -t run
```

You should see, among other lines:

```text
uplink: both ready
uplink: sends 2
uplink: stops
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/I09-concurrency-bugs/deadlock
west build -p always -b nucleo_f401re lessons/I09-concurrency-bugs/chain
west build -p always -b nucleo_f401re lessons/I09-concurrency-bugs/wait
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
[I09-concurrency-bugs.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I09-concurrency-bugs.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I09-concurrency-bugs
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `deadlock/` | two threads that take the same two mutexes in opposite order. `CONFIG_PAUSE_MS` (default 1): the pause between the two locks; `CONFIG_SAME_ORDER=y`: the fix |
| `chain/` | high (5) waits for a mutex of middle (8), who waits for one of low (9), while busy (7) wants the processor for 100 ms |
| `wait/` | one thread waits for two events with `k_event_wait_all()`, then for a queue or a semaphore with `k_poll()` |
| `firmware.toml` | what `tools/build_lesson.py` builds; the native_sim runs are checked |
| `capture.sh` | makes `logs/`, on native_sim and QEMU's Cortex-M3 |

The variants in `logs/`:

| Name | App and option |
|------|----------------|
| `deadlock` | deadlock as it is: no round is printed |
| `lucky` | deadlock, `-DCONFIG_PAUSE_MS=0`: all rounds, the bug still in |
| `order` | deadlock, `-DCONFIG_SAME_ORDER=y` |
| `assert` | deadlock, `-DCONFIG_ASSERT=y`: "mutex deadlock" (`CONFIG_MUTEX_DEADLOCK_DETECT`, on by default with asserts) |
| `chain` | chain as it is |
| `noinherit` | chain, `-DCONFIG_PRIORITY_CEILING=127`: priority inheritance off |
| `wait` | wait as it is |

Nothing here was run on a real board.
