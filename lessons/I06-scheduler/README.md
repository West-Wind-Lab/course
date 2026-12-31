# I06: The scheduler up close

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
west build -p always -b native_sim lessons/I06-scheduler/states -t run
```

You should see, among other lines:

```text
t_sleeper  sleeping
t_waiter   pending
t_ender    dead
t_ready    suspended
ready: my turn at last
```

```bash
west build -p always -b native_sim lessons/I06-scheduler/queue -t run
```

You should see, among other lines:

```text
 21.0 ms  urgent
 26.0 ms  A
 47.0 ms  B
```

```bash
west build -p always -b native_sim lessons/I06-scheduler/boot -t run
```

You should see, among other lines:

```text
6  a thread, priority -1
7  main(), priority 0
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/I06-scheduler/states
west build -p always -b nucleo_f401re lessons/I06-scheduler/queue
west build -p always -b nucleo_f401re lessons/I06-scheduler/boot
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
[I06-scheduler.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I06-scheduler.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I06-scheduler
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `states/` | four threads that each end in another state; main prints `k_thread_state_str()` for all |
| `queue/` | three threads of equal priority with 20 ms slices, one urgent thread, and a hook on every switch (`CONFIG_TRACING_USER`). A worker is busy until 50 ms have passed on the clock (`k_busy_wait`), not until it has used 50 ms of CPU |
| `boot/` | a `SYS_INIT` function on each init level, one thread above main's priority and one below |
| `firmware.toml` | native_sim (built and run) and the Nucleo (built only) |
| `capture.sh` | builds and runs the three apps on native_sim and on QEMU's Cortex-M3 |

The hook asks `k_sched_current_thread_query()`, not `k_current_get()`: on
the Cortex-M the latter reads a thread-local copy that the thread itself
sets when it starts, so in a hook it is 0 the first time a thread runs.

`logs/`: `<app>-sim.*` (native_sim) and `<app>-m3.*` (`qemu_cortex_m3`),
each with the build log and the run; `queue-config.txt`, the ready queue
each build uses (`CONFIG_SCHED_SIMPLE` on native_sim, `CONFIG_SCHED_MULTIQ`
on the Cortex-M3). QEMU's "terminating on signal 15" is the capture's
five-second limit.

`zephyr/`: files of Zephyr v4.5.0 (Apache 2.0), unchanged, at their
upstream paths.
