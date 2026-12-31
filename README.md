# West Wind Lab: Zephyr RTOS, step by step (course code)

The code of the West Wind Lab video lessons, one folder per lesson, with a Docker image in which every
example builds. The examples use Zephyr 4.5.0 and run in a simulator on your computer (`native_sim`), on a
NUCLEO-F401RE and on an ESP32-DevKitC. For these two boards you can also [download them finished](#download-the-finished-programs).

## Start with Docker

You need [Docker](https://docs.docker.com/get-started/get-docker/) (23 or newer) and git, and nothing
else: Zephyr, its tools and the compilers are in the image. It takes 9.2 GB of disk space.

In a terminal, in the folder where you keep your projects:

```bash
git clone https://github.com/West-Wind-Lab/course.git zephyr-course
cd zephyr-course
docker build -t westwind docker
docker run -it --rm -v .:/work westwind
```

The last one opens a shell in the container. There:

```bash
west build -b native_sim lessons/B02-install-zephyr/hello_world -t run
```

| Command | What it does |
|---|---|
| `docker build -t westwind docker` | makes the image `westwind` from `docker/Dockerfile`, once: it downloads Zephyr 4.5.0, the compilers for both boards and the tools of all lessons, about 1 GB. That took 4 minutes on our laptop with a fast connection |
| `docker run -it --rm -v .:/work westwind` | starts a container with a shell in it. This folder is `/work` inside, so what you change and build stays on your computer; `--rm` removes the container when you leave it with `exit` |
| `west build -b native_sim ... -t run` | builds the program for the simulator and runs it. It prints `Hello World! native_sim/native`; `Ctrl+C` stops it |

Edit the files with the editor you have, on your computer, and build in the container. Or do both in VS Code:

## Everything in VS Code

[VS Code](https://code.visualstudio.com/) can work inside the container: the files, the terminal and the build
in one window, without the commands above. The end of lesson B02 shows it.

1. Install VS Code on your computer (not in the container), and in it the extension
   [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
   from Microsoft.
2. **File > Open Folder...**: this folder. VS Code finds `.devcontainer/devcontainer.json` and asks in the lower
   right corner: **Reopen in Container**. If the question is gone, the bell in that corner has it, and so has
   `F1`, "Dev Containers: Reopen in Container".
3. It wants to know whether you trust these files, because they decide what runs: `docker/Dockerfile` is the
   recipe of the image, and `.devcontainer/devcontainer.json` says what the container gets.
4. The first time it makes the image, which takes some minutes; later the window is there in about ten seconds.
   Then the lower left corner says "Dev Container: West Wind Lab", and the terminal is the container's,
   `(docker) /work$`. Every command of the lessons works there.

**Build and run with three keys.** Open a file of a program, such as
`lessons/B02-install-zephyr/hello_world/src/main.c`, press `Ctrl+Shift+B` (on a Mac `Cmd+Shift+B`) and choose the
board. With "the simulator" the program runs, too; `Ctrl+C` stops it (an emulated board: `Ctrl+A`, then `X`). A mistake
is marked in the file. `tools/app.py` does the work and writes out each `west` command that it uses.

**Put it on a board:** Terminal > Run Task... > **Flash**. On Linux the container needs your ports first: one line
of `.devcontainer/devcontainer.json`, now a comment, gives them to it. On Windows and Mac flash from your own system
([Put a program on a board](#put-a-program-on-a-board)).

The NUCLEO-F401RE also needs a rules file on a Linux computer, once, or only root may write to its debugger (lesson
B03 explains it). The container has the file. In VS Code's terminal, copy it into your folder:

```bash
cp /opt/zephyr-sdk-1.0.1/hosttools/sysroots/x86_64-pokysdk-linux/usr/share/openocd/contrib/60-openocd.rules .
```

Then, in a terminal of your computer, in the same folder; unplug the board afterwards and plug it in again:

```bash
sudo cp 60-openocd.rules /etc/udev/rules.d
sudo udevadm control --reload
```

The ESP32 needs none on Ubuntu. If Flash says that the container may not write to `/dev/ttyUSB0`, your Linux gives
serial ports to another group; `sudo chmod a+rw /dev/ttyUSB0` on your computer opens it until you unplug the board.

**On Apple silicon** add `"options": ["--platform=linux/amd64"]` to `"build"` in `.devcontainer/devcontainer.json`,
and the line `"runArgs": ["--platform=linux/amd64"],` below it. "The simulator" is then the one of 64 bits. Like the lines
for a Mac below, we have not tested it.

## More about the container

**One program after another.** The folder `build` holds one build. For another program or another board add
`-p always`, which starts afresh; the commands in the lessons have it.

**An emulated board** has other keys than the simulator: `Ctrl+A`, then `X`, stops it. Where a lesson says
`timeout 5`, it stops by itself after five seconds, and `< /dev/null` keeps it off your keyboard until then.

**A second terminal** in the same container, for example for GDB:

```bash
docker ps                       # its name is in the last column
docker exec -it NAME shell
```

**A lesson that needs more** (a network, a broker, a display) says so in its README, under "Run it with
Docker", with the whole command.

### Linux, Windows and Mac

- **Linux:** as above. What you build belongs to you, not to root. If `docker` asks for more rights, see
  Docker's page [Manage Docker as a non-root user](https://docs.docker.com/engine/install/linux-postinstall/).
- **Windows:** Docker Desktop, and the commands above in PowerShell. Cloning into the Linux file system of
  WSL 2 makes builds faster than a folder on `C:`. We have not tested Windows ourselves.
- **Mac:** Docker Desktop. The image is for x86-64 processors. On a Mac with an Intel processor use the
  commands above. On Apple silicon, Docker has to emulate that processor, and the simulator has to be the
  64-bit one. We have not tested a Mac ourselves:

  ```bash
  docker build --platform linux/amd64 -t westwind docker
  docker run --platform linux/amd64 -it --rm -v .:/work westwind
  west build -b native_sim/native/64 lessons/B02-install-zephyr/hello_world -t run
  ```

  Use `native_sim/native/64` in place of `native_sim` in the lessons, too. Some programs have files of their
  own for the simulator, in their folder `boards`. The 64-bit one does not look for them, so name them:

  ```bash
  west build -p always -b native_sim/native/64 lessons/B08-buttons-interrupts/button_irq -t run -- \
    -DEXTRA_DTC_OVERLAY_FILE=boards/native_sim.overlay -DEXTRA_CONF_FILE=boards/native_sim.conf
  ```

## Put a program on a board

Each lesson's README has the lines for its own programs. They all work like this.

<!-- TODO before publishing: try the lines for Linux and a download with real boards, then delete this and the next line -->
**The lines for Linux and the downloads are not tried on a real board yet.**

**On Linux** the container can do it, if it gets the board's port. Plug the board in, start the container with
one more option, build, and flash:

| Board | Start the container with | After `west build`, in the container |
|---|---|---|
| NUCLEO-F401RE | `docker run -it --rm -v .:/work --device /dev/bus/usb westwind` | `west flash -r openocd` |
| ESP32-DevKitC | `docker run -it --rm -v .:/work --device /dev/ttyUSB0 westwind` | `west flash` |

`-r openocd` is there because `west flash` uses STM32CubeProgrammer for the Nucleo, which is not in the
image. If you plug a board in again, start the container again. A second ESP32 is `/dev/ttyUSB1`.

What a program prints comes through the same cable. The ESP32's port is in the container already; for the
Nucleo's add `--device /dev/ttyACM0` to the first line. This shows it (for the ESP32 with `/dev/ttyUSB0`;
`Ctrl+]` leaves):

```bash
pyserial-miniterm /dev/ttyACM0 115200
```

For the ESP32, `west espressif monitor` does the same. It looks for the program in the folder `build` and finds
the port by itself.

**On Windows and Mac** Docker Desktop does not pass USB devices on to a container directly
([Docker's FAQ](https://docs.docker.com/desktop/troubleshoot-and-support/faqs/general/)). Build in Docker and
put the program on the board from your own system. Its files are in the folder `build` here:

- NUCLEO-F401RE: `build/zephyr/zephyr.hex` with
  [STM32CubeProgrammer](https://www.st.com/en/development-tools/stm32cubeprog.html), or copy
  `build/zephyr/zephyr.bin` onto the small USB drive that the board shows.
- ESP32-DevKitC: with [esptool](https://docs.espressif.com/projects/esptool/): `pip install esptool`, then
  `esptool --port COM3 write-flash 0x1000 build/zephyr/zephyr.bin` (your port instead of `COM3`).
- A program with MCUboot (lessons I17, I22, A04 and A11 to A13) is more than one file: its README names them.

A serial terminal at 115200 baud on the board's port shows what the program prints.

## Download the finished programs

You only want to see a lesson's program run on your board? Then you need no Docker, no Zephyr and no compiler. GitHub
builds all of them from this code, and [the newest ones](https://github.com/West-Wind-Lab/course/releases/latest) are there as one
zip file for each lesson. The lesson's README links its own.

In it is a folder for each board, with every program as `.bin`, `.hex` (for the Nucleo) and `.elf` (for a debugger).
`README.txt` says how to put one on the board. The Nucleo shows a small USB drive: copy the `.bin` file onto it. The
ESP32 takes its `.bin` file from [a page of Espressif](https://espressif.github.io/esptool-js/) in Chrome or Edge, at the
address `0x1000`, or from `esptool`.

Each program for the ESP32 has started in Espressif's emulator before it goes there. A program with the name and the
password of your Wi-Fi in it is not there: that one you have to build yourself.

## Lessons

| Lesson | Video | Code |
|---|---|---|
| B01 | Zephyr RTOS Explained: The Big Picture for Beginners (link when published) | [B01-zephyr-big-picture](lessons/B01-zephyr-big-picture) |
| B02 | Install Zephyr RTOS 4.5 and Run It on Your Laptop (No Board Needed) (link when published) | [B02-install-zephyr](lessons/B02-install-zephyr) |
| B03 | Zephyr RTOS: First Flash on STM32 Nucleo and ESP32 (Zephyr 4.5) (link when published) | [B03-first-flash](lessons/B03-first-flash) |
| B04 | Zephyr RTOS: What's Inside an Application and Its Build Folder (link when published) | [B04-app-anatomy](lessons/B04-app-anatomy) |
| B05 | Zephyr Devicetree Explained: Read Any Node (Zephyr RTOS 4.5) (link when published) | [B05-devicetree](lessons/B05-devicetree) |
| B06 | Zephyr RTOS Kconfig: Why Your Option Did Not Stick (link when published) | [B06-kconfig](lessons/B06-kconfig) |
| B07 | Your First Zephyr RTOS Overlay: One Source, Two Boards (link when published) | [B07-first-overlay](lessons/B07-first-overlay) |
| B08 | Zephyr RTOS Buttons: Interrupts, Debouncing and Callbacks (link when published) | [B08-buttons-interrupts](lessons/B08-buttons-interrupts) |
| B09 | Zephyr RTOS Logging and the Shell: Levels, Modules, Deferred Logs (link when published) | [B09-logging-shell](lessons/B09-logging-shell) |
| B10 | Zephyr RTOS Threads: Priorities, Time Slices and Stacks (link when published) | [B10-threads](lessons/B10-threads) |
| B11 | Zephyr RTOS Mutexes and Semaphores: Fix a Real Race Condition (link when published) | [B11-sharing-safely](lessons/B11-sharing-safely) |
| B12 | Zephyr RTOS Timers and Work Queues: Periodic Work Done Right (link when published) | [B12-timers-workqueues](lessons/B12-timers-workqueues) |
| B13 | Zephyr RTOS UART: Two Boards Talking, Polled and With Interrupts (link when published) | [B13-uart-two-boards](lessons/B13-uart-two-boards) |
| B14 | Zephyr RTOS I2C: A Sensor in an Overlay, Read with the Sensor API (link when published) | [B14-i2c-sensor-api](lessons/B14-i2c-sensor-api) |
| B15 | Zephyr RTOS PWM and ADC: Fade an LED, Then Dim It with a Knob (link when published) | [B15-pwm-adc-dimmer](lessons/B15-pwm-adc-dimmer) |
| B16 | Zephyr RTOS Build Errors: a Field Guide to CMake, Compiler and Linker (link when published) | [B16-build-errors](lessons/B16-build-errors) |
| B17 | Debug Zephyr with GDB: Find a Bug Without a Single Print (link when published) | [B17-step-through](lessons/B17-step-through) |
| B18 | Zephyr RTOS Project: One App for NUCLEO-F401RE, ESP32 and native_sim (link when published) | [B18-desk-monitor](lessons/B18-desk-monitor) |
| I01 | Zephyr RTOS Intermediate Series: What Extending Zephyr Involves (link when published) | [I01-beyond-the-samples](lessons/I01-beyond-the-samples) |
| I02 | Your Own Zephyr Workspace: west.yml, Pinned Releases and Modules (link when published) | [I02-your-own-workspace](lessons/I02-your-own-workspace) |
| I03 | Zephyr Kconfig in Depth: Your Own Options, depends on vs select (link when published) | [I03-kconfig-in-depth](lessons/I03-kconfig-in-depth) |
| I04 | Zephyr Devicetree Bindings: Write One, Predict Its DT_ Macros (link when published) | [I04-devicetree-bindings](lessons/I04-devicetree-bindings) |
| I05 | Zephyr Pin Control: Wake a Peripheral, Find Shared Pins (link when published) | [I05-pin-control](lessons/I05-pin-control) |
| I06 | Zephyr Scheduler Up Close: Who Runs Next? (link when published) | [I06-scheduler](lessons/I06-scheduler) |
| I07 | Zephyr Interrupts: Which Context Does Your Callback Run In? (link when published) | [I07-interrupts](lessons/I07-interrupts) |
| I08 | Zephyr Message Queues, Pipes and zbus: Which One, and When? (link when published) | [I08-passing-data](lessons/I08-passing-data) |
| I09 | Zephyr Deadlock: Find It, Fix It, Let the Kernel Report It (link when published) | [I09-concurrency-bugs](lessons/I09-concurrency-bugs) |
| I10 | Zephyr Stack Overflow: Why the Wrong Thread Crashes (link when published) | [I10-memory](lessons/I10-memory) |
| I11 | Zephyr Crash Log to Line of Code: addr2line, Core Dump, GDB (link when published) | [I11-gdb](lessons/I11-gdb) |
| I12 | Zephyr Device Driver Model: Read a Real Driver, Line by Line (link when published) | [I12-driver-model](lessons/I12-driver-model) |
| I13 | Write Your Own Zephyr Driver, and Test It Without the Chip (link when published) | [I13-out-of-tree-driver](lessons/I13-out-of-tree-driver) |
| I14 | Add Your Own Board to Zephyr: Five Small Files (link when published) | [I14-own-board](lessons/I14-own-board) |
| I15 | Test Zephyr Code Without Hardware: Ztest, Twister, Sanitizers (link when published) | [I15-testing](lessons/I15-testing) |
| I16 | Store Data in Zephyr: Settings, NVS and ZMS Explained (link when published) | [I16-storing-data](lessons/I16-storing-data) |
| I17 | Zephyr Firmware Update: MCUboot, Sysbuild and Rollback (link when published) | [I17-sysbuild-mcuboot](lessons/I17-sysbuild-mcuboot) |
| I18 | Zephyr Networking: DHCP, DNS and TCP Sockets, then Wi-Fi (link when published) | [I18-networking](lessons/I18-networking) |
| I19 | MQTT and HTTP with Zephyr: Share Your Sensor's Data (link when published) | [I19-mqtt-http](lessons/I19-mqtt-http) |
| I20 | Bluetooth LE with Zephyr: Your Own Device, Tested without a Phone (link when published) | [I20-bluetooth-le](lessons/I20-bluetooth-le) |
| I21 | SPI and a Small Display with Zephyr: LVGL, Tested in a Window (link when published) | [I21-spi-display](lessons/I21-spi-display) |
| I22 | Zephyr Project: a Connected Sensor Node with MQTT and Updates (link when published) | [I22-sensor-node](lessons/I22-sensor-node) |
| A01 | It Works on Your Desk. Can You Ship It? Zephyr RTOS in Products (link when published) | [A01-what-shipping-takes](lessons/A01-what-shipping-takes) |
| I23 | CAN Bus with Zephyr: Send, Filter and Listen on the ESP32 (link when published) | [I23-can-esp32](lessons/I23-can-esp32) |
| I24 | From FreeRTOS, Arduino or STM32Cube to Zephyr RTOS (link when published) | [I24-from-freertos-arduino](lessons/I24-from-freertos-arduino) |
| A02 | Inside the Zephyr Kernel: a Thread Switch, Step by Step (link when published) | [A02-inside-the-kernel](lessons/A02-inside-the-kernel) |
| A03 | Before main() in Zephyr: From Reset to Your First Line (link when published) | [A03-from-reset-to-main](lessons/A03-from-reset-to-main) |
| A04 | Zephyr Footprint: Shrink Your Firmware Almost 5 Times (link when published) | [A04-footprint](lessons/A04-footprint) |
| A05 | Zephyr User Mode: Put a Bad Thread Behind a Wall (link when published) | [A05-user-mode-mpu](lessons/A05-user-mode-mpu) |
| A06 | Why Is My Thread Late? Trace the Zephyr Scheduler (link when published) | [A06-tracing-the-scheduler](lessons/A06-tracing-the-scheduler) |
| A07 | It Crashed on a Mountain: Zephyr Core Dumps in Flash (link when published) | [A07-field-forensics](lessons/A07-field-forensics) |
| A08 | From 2 Weeks to 2 Years on a Battery: Zephyr Low Power (link when published) | [A08-low-power-measured](lessons/A08-low-power-measured) |
| A09 | Your Sensor Drains the Battery: Zephyr Runtime Power Management (link when published) | [A09-power-aware-drivers](lessons/A09-power-aware-drivers) |
| A10 | Stop Asking Your Sensor: Asynchronous I/O in Zephyr RTOS (link when published) | [A10-async-io](lessons/A10-async-io) |
| A11 | Who Has Your Firmware Key? MCUboot for Production in Zephyr RTOS (link when published) | [A11-mcuboot-production](lessons/A11-mcuboot-production) |
| A12 | Somebody Heard My Password: Secure OTA Updates in Zephyr RTOS (link when published) | [A12-ota-security](lessons/A12-ota-security) |
| A13 | Your ESP32 Has a Second Core. Wake It Up! (Zephyr RTOS, AMP) (link when published) | [A13-two-cores](lessons/A13-two-cores) |
| A14 | Passes on My PC, Crashes on the Chip: Testing Zephyr RTOS at Scale (link when published) | [A14-testing-at-scale](lessons/A14-testing-at-scale) |
| A16 | The Fix Was Already There: Your First Zephyr RTOS Contribution (link when published) | [A16-contributing](lessons/A16-contributing) |

In each lesson's README, "Run it with Docker" has a command to copy for every program and board. Folders
named `captured`, `logs` and `generated` hold real output, as it was printed when the lesson was made: paths
in it such as `/work/videos/24-scheduler/code` are the folders of that computer (here
`lessons/I06-scheduler`). `capture.sh` makes a lesson's output again, on Linux.

## Build and check a whole lesson

`tools/build_lesson.py` builds every program in a lesson's `firmware.toml` and checks what the simulator
prints:

```bash
python3 tools/build_lesson.py lessons/B01-zephyr-big-picture
```

## Without Docker

Everything also builds in a Zephyr 4.5 workspace of your own (lesson B02 shows how to make one). The file
`west.yml` here makes one with only the modules these lessons need, beside this repository:

```bash
mkdir wwl && cd wwl && git clone https://github.com/West-Wind-Lab/course.git course
west init -l course
west update --narrow -o=--depth=1      # without the history of each module: far less to download
west blobs fetch hal_espressif
west packages pip --install
cd course
west build -b native_sim lessons/B02-install-zephyr/hello_world -t run
```

You need the Zephyr SDK too, with the toolchains `arm-zephyr-eabi` and `xtensa-espressif_esp32_zephyr-elf`.
A few lessons need more tools; `docker/Dockerfile` lists them all.

## Licence

Apache-2.0 (LICENSE). Some programs are Zephyr's own samples, copied unchanged or adapted, with their licence
headers kept (NOTICE).

West Wind Lab is an independent channel, not affiliated with the Zephyr Project or the Linux Foundation.
Zephyr is a trademark of the Linux Foundation; STM32 and ESP32 belong to STMicroelectronics and Espressif.
