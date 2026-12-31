# I07: Interrupts and execution contexts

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
west build -p always -b native_sim lessons/I07-interrupts/contexts -t run
```

You should see, among other lines:

```text
timer          interrupt
work item      sysworkq
delayed work   sysworkq
gpio edge      main
counter alarm  interrupt
```

```bash
west build -p always -b native_sim lessons/I07-interrupts/latency -t run
```

You should see, among other lines:

```text
busy thread            callback after 6.0 ms
busy, interrupts off   callback after 12.0 ms
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/I07-interrupts/nesting
west build -p always -b nucleo_f401re lessons/I07-interrupts/latency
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
[I07-interrupts.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I07-interrupts.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I07-interrupts
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `contexts/` | the same question from six places: `k_is_in_isr()`, or the thread's name. native_sim only: it uses the emulated GPIO and counter |
| `nesting/` | two interrupt lines raised by hand (`NVIC_SetPendingIRQ`), priorities 3 and 1. Arm Cortex-M only; lines 29 and 30 must be free on the board (on the Nucleo they belong to timers 3 and 4, off by default) |
| `latency/` | a 5 ms timer while a thread is busy for 12 ms, without and with `irq_lock()` |
| `firmware.toml` | what `tools/build_lesson.py` builds; the native_sim runs are checked |
| `capture.sh` | makes `logs/`: contexts on native_sim, nesting on QEMU's Cortex-M3, latency on both, and nesting with line 40 for the Nucleo, which fails: "multiple registrations at table_index 40 for irq 40" |

On native_sim the GPIO callback reports `main`: `gpio_emul_input_set()`
calls the callbacks itself, in its caller's thread. On hardware they run in
the pin's interrupt.

Nothing here was run on a real board, and the emulator's timing says
nothing about a real interrupt latency in microseconds.

`zephyr/`: files of Zephyr v4.5.0 (Apache 2.0), unchanged, at their
upstream paths.
