# I10: Memory: stacks, heaps and slabs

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
west build -p always -b native_sim lessons/I10-memory/blocks -t run
```

You should see, among other lines:

```text
heap: 9 blocks of 100 bytes
heap: 200 bytes in one piece: no
slab: one more, no wait: -12
```

**On your computer, on an emulated Cortex-M3** (`Ctrl+A`, then `X`, stops it)

```bash
west build -p always -b mps2/an385 lessons/I10-memory/stacks -t run
```

**The overflow from the video, on the emulated Cortex-M3.** The message has 12 levels now, more than the parser's
stack holds. Without protection the wrong thread crashes; with it, the kernel names the parser:

```bash
west build -p always -b mps2/an385 lessons/I10-memory/stacks -- -DCONFIG_LEVELS=12
timeout 5 west build -t run < /dev/null
west build -p always -b mps2/an385 lessons/I10-memory/stacks -- -DCONFIG_LEVELS=12 -DCONFIG_HW_STACK_PROTECTION=y
timeout 5 west build -t run < /dev/null
```

You should see, among other lines:

```text
parser: 12 levels
Illegal load of EXC_RETURN into PC
MPU FAULT
Stacking error
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/I10-memory/stacks
west build -p always -b nucleo_f401re lessons/I10-memory/blocks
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
[I10-memory.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/I10-memory.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I10-memory
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `stacks/` | two threads with neighbouring stacks of 768 bytes: `counter`, and `parser`, which calls itself once for each of its message's `CONFIG_LEVELS` levels (default 3; 72 bytes a level on a Cortex-M3) |
| `blocks/` | nine 100-byte blocks from a `k_heap`, every second one given back, then 200 bytes asked for; the same with a `k_mem_slab` of eight blocks |
| `firmware.toml` | what `tools/build_lesson.py` builds; the native_sim run is checked |
| `capture.sh` | makes `logs/`, on QEMU's MPS2 AN385 (a Cortex-M3 with an MPU), qemu_cortex_m3 and native_sim |

The variants in `logs/`:

| Name | App and options |
|------|-----------------|
| `small` | stacks as it is: 3 levels |
| `deep` | stacks, `-DCONFIG_LEVELS=9`: 680 of 768 bytes |
| `overflow` | stacks, `-DCONFIG_LEVELS=12`, no protection: the parser finishes, the counter crashes at 0x78787878 ("xxxx") |
| `guard` | 12 levels, `-DCONFIG_HW_STACK_PROTECTION=y` (on by default in the Nucleo's board files): "Stack overflow", parser |
| `sentinel` | 12 levels, `-DCONFIG_STACK_SENTINEL=y`: the same, but only when the parser stops running |
| `simulator` | 12 levels on native_sim (`-DCONFIG_THREAD_ANALYZER=n`, which it does not support): no error |
| `blocks` | blocks as it is |

QEMU's clock jumps ahead while every thread sleeps, so an endless loop
prints thousands of lines in five seconds: the counter stops at 8.

Nothing here was run on a real board.
