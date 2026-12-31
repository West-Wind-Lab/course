# B13: UART, two boards talking

What is on screen in the video is what is here. Nothing on screen is typed by
hand: file excerpts, generated files and terminal lines all come from the
files below. Every line of these programs starts with `<inf> app: ` (or `<wrn>
app: `); the log panels leave the `<inf> app: ` out to fit the lines on one
row, and their title says so.

## Run it with Docker

You need no Zephyr installation: [the README at the top](../../README.md) says
how to make the image `westwind`, once. Start it from the top of this
repository:

```bash
docker run -it --rm -v .:/work westwind
```

Then, in the container:

**On your computer, in the simulator:** two programs talk, like two boards joined by a wire. Build both, then
run them together:

```bash
west build -p always -b native_sim -d build/answer lessons/B13-uart-two-boards/talk
west build -p always -b native_sim -d build/ask lessons/B13-uart-two-boards/talk -- '-DEXTRA_CONF_FILE=../experiments/ask.conf;../experiments/irq.conf' -DEXTRA_DTC_OVERLAY_FILE=../experiments/tty.overlay
bash lessons/B13-uart-two-boards/pair.sh build/answer build/ask
cat build/answer/run.txt build/ask/run.txt
```

You should see, among other lines:

```text
got "ping 5"
got "pong 5" after
```

**For the NUCLEO-F401RE**

```bash
west build -p always -b nucleo_f401re lessons/B13-uart-two-boards/talk -- '-DEXTRA_CONF_FILE=../experiments/ask.conf;../experiments/irq.conf'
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
west build -p always -b esp32_devkitc/esp32/procpu lessons/B13-uart-two-boards/talk
west build -p always -b esp32_devkitc/esp32/procpu lessons/B13-uart-two-boards/talk -- -DEXTRA_CONF_FILE=../experiments/irq.conf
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

Both boards can be in one container: start it with both ports, `--device /dev/bus/usb --device /dev/ttyUSB0`, then
build and flash one after the other. The wires between them are described below.

**Without building anything:**
[B13-uart-two-boards.zip](https://github.com/West-Wind-Lab/course/releases/latest/download/B13-uart-two-boards.zip)
has the finished programs for the NUCLEO-F401RE and the ESP32-DevKitC, and a
text that says how to put them on the board
([more](../../README.md#download-the-finished-programs)).

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B13-uart-two-boards
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## Written for the video

One app, `talk/`, for both ends of the line and every board:

| Path | What it is |
|------|------------|
| `talk/src/main.c` | the UART aliased `peer` in devicetree; `line_send()` (each byte with `uart_poll_out()`, then `'\n'`); with `CONFIG_TALK_ASK` the asking end: `ping 1` to `ping 5` (`CONFIG_TALK_COUNT`), each answer awaited and timed, 200 ms apart, or with `CONFIG_TALK_BURST` all at once; otherwise the answering end: `pong N` for each `ping N`, after `CONFIG_TALK_WORK_MS` of work |
| `talk/src/line.h` | `LINE_SIZE` (32 bytes with the `'\0'`), `line_send()`, `line_init()`, `line_read()` |
| `talk/src/line_polled.c` | `CONFIG_TALK_RX_POLLED` (the default): `uart_poll_in()` in a loop, `k_msleep(1)` when no byte has come, the empty polls counted and logged with each line |
| `talk/src/line_irq.c` | `CONFIG_TALK_RX_IRQ`: the interrupt-driven API as in Zephyr's `samples/drivers/uart/echo_bot`; the callback reads every byte with `uart_fifo_read()` and puts whole lines in the message queue `lines` (`CONFIG_TALK_QUEUE_LINES`, 4) with `K_NO_WAIT`, counting the lines it cannot put; `line_read()` waits in `k_msgq_get()` and logs the count when it is not zero |
| `talk/CMakeLists.txt` | compiles one of the two `line_*.c`, as Kconfig chose |
| `talk/boards/nucleo_f401re.overlay` | `peer` = USART1, moved from PB6/PB7 (the board file's pins; PB7 is not on the Arduino header) to PA9 (D8, TX) and PA10 (D2, RX) |
| `talk/boards/esp32_devkitc_esp32_procpu.overlay` | `peer` = UART2, on GPIO17 (TX) and GPIO16 (RX) as the board file sets them, turned on (`status = "okay"`) |
| `talk/boards/native_sim.overlay` | `peer` = `uart1`, turned on: a native PTY UART, which opens a Linux pseudo-terminal |
| `experiments/tty.overlay` | the asking program on native_sim: `peer` = a `zephyr,native-tty-uart` node, `peer_tty`, which opens the answering program's pseudo-terminal as a host serial port (`--peer_tty_port=/dev/pts/N`) |
| `experiments/ask.conf`, `irq.conf`, `burst.conf`, `slow.conf` | the asking end; interrupts; all pings at once; the answering end with interrupts, 50 ms of work per line and room for 2 lines |
| `pair.sh` | runs two native_sim builds joined by the pseudo-terminal: the answering one first, then the asking one with its `peer_tty` on the terminal the first one printed; each on a terminal of its own (`script`), so its output keeps its order |
| `firmware.toml` | the builds `tools/build_lesson.py` checks; the native_sim pairs run through `pair.sh` (`peer` in `tools/build_lesson.py`) |
| `capture.sh` | makes the logs and generated files below, and copies the Zephyr files |

To try it on native_sim (in the container, from this lesson's folder):

```
west build -b native_sim -d build-answer talk
west build -b native_sim -d build-ask talk -- \
  -DEXTRA_CONF_FILE="../experiments/ask.conf;../experiments/irq.conf" \
  -DEXTRA_DTC_OVERLAY_FILE=../experiments/tty.overlay
bash pair.sh build-answer build-ask
```

On the boards, the Nucleo asks with interrupts (`ask.conf` and
`irq.conf`), the ESP32 answers (no extra file: polled; or `irq.conf`).
Wires: Nucleo D8 to ESP32 GPIO16, ESP32 GPIO17 to Nucleo D2, GND to GND;
both boards work at 3.3 V, so no level shifter; each keeps its own USB
cable (power, and its console: USART2 through the ST-LINK on the Nucleo,
UART0 on the ESP32). On an ESP32 board with a WROVER module, GPIO16 and
GPIO17 belong to the PSRAM: use two other pins in the overlay.

What the runs show, and why (native_sim's tick is 10 ms; the two programs'
clocks start a few tens of milliseconds apart, so their time stamps do not
line up):

- Polled: the answering program polls every 20 ms (`k_msleep(1)` is two
  ticks, as in B12: one tick rounded up and one more), and a ping comes
  every 240 ms, so it logs `12 empty polls` before each line. On the
  Nucleo (10000 ticks a second) `k_msleep(1)` is 1.1 ms: about 200 polls
  per line.
- The round trips are 20 to 30 ms on native_sim: ticks, and the emulated
  interrupt's thread, not the wire. On the wire, a byte is 10 bits at
  115200 baud, 86.8 µs; a ping and its pong (14 bytes) take 1.2 ms.
- With interrupts, the answering program logs the same lines at the same
  times, and no empty polls. native_sim has no UART hardware: its PTY
  driver emulates the interrupts with a thread that looks at the terminal
  (`uart_native_pty.c`: "Emulate uart interrupts using a polling thread",
  `K_MSEC(10)` between looks).
- The burst to the polled program: all five answered, `0 empty polls`
  between them. The Linux pseudo-terminal holds kilobytes, so polling
  loses nothing on native_sim.
- The burst to the slow program (interrupts, 50 ms per line, 2 lines of
  queue): the first line goes straight to the thread waiting in
  `k_msgq_get()` (a put with a waiting reader hands the message over and
  takes no slot), the next two fill the queue, the last two are dropped:
  `2 lines dropped: the queue was full`, and only three pongs come back.

What the Nucleo would do with the polled program (not run on a board: from
the hardware and the driver): the STM32F401's USART has one receive data
register and no FIFO. A byte that completes while the previous one is
still there sets the overrun flag and is lost. A line arrives in 0.6 ms
and the polled loop sleeps 1.1 ms, so most of each line is lost. Worse,
`uart_stm32.c`'s poll_in clears the overrun flag first, and on the F4
that is done by reading SR and then DR (`LL_USART_ClearFlag_ORE()` in the
F4 HAL), which throws away the byte that was kept. The ESP32's UART has a
128-byte receive FIFO (`SOC_UART_FIFO_LEN`), so the same loop works there.
With interrupts, the Nucleo's driver runs the callback for every byte (its
RXNE interrupt), and the ESP32's when 22 bytes are in the FIFO
(`CONFIG_UART_ESP32_RX_FIFO_THRESH`, 0x16) or when the line has been quiet
for a while (its RX timeout interrupt).

## Zephyr v4.5.0 and its modules, copied unchanged

Under `zephyr/` and `modules/`, at their upstream paths (Zephyr tag
v4.5.0 and the module revisions its west manifest pins, under the licences
their headers say), copied by `capture.sh` from the image:

- `zephyr/include/zephyr/drivers/uart.h`: `uart_poll_in()` ("0 A
  character arrived", "-1 No character was available to read"),
  `uart_poll_out()`, `uart_irq_callback_user_data_set()`,
  `uart_irq_rx_enable()`, `uart_irq_update()` ("should be called the first
  thing in the ISR"), `uart_irq_rx_ready()`, `uart_fifo_read()`.
- `zephyr/drivers/serial/uart_stm32.c`: poll_in, which clears the overrun
  flag before it reads.
- `zephyr/drivers/serial/uart_esp32.c`: poll_in (reads the FIFO when it
  holds a byte); `uart_esp32_irq_rx_enable()`, which turns on the FIFO-full
  and timeout interrupts.
- `zephyr/drivers/serial/Kconfig.esp32`: `UART_ESP32_RX_FIFO_THRESH`,
  default 0x16.
- `zephyr/drivers/serial/uart_native_pty.c`, `uart_native_tty.c`: the two
  native_sim UARTs, and their polling threads that emulate interrupts.
- `zephyr/samples/drivers/uart/echo_bot/src/main.c`: the interrupt
  callback `line_irq.c` follows.
- `zephyr/boards/st/nucleo_f401re/nucleo_f401re.dts`: `usart1` on PB6/PB7,
  `usart2` (the console) on PA2/PA3; `arduino_r3_connector.dtsi`: D2 is
  PA10, D8 is PA9.
- `zephyr/boards/espressif/esp32_devkitc/esp32_devkitc_procpu.dts` and
  `esp32_devkitc-pinctrl.dtsi`: `uart2` with `uart2_default`, GPIO17 TX and
  GPIO16 RX.
- `modules/hal/stm32/dts/st/f4/stm32f401r(d-e)tx-pinctrl.dtsi`:
  `usart1_tx_pa9`, `usart1_rx_pa10`.
- `modules/hal/stm32/stm32cube/stm32f4xx/drivers/include/stm32f4xx_ll_usart.h`:
  `LL_USART_ClearFlag_ORE()`, "a read access to the USARTx_SR register
  followed by a read access to the USARTx_DR register".
- `modules/hal/espressif/components/soc/esp32/include/soc/soc_caps.h`:
  `SOC_UART_FIFO_LEN` (128).

## Made by real builds (Docker image)

`capture.sh` runs every build in `westwind` from
`/opt/zephyrproject`, with the app mounted as `talk`, `experiments/` as
`/opt/zephyrproject/experiments` and the build folder as
`/opt/zephyrproject/build`, so the paths in the logs read like a user's
workspace application. Build logs are the output with the terminal colour
codes removed, nothing else changed. Each pair runs through `pair.sh`: the
asking program 1.5 simulated seconds, the answering one 2.5; their colour
codes and carriage returns are removed. The time stamps are simulated
time.

| Builds | Runs (pair.sh) | Output kept here |
|--------|----------------|------------------|
| `answer_native_sim` (polled), `answer_irq_native_sim` (`irq.conf`), `answer_slow_native_sim` (`slow.conf`) | | `logs/answer*_native_sim.log` |
| `ask_native_sim` (`ask.conf`, `irq.conf`, `tty.overlay`), `ask_burst_native_sim` (and `burst.conf`) | | `logs/ask*_native_sim.log` |
| | `answer_native_sim` with `ask_native_sim` | `logs/polled-answer.run.txt`, `logs/polled-ask.run.txt` |
| | `answer_irq_native_sim` with `ask_native_sim` | `logs/irq-*.run.txt` |
| | `answer_native_sim` with `ask_burst_native_sim` | `logs/burst-*.run.txt` |
| | `answer_slow_native_sim` with `ask_burst_native_sim` | `logs/slow-*.run.txt` |
| `ask_nucleo_f401re` (`ask.conf`, `irq.conf`), `answer_esp32`, `answer_irq_esp32` (`irq.conf`) | | `logs/ask_nucleo_f401re.log`, `logs/answer*_esp32.log` |

- `generated/*/config-uart.txt` are the tick, serial, UART driver, logging
  and app lines of the build's `.config`, as `grep -n` prints them, with
  their line numbers.
- `generated/*/zephyr.dts` are the final devicetrees of the Nucleo, ESP32
  and asking native_sim builds.

To make them again: `bash lessons/B13-uart-two-boards/capture.sh` from the
repository root.
