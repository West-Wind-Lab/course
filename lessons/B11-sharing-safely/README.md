# B11: Sharing safely, semaphores and mutexes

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
west build -p always -b native_sim lessons/B11-sharing-safely/race -t run
```

You should see, among other lines:

```text
<inf> app: a: 0 -> 1
<inf> app: a: done
<inf> app: b: done
<inf> app: main: counter = 
```

```bash
west build -p always -b native_sim lessons/B11-sharing-safely/race -t run -- -DEXTRA_CONF_FILE=../experiments/mutex.conf
```

You should see, among other lines:

```text
<inf> app: main: counter = 100, expected 100
```

```bash
west build -p always -b native_sim lessons/B11-sharing-safely/race -t run -- -DEXTRA_CONF_FILE=../experiments/atomic.conf
```

You should see, among other lines:

```text
<inf> app: main: counter = 100, expected 100
```

```bash
west build -p always -b native_sim lessons/B11-sharing-safely/signal -t run
```

You should see, among other lines:

```text
<inf> app: consumer: sample 1 (made 1, waiting 0, lost 0)
```

```bash
west build -p always -b native_sim lessons/B11-sharing-safely/inversion -t run
```

You should see, among other lines:

```text
<inf> app: low: has the lock
<inf> app: high: wants the lock
<inf> app: medium: start, needs no lock
<inf> app: high: done
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/B11-sharing-safely/race
west build -p always -b nucleo_f401re lessons/B11-sharing-safely/signal
west build -p always -b nucleo_f401re lessons/B11-sharing-safely/inversion
west build -p always -b nucleo_f401re lessons/B11-sharing-safely/increment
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
[B11-sharing-safely.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B11-sharing-safely.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B11-sharing-safely
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

Four apps, each one a folder that builds on its own:

| Path | What it is |
|------|------------|
| `race/` | threads `a` and `b`, both at priority 7, each call `add()` fifty times; `main()` joins them (`k_thread_join()`) and logs the total. `add()` is chosen by `Kconfig` (`CONFIG_RACE_NONE`, `_MUTEX`, `_ATOMIC`) and `CMakeLists.txt` builds the matching file |
| `race/src/add_plain.c` | read the counter, `work(3)`, write the value + 1, log it: no protection |
| `race/src/add_mutex.c` | the same three steps between `k_mutex_lock()` and `k_mutex_unlock()` |
| `race/src/add_atomic.c` | `work(3)`, then `atomic_inc()` |
| `signal/` | the timer `sampler` (`k_timer`, every 100 ms) gives the semaphore `ready` from its expiry function (interrupt context); the thread `consumer` takes it and works `CONFIG_SIGNAL_WORK_MS` (30) per sample. `CONFIG_SIGNAL_LIMIT` (1) is the semaphore's limit; a give at the limit is counted as lost |
| `inversion/` | `low` (priority 9) takes the lock and works 60 ms holding it; `high` (5, started 10 ms late) needs the lock; `medium` (7, started 20 ms late) works 100 ms without it. The lock is a mutex, or a semaphore with `CONFIG_INVERSION_SEMAPHORE` |
| `increment/` | `plain_increment()` (`counter++`) and `atomic_increment()` (`atomic_inc()`), kept as functions to read their machine code; built for the Nucleo only |
| `experiments/mutex.conf`, `atomic.conf` | `race` with a mutex, or with an atomic counter |
| `experiments/slow.conf`, `slow_counted.conf` | `signal` with 250 ms per sample, limit 1 or 10 |
| `experiments/semaphore_lock.conf` | `inversion` with a semaphore as the lock |
| `firmware.toml` | the builds `tools/build_lesson.py` checks |
| `capture.sh` | makes the logs and generated files below |

`race`, `signal` and `inversion` keep the processor busy with `work()`,
`k_busy_wait(1000)` a millisecond at a time, as in lesson B10: native_sim runs
code in no simulated time, and its `k_busy_wait()` holds the simulated CPU
until the time has passed while other threads may preempt it. They set
`CONFIG_LOG_MODE_IMMEDIATE=y` (B09): deferred logging's thread, at priority
14, would wait behind theirs.

What the runs show, and why:

- `race`: time slices of 20 ms (the first one 30 ms, lesson B10). An addition
  that has read the counter when its slice ends writes its stale value when
  its thread runs again; everything the other thread added meanwhile is lost.
  At the first switch, `a` has read 9; `b` takes the counter to 15; `a` then
  writes 10.
- `race` with the mutex: at the first switch `a` holds the lock, so `b`
  tries it and waits; `a` finishes, and `k_mutex_unlock()` hands the
  mutex straight to the waiting thread (`kernel/mutex.c`), so from then on
  they alternate, one addition each.
- `signal`: a give at the limit changes nothing (`k_sem_give()`: "unless
  the semaphore is already at its maximum permitted count").
- `inversion`: with a semaphore, `medium` takes the processor from `low`
  while `high` waits for the lock; with a mutex, `low` runs at `high`'s
  priority while `high` waits (priority inheritance), so `medium` waits
  until `high` is done.

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (tag v4.5.0, Apache-2.0 as their
headers say):

- `include/zephyr/kernel.h`: `K_MUTEX_DEFINE`, `k_mutex_lock()` ("If the
  mutex is locked by another thread, the calling thread waits"; return
  values 0, -EBUSY, -EAGAIN), `k_mutex_unlock()` ("The mutex must already
  be locked by the calling thread", "Mutexes may not be unlocked in ISRs,
  as mutexes must only be manipulated in thread context due to ownership
  and priority inheritance semantics"), `K_SEM_DEFINE`, `k_sem_give()`,
  `k_sem_take()`, `k_sem_count_get()`, `k_thread_join()`,
  `k_thread_priority_get()`.
- `kernel/mutex.c`: "Mutexes implement a priority inheritance algorithm
  that boosts the priority level of the owning thread to match the
  priority level of the highest priority thread waiting on any mutex it
  holds"; `k_mutex_unlock()` gives the mutex to the first waiting thread.
- `kernel/sem.c`: give and take.
- `kernel/timer.c`: a `k_timer`'s expiry function runs in the timer
  interrupt.
- `kernel/timeslicing.c`: the 20 ms slices (lesson B10).
- `kernel/Kconfig`: `PRIORITY_CEILING` (-128: no ceiling in practice).
- `include/zephyr/sys/atomic.h`, `atomic_builtin.h`: `atomic_inc()` is
  the compiler's `__atomic_fetch_add()`, an exclusive load and store loop
  on the Cortex-M4.

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from
`/opt/zephyrproject`, with the app mounted under its own name,
`experiments/` as `/opt/zephyrproject/experiments` and the build folder
as `/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. Build logs are the output with the terminal colour
codes removed, nothing else changed. A native_sim program runs on a
terminal (`docker run -t`) for a fraction of a second up to about a
simulated second (`zephyr.exe --stop_at=N`); the carriage returns and
colour codes are removed. The time stamps are simulated time.

| Command (from `/opt/zephyrproject`) | Output kept here |
|---------|------------------|
| `west build -b native_sim race` (and with `mutex.conf`, `atomic.conf`), run 0.5 s each | `logs/race_native_sim.*`, `logs/race_mutex_native_sim.*`, `logs/race_atomic_native_sim.*` |
| `west build -b native_sim signal` (and with `slow.conf`, `slow_counted.conf`), run 1.05 s each | `logs/signal_native_sim.*`, `logs/signal_slow_native_sim.*`, `logs/signal_slow_counted_native_sim.*` |
| `west build -b native_sim inversion` (and with `semaphore_lock.conf`), run 0.3 s each | `logs/inversion_native_sim.*`, `logs/inversion_semaphore_native_sim.*` |
| `west build -b nucleo_f401re` each app | `logs/*_nucleo_f401re.log` |
| `arm-zephyr-eabi-objdump -d --no-show-raw-insn --disassemble=plain_increment build/zephyr/zephyr.elf`, then the same with `--disassemble=atomic_increment` (objdump keeps only the last `--disassemble=`, so one run each; the Nucleo build of `increment`) | `logs/increment_nucleo_f401re.disassembly.txt` |

- `generated/*/config-sharing.txt` are the slicing, tick, atomic and
  logging lines of the build's `.config`, as `grep -n` prints them, with
  their line numbers.

To make them again: `bash lessons/B11-sharing-safely/capture.sh` from the
repository root.
