# B12: Timers and workqueues

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below, and the timelines are drawn from the time stamps of the runs.
Every line of these programs starts with `<inf> app: ` (or `<wrn> app: `); the
log panels leave the `<inf> app: ` out to fit the lines on one row, and their
title says so.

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
west build -p always -b native_sim lessons/B12-timers-workqueues/periodic -t run
```

You should see, among other lines:

```text
<inf> app: turn 1
<inf> app: turn 8
```

```bash
west build -p always -b native_sim lessons/B12-timers-workqueues/periodic -t run -- -DEXTRA_CONF_FILE=../experiments/timer.conf
```

You should see, among other lines:

```text
<inf> app: turn 1
<inf> app: turn 10
```

```bash
west build -p always -b native_sim lessons/B12-timers-workqueues/periodic -t run -- -DEXTRA_CONF_FILE=../experiments/slow.conf
```

You should see, among other lines:

```text
<wrn> app: missed 1
```

```bash
west build -p always -b native_sim lessons/B12-timers-workqueues/deferred -t run
```

You should see, among other lines:

```text
<inf> app: blink 1 in sysworkq, ignored 0
```

```bash
west build -p always -b native_sim lessons/B12-timers-workqueues/deferred -t run -- -DEXTRA_CONF_FILE=../experiments/slow_item.conf
```

You should see, among other lines:

```text
<inf> app: report: start in sysworkq
<inf> app: report: done
```

```bash
west build -p always -b native_sim lessons/B12-timers-workqueues/deferred -t run -- -DEXTRA_CONF_FILE=../experiments/own_queue.conf
```

You should see, among other lines:

```text
<inf> app: report: start in slow_q
<inf> app: report: done
```

```bash
west build -p always -b native_sim lessons/B12-timers-workqueues/bounce -t run
```

You should see, among other lines:

```text
<inf> app: edge 5
<inf> app: settled: runs
```

```bash
west build -p always -b native_sim lessons/B12-timers-workqueues/bounce -t run -- -DEXTRA_CONF_FILE=../experiments/schedule.conf
```

You should see, among other lines:

```text
<inf> app: edge 5
<inf> app: settled: runs
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/B12-timers-workqueues/periodic
west build -p always -b nucleo_f401re lessons/B12-timers-workqueues/deferred
west build -p always -b nucleo_f401re lessons/B12-timers-workqueues/bounce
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
[B12-timers-workqueues.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B12-timers-workqueues.zip)
has the finished programs for the NUCLEO-F401RE, and a text that says how to
put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B12-timers-workqueues
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

Three apps, each one a folder that builds on its own:

| Path | What it is |
|------|------------|
| `periodic/` | the thread `periodic` (priority 7) logs `turn N` and works `CONFIG_PERIODIC_WORK_MS` (30). With `CONFIG_PERIODIC_SLEEP` (the default) it then sleeps 100 ms; with `CONFIG_PERIODIC_TIMER` it starts the `k_timer` `period` (100 ms, every 100 ms) and waits for it with `k_timer_status_sync()` before each turn, logging a warning when more than one expiry has passed |
| `deferred/` | the timer `beat` (every 100 ms) submits the work item `blink` from its expiry function; `blink` logs its count, the thread it runs in and how many submits found it still queued. With `CONFIG_DEFERRED_SLOW_MS` the third expiry also submits `report`, a job of that many milliseconds, to the system work queue, or with `CONFIG_DEFERRED_OWN_QUEUE` to `slow_q`, a queue started by `main()` at priority 10 |
| `bounce/` | the thread `bouncer` plays a bouncing contact: edges at 0, 10, 20, 35 and 50 ms, each calling `k_work_reschedule()` (or `k_work_schedule()`, `CONFIG_BOUNCE_SCHEDULE`) for the delayable work item `settled`, 30 ms |
| `experiments/timer.conf`, `slow.conf` | `periodic` with the timer; with the timer and 130 ms of work a turn |
| `experiments/slow_item.conf`, `own_queue.conf` | `deferred` with a 250 ms report on the system work queue, or on its own queue |
| `experiments/schedule.conf` | `bounce` with `k_work_schedule()` |
| `firmware.toml` | the builds `tools/build_lesson.py` checks |
| `capture.sh` | makes the logs and generated files below, and copies the Zephyr files |

The apps keep the processor busy with `work()`, `k_busy_wait(1000)` a
millisecond at a time, as in lessons B10 and B11: native_sim runs code in no
simulated time. They set `CONFIG_LOG_MODE_IMMEDIATE=y` (B09). `deferred` sets
`CONFIG_THREAD_NAME=y` so that `k_thread_name_get()` has names to give.

What the runs show, and why (native_sim's tick is 10 ms):

- `periodic`, sleeping: a turn every 140 ms. A relative timeout is
  rounded up to whole ticks and gets one more (`kernel/timeout.c` adds a
  tick so that a timeout started part way through a tick still lasts the
  whole time asked for): 30 ms of work, then
  `k_msleep(100)` = 11 ticks.
- `periodic` with the timer: the first expiry is a relative timeout too
  (110 ms); after that, `kernel/timer.c` adds each period to when the
  expiry was due, not to when it ran ("a regular stride from where we
  'should' have run"), so the turns stay 100 ms apart.
- `periodic` with 130 ms of work: each turn starts when the last ends;
  when two expiries fall in one turn, `k_timer_status_sync()` returns 2
  ("the number of times it has expired since its status was last read")
  and the thread logs `missed 1`, at 630 ms and 1020 ms.
- `deferred` with the long report: the system work queue runs one item at
  a time, at priority -1 (cooperative, `CONFIG_SYSTEM_WORKQUEUE_PRIORITY`).
  The submit at 410 ms queues `blink`; the one at 510 ms finds it still
  queued, so `k_work_submit()` returns 0 ("work was already submitted to a
  queue") and nothing is added. `blink` runs once, at 560 ms, when the
  report is done.
- `deferred` on its own queue: `sysworkq` (-1) preempts `slow_q` (10), so
  `blink` runs on every beat; the report still ends at 560 ms.
- `bounce`: `k_work_reschedule()` moves the deadline at each edge, so
  `settled` runs once, at 90 ms (50 ms + 3 ticks + 1). `k_work_schedule()`
  keeps a deadline that is set (returns 0, "work was already scheduled or
  submitted"),
  so `settled` runs at 40 ms (0 + 3 ticks + 1), between edges 4 and 5,
  and again at 90 ms after edge 5 schedules it once more.

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (tag v4.5.0, Apache-2.0 as their
headers say), copied by `capture.sh` from the image:

- `include/zephyr/kernel.h`: `K_TIMER_DEFINE`, `k_timer_start()`,
  `k_timer_status_sync()` ("blocks the calling thread until the timer's
  status is non-zero", "Calling this routine resets the timer's status to
  zero", "must not be used by interrupt handlers"), `K_WORK_DEFINE`,
  `k_work_submit()` and its return values, `k_work_queue_start()` and
  `struct k_work_queue_config`, `K_WORK_DELAYABLE_DEFINE`,
  `k_work_schedule()`, `k_work_reschedule()`.
- `kernel/timer.c`: the periodic timer's next expiry, "a regular stride
  from where we 'should' have run".
- `kernel/work.c`: an item that is already queued is not queued again
  (`K_WORK_QUEUED_BIT`); the queue's thread runs one item at a time.
- `kernel/system_work_q.c`: the system work queue, a thread named
  `sysworkq` with `CONFIG_SYSTEM_WORKQUEUE_STACK_SIZE` and
  `_PRIORITY`.
- `kernel/Kconfig`: `SYSTEM_WORKQUEUE_STACK_SIZE` (1024),
  `SYSTEM_WORKQUEUE_PRIORITY` (-1: "the lowest cooperative priority. This
  means that any work handler, once started, won't be preempted by any
  other thread until finished").

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from
`/opt/zephyrproject`, with the app mounted under its own name,
`experiments/` as `/opt/zephyrproject/experiments` and the build folder
as `/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. Build logs are the output with the terminal colour
codes removed, nothing else changed. A native_sim program runs on a
terminal (`docker run -t`) for 0.2 s or 1.05 simulated seconds
(`zephyr.exe --stop_at=N`); the carriage returns and colour codes are
removed. The time stamps are simulated time.

| Command (from `/opt/zephyrproject`) | Output kept here |
|---------|------------------|
| `west build -b native_sim periodic` (and with `timer.conf`, `slow.conf`), run 1.05 s each | `logs/periodic_native_sim.*`, `logs/periodic_timer_native_sim.*`, `logs/periodic_slow_native_sim.*` |
| `west build -b native_sim deferred` (and with `slow_item.conf`, `own_queue.conf`), run 1.05 s each | `logs/deferred_native_sim.*`, `logs/deferred_slow_item_native_sim.*`, `logs/deferred_own_queue_native_sim.*` |
| `west build -b native_sim bounce` (and with `schedule.conf`), run 0.2 s each | `logs/bounce_native_sim.*`, `logs/bounce_schedule_native_sim.*` |
| `west build -b nucleo_f401re` each app | `logs/*_nucleo_f401re.log` |

- `generated/*/config-timers.txt` are the tick, timeout, work queue,
  thread name, logging and app lines of the build's `.config`, as
  `grep -n` prints them, with their line numbers.

To make them again: `bash lessons/B12-timers-workqueues/capture.sh` from the
repository root.
