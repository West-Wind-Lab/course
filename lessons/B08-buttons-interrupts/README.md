# B08: Buttons and interrupts

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below, and the waveforms of the emulated finger are drawn from the steps
table in `finger_sim.c`.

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
west build -p always -b native_sim lessons/B08-buttons-interrupts/button_irq -t run
```

You should see, among other lines:

```text
Waiting for the button on native_sim/native
press 1 at
in an interrupt: yes
```

```bash
west build -p always -b native_sim lessons/B08-buttons-interrupts/button_debounce -t run
```

You should see, among other lines:

```text
Waiting for the button on native_sim/native
press 2 at
```

```bash
west build -p always -b native_sim lessons/B08-buttons-interrupts/button_input -t run
```

You should see, among other lines:

```text
Waiting for keys on native_sim/native
key 11 pressed at
key 11 released at
```

**For the NUCLEO-F401RE** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b nucleo_f401re lessons/B08-buttons-interrupts/button_irq
west build -p always -b nucleo_f401re lessons/B08-buttons-interrupts/button_debounce
west build -p always -b nucleo_f401re lessons/B08-buttons-interrupts/button_input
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

**For the ESP32-DevKitC** (one at a time: each one goes into the folder `build`)

```bash
west build -p always -b esp32_devkitc/esp32/procpu lessons/B08-buttons-interrupts/button_irq
west build -p always -b esp32_devkitc/esp32/procpu lessons/B08-buttons-interrupts/button_debounce
west build -p always -b esp32_devkitc/esp32/procpu lessons/B08-buttons-interrupts/button_input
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
[B08-buttons-interrupts.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B08-buttons-interrupts.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B08-buttons-interrupts
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

Three apps, each one a folder that builds on its own:

| Path | What it is |
|------|------------|
| `button_irq/` | the button as an interrupt: `gpio_pin_interrupt_configure_dt` (`GPIO_INT_EDGE_TO_ACTIVE`), `gpio_init_callback`, `gpio_add_callback`; the callback counts, notes `k_is_in_isr()` and gives a semaphore, `main()` prints. No debouncing, on purpose. `prj.conf`: `CONFIG_GPIO=y` |
| `button_irq/Kconfig` | two options for the experiments, both off: `EXPERIMENT_SLEEP`, `EXPERIMENT_WAIT` (the `experiments()` function in `main.c`) |
| `button_debounce/` | the same button, debounced: the callback only calls `k_work_reschedule(&debounce, K_MSEC(30))`; the work item reads the pin and prints. `prj.conf`: `CONFIG_GPIO=y` |
| `button_input/` | the input subsystem: `INPUT_CALLBACK_DEFINE` and key events from the gpio-keys driver. `prj.conf`: `CONFIG_INPUT=y` |
| `*/src/finger_sim.c` | native_sim only (CMakeLists.txt adds it when `CONFIG_BOARD_NATIVE_SIM`): an emulated finger, a `k_timer` whose expiry function (the timer interrupt) plays a table of pin levels on the emulated button, two presses that bounce at both ends. The same file in the three apps |
| `*/boards/native_sim.overlay` | a button for native_sim on the emulated GPIO controller (pin 1, active high) in a `gpio-keys` node, with `zephyr,code = <INPUT_KEY_0>`, as `sw0` |
| `*/boards/native_sim.conf` | `CONFIG_SYS_CLOCK_TICKS_PER_SEC=10000`: native_sim's kernel ticks 100 times a second by default (`kernel/Kconfig`: `default 100 if QEMU_TARGET \|\| SOC_POSIX`), too coarse for a finger that moves in milliseconds |
| `*/boards/esp32_devkitc_esp32_procpu.overlay` | B07's overlay (an LED on GPIO 2, a push button on GPIO 4, pull-up, active low) with `zephyr,code = <INPUT_KEY_1>` added to the button |
| `experiments/sleep_in_callback.conf` | `CONFIG_EXPERIMENT_SLEEP=y` and `CONFIG_ASSERT=y`: `k_msleep(5)` in the callback |
| `experiments/wait_in_callback.conf` | `CONFIG_EXPERIMENT_WAIT=y`, assertions off: `k_sem_take(..., K_FOREVER)` in the callback |
| `firmware.toml` | the builds `tools/build_lesson.py` checks (the nine that must pass) |
| `capture.sh` | makes the logs and generated files below |

The Nucleo needs no overlay: its board file already has `sw0`, the blue
user button B1 (PC13, active low) in a `gpio-keys` node with
`zephyr,code = <INPUT_KEY_0>`.

## Zephyr v4.5.0, copied unchanged

Under `zephyr/`, at their upstream paths (tag v4.5.0, Apache-2.0 as their
headers say):

- `include/zephyr/drivers/gpio.h`: the `GPIO_INT_*` flags,
  `gpio_callback_handler_t`, `struct gpio_callback`, `gpio_init_callback`,
  `gpio_add_callback`, `gpio_pin_interrupt_configure_dt`.
- `include/zephyr/drivers/gpio/gpio_emul.h`: `gpio_emul_input_set`, which
  the finger calls.
- `drivers/input/input_gpio_keys.c`: the gpio-keys driver; its interrupt
  function only reschedules a delayable work item by
  `debounce_interval_ms`, and `gpio_keys_poll_pin` reports a key when the
  pin's state changed.
- `drivers/input/Kconfig.gpio_keys` (`INPUT_GPIO_KEYS`: default y, depends
  on `DT_HAS_GPIO_KEYS_ENABLED`, selects GPIO), `subsys/input/Kconfig`
  (`INPUT_MODE`: default `INPUT_MODE_THREAD`),
  `dts/bindings/input/gpio-keys.yaml` (`debounce-interval-ms`, default 30;
  `polling-mode`), `include/zephyr/input/input.h`.
- `samples/basic/button/src/main.c` and `prj.conf`: in 4.5 the button
  sample uses `INPUT_CALLBACK_DEFINE`.
- `kernel/sleep.c` (`z_impl_k_sleep_ticks` starts with
  `__ASSERT(!arch_is_in_isr(), "")`), `kernel/sched.c` (`z_pend_curr`
  refuses a blocking pend from an ISR with `k_panic()` in every build),
  `kernel/sem.c`.
- `drivers/console/uart_console.c`: `console_out` sends each character with
  `uart_poll_out`, which waits for it.
- `boards/native/native_sim/native_sim.dts` (`gpio0`, the emulated GPIO
  controller) and `boards/native/native_sim/irq_handler.c` (the interrupt
  handler raises `_kernel.cpus[0].nested`, so code run from an interrupt,
  such as a timer's expiry function, is in an ISR).
- `boards/st/nucleo_f401re/nucleo_f401re.dts`,
  `boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts`.

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from
`/opt/zephyrproject`, with the app mounted under its own name,
`experiments/` as `/opt/zephyrproject/experiments` and the build folder as
`/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. The logs are the output with the terminal colour
codes removed, nothing else changed. A native_sim program runs for 3
simulated seconds (`zephyr.exe --stop_at=3`) on a terminal (`docker run
-t`): written straight to a file, its own lines are buffered and the
runtime's "Exiting due to fatal error" (unbuffered) came out before the
error it reports. The terminal's carriage returns and colour codes are
removed.

In the wait run, the line `@ WEST_TOPDIR/zephyr/kernel/sched.c:533` names
the `k_panic()` call in `z_pend_curr` (assertions are off, so there is no
assertion message).

| Command (from `/opt/zephyrproject`) | Output kept here |
|---------|------------------|
| `west build -b native_sim button_irq`, then run | `logs/irq_native_sim.log`, `logs/irq_native_sim.run.txt` |
| `west build -b native_sim button_debounce`, then run | `logs/debounce_native_sim.log`, `logs/debounce_native_sim.run.txt` |
| `west build -b native_sim button_input`, then run | `logs/input_native_sim.log`, `logs/input_native_sim.run.txt`, `generated/input_native_sim/` |
| `west build -b native_sim button_irq -- -DEXTRA_CONF_FILE=../experiments/sleep_in_callback.conf`, then run (stops on purpose) | `logs/sleep_native_sim.log`, `logs/sleep_native_sim.run.txt` |
| `west build -b native_sim button_irq -- -DEXTRA_CONF_FILE=../experiments/wait_in_callback.conf`, then run (stops on purpose) | `logs/wait_native_sim.log`, `logs/wait_native_sim.run.txt` |
| `west build -b nucleo_f401re button_irq` (and `button_debounce`, `button_input`) | `logs/irq_nucleo_f401re.log`, `logs/debounce_nucleo_f401re.log`, `logs/input_nucleo_f401re.log`, `generated/input_nucleo_f401re/` |
| `west build -b esp32_devkitc/esp32/procpu button_irq` (and the other two) | `logs/irq_esp32.log`, `logs/debounce_esp32.log`, `logs/input_esp32.log`, `generated/input_esp32/` |

- `generated/*/zephyr.dts` are complete and unchanged.
- `generated/*/config-input.txt` are the lines of the build's `.config`
  that `grep -n` prints for `CONFIG_INPUT*` and the GPIO driver symbols,
  with their line numbers; `generated/*/config-assert.txt` the
  `CONFIG_ASSERT` and experiment lines.
