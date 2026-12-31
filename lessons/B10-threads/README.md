# B10: Threads, two things at once

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below, and the timelines are drawn from the time stamps of the runs.
Where a long output is shortened on screen, a grey "... N more lines ..." note
stands for the lines left out. Every log line of these programs starts with
`<inf> app: `; the log panels of the runs leave that out so that each line
fits on one row, and their title says so.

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
west build -p always -b native_sim lessons/B10-threads/two_threads -t run
```

You should see, among other lines:

```text
<inf> app: main: nothing left to do, returning
<inf> app: LED on
<inf> app: LED off
<inf> app: temperature 25.3 C
<inf> app: temperature 25.6 C
```

```bash
west build -p always -b native_sim lessons/B10-threads/who_runs -t run
```

You should see, among other lines:

```text
<inf> app: main: start, then return
<inf> app: b: start
<inf> app: b: awake
<inf> app: c: done
<inf> app: a: done
```

```bash
west build -p always -b native_sim lessons/B10-threads/starve -t run
```

You should see, among other lines:

```text
<inf> app: busy: job 1 done
<inf> app: busy: job 20 done
```

```bash
west build -p always -b native_sim lessons/B10-threads/slices -t run
```

You should see, among other lines:

```text
<inf> app: a: job 1
<inf> app: b: job 1
<inf> app: b: job 10
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/B10-threads/two_threads
west build -p always -b nucleo_f401re lessons/B10-threads/who_runs
west build -p always -b nucleo_f401re lessons/B10-threads/starve
west build -p always -b nucleo_f401re lessons/B10-threads/slices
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
[B10-threads.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B10-threads.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B10-threads
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

Four apps, each one a folder that builds on its own:

| Path | What it is |
|------|------------|
| `two_threads/` | two threads made with `K_THREAD_DEFINE`, both at priority 7 with 1024-byte stacks: `blink` toggles `led0` every 500 ms, `sensor` logs a pretend temperature (no hardware) every 1300 ms; `main()` logs one line and returns. `prj.conf`: `CONFIG_GPIO`, `CONFIG_LOG` |
| `who_runs/` | the prediction: threads `a` (priority 7, 50 ms of work), `b` (5: 10 ms of work, a 30 ms sleep, 10 ms more) and `c` (6, 20 ms), all ready at once; each logs when it starts and when it is done |
| `starve/` | `busy` (priority 5) works in 100 ms jobs and never waits; `quiet` (7) wants to log "hello" every 200 ms. `Kconfig`: `CONFIG_BUSY_YIELDS`, `CONFIG_BUSY_SLEEPS` for the experiments |
| `slices/` | two threads `a` and `b` running the same function at the same priority, a line per 25 ms job, never waiting. `Kconfig`: `CONFIG_LOOP_PRIORITY` (7; negative is cooperative), `CONFIG_LOOP_YIELDS` |
| `experiments/busy_yields.conf`, `busy_sleeps.conf` | `starve` with `k_yield()` after each job, or a 10 ms sleep |
| `experiments/no_slicing.conf` | `CONFIG_TIMESLICING=n` |
| `experiments/loop_yields.conf` | slicing off and `k_yield()` after each job |
| `experiments/cooperative.conf` | both threads of `slices` at priority -1 (slicing still on) |
| `experiments/shell.conf` | the shell (B09), to list the threads of `two_threads` |
| `experiments/analyzer.conf` | the thread analyzer every 5 s, with thread names: boards only (`THREAD_ANALYZER` depends on `!ARCH_POSIX`) |
| `terminal.py` | prints what a terminal shows for a captured shell session (from lesson B09) |
| `firmware.toml` | the builds `tools/build_lesson.py` checks (the eight that must pass) |
| `capture.sh` | makes the logs and generated files below |

`who_runs`, `starve` and `slices` keep the processor busy with `work()`:
`k_busy_wait(1000)` a millisecond at a time. native_sim runs code in no
simulated time at all ("as if the MCU was running at an infinitely high
clock", `boards/native/native_sim/cpu_wait.c`), so a plain loop would take
no time there; its `k_busy_wait()` holds the simulated CPU until the time
has passed, and other threads may preempt it meanwhile. A millisecond at a
time, a thread switched out in the middle still does all its work, on
native_sim and on a board alike.

The three also set `CONFIG_LOG_MODE_IMMEDIATE=y`: on the boards logging is
deferred by default (B09), and its thread, at priority 14, would wait
behind theirs.

native_sim and the Nucleo need no overlay: both board files have `led0`.

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (tag v4.5.0, Apache-2.0 as their
headers say):

- `include/zephyr/kernel.h`: `K_THREAD_DEFINE(name, stack_size, entry,
  p1, p2, p3, prio, options, delay)` ("Scheduling delay (in milliseconds),
  zero for no delay"), `K_PRIO_COOP()`, `K_PRIO_PREEMPT()`, and `k_yield()`:
  "yield execution to another thread of the same or higher priority".
- `kernel/Kconfig`: `NUM_COOP_PRIORITIES` (16), `NUM_PREEMPT_PRIORITIES`
  (15), `MAIN_THREAD_PRIORITY` (0), `TIMESLICING` (y), `TIMESLICE_SIZE`
  (20 ms), `TIMESLICE_PRIORITY` (0: "threads having a higher priority than
  this ceiling are not subject to time slicing"), `SYSTEM_WORKQUEUE_PRIORITY`
  (-1: "any work handler, once started, won't be preempted by any other
  thread until finished"), `INIT_STACKS` (the 0xaa fill).
- `kernel/init.c`: `z_init_static_threads()` starts the `K_THREAD_DEFINE`
  threads, under a scheduler lock, just before `main()` is called.
- `kernel/timeout.c`: a relative timeout gets one more tick unless the CPU
  is at a tick edge (native_sim has 100 ticks a second).
- `kernel/timeslicing.c`: `slice_reset()` arms the slice with
  `z_add_timeout()`; right after a slice fired it asks for one tick less
  to cancel the "+1", so later slices are exactly 20 ms, but the first one
  (armed at start) gets the extra tick: in the `slices` run a runs 30 ms,
  then a and b swap every 20 ms. A job that ends exactly as a slice ends
  is logged when its thread next runs (a's job 3 at 90 ms).
- `include/zephyr/kernel/thread_stack.h` and
  `include/zephyr/arch/arm/arch.h`: without `CONFIG_USERSPACE`,
  `K_THREAD_STACK_DEFINE` is `K_KERNEL_STACK_DEFINE`, whose size is the
  stack plus `ARCH_KERNEL_STACK_RESERVED`, on ARM with
  `CONFIG_MPU_STACK_GUARD` the 64-byte MPU guard: the RAM report shows
  1088 bytes for each 1024-byte stack.
- `kernel/fatal.c`: the reason `K_ERR_STACK_CHK_FAIL` is printed as "Stack
  overflow".
- `boards/native/native_sim/cpu_wait.c`: `arch_busy_wait()` and
  `posix_cpu_hold()`.
- `arch/posix/core/thread.c`: native_sim threads run on pthread stacks, so
  stack figures mean little there.
- `subsys/debug/thread_analyzer/Kconfig` and `thread_analyzer.c`: depends
  on `!ARCH_POSIX`, selects `INIT_STACKS`; prints
  `" %-20s: STACK: unused %4zu usage %4zu / %4zu (%3zu %%); CPU: %3u %%"`.
- `boards/st/nucleo_f401re/nucleo_f401re_defconfig`: `CONFIG_ARM_MPU=y`,
  `CONFIG_HW_STACK_PROTECTION=y`.
- `arch/Kconfig` (`HW_STACK_PROTECTION`), `arch/arm/core/mpu/Kconfig`
  (`MPU_STACK_GUARD`).

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from
`/opt/zephyrproject`, with the app mounted under its own name,
`experiments/` as `/opt/zephyrproject/experiments` and the build folder as
`/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. Build logs are the output with the terminal colour
codes removed, nothing else changed. A native_sim program runs on a
terminal (`docker run -t`) for a fraction of a second up to a few
simulated seconds (`zephyr.exe --stop_at=N`); the carriage returns and
colour codes are removed. The time stamps are simulated time.

| Command (from `/opt/zephyrproject`) | Output kept here |
|---------|------------------|
| `west build -b native_sim two_threads`, run 3 s | `logs/two_threads_native_sim.log`, `.run.txt`, `generated/two_threads_native_sim/` |
| the same with `-- -DEXTRA_CONF_FILE=../experiments/shell.conf`, run 3 s, `kernel thread list` typed at 1.2 s (`--uart_stdinout`) | `logs/two_threads_shell_native_sim.log`, `.raw.txt`, `.run.txt` |
| `west build -b native_sim who_runs`, run 0.5 s | `logs/who_runs_native_sim.log`, `.run.txt` |
| `west build -b native_sim starve` (and with `busy_yields.conf`, `busy_sleeps.conf`), run 1.05 s each | `logs/starve_native_sim.*`, `logs/starve_yields_native_sim.*`, `logs/starve_sleeps_native_sim.*` |
| `west build -b native_sim slices` (and with `no_slicing.conf`, `loop_yields.conf`, `cooperative.conf`), run 0.3 s each | `logs/slices_native_sim.*`, `logs/slices_no_slicing_native_sim.*`, `logs/slices_yields_native_sim.*`, `logs/slices_cooperative_native_sim.*`, `generated/slices*/` |
| `west build -b nucleo_f401re` each app | `logs/*_nucleo_f401re.log`, `generated/two_threads_nucleo_f401re/`, `generated/who_runs_nucleo_f401re/` |
| `west build -d build -t ram_report` (the Nucleo build of `two_threads`) | `logs/two_threads_nucleo_f401re.ram_report.txt` |
| `west build -b nucleo_f401re two_threads -- -DEXTRA_CONF_FILE=../experiments/analyzer.conf` | `logs/two_threads_analyzer_nucleo_f401re.log`, `generated/two_threads_analyzer_nucleo_f401re/` |

- `generated/*/config-threads.txt` are the scheduling, stack and logging
  lines of the build's `.config` (`CONFIG_NUM_*_PRIORITIES`,
  `CONFIG_TIMESLICE*`, `CONFIG_SYS_CLOCK_TICKS_PER_SEC`,
  `CONFIG_HW_STACK_PROTECTION`, `CONFIG_MPU_STACK_GUARD`,
  `CONFIG_LOG_MODE*`...) as `grep -n` prints them, with their line
  numbers.
