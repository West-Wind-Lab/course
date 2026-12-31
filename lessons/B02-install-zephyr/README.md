# B02: Install Zephyr 4.5 and run it on your laptop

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
west build -p always -b native_sim lessons/B02-install-zephyr/hello_world -t run
```

You should see, among other lines:

```text
*** Booting Zephyr OS build v4.5.0 ***
Hello World! native_sim/native
```

```bash
west build -p always -b native_sim/native/64 lessons/B02-install-zephyr/hello_world -t run
```

You should see, among other lines:

```text
*** Booting Zephyr OS build v4.5.0 ***
Hello World! native_sim/native/64
```

**On your computer, on an emulated Cortex-M3** (`Ctrl+A`, then `X`, stops it)

```bash
west build -p always -b qemu_cortex_m3 lessons/B02-install-zephyr/hello_world -t run
```

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/B02-install-zephyr
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `hello_world/` | Zephyr's `samples/hello_world`, copied unchanged from tag v4.5.0 (the same files as lesson B01) |
| `workspace/west.yml` | Zephyr's `west.yml`, the manifest, unchanged, v4.5.0 |
| `workspace/SDK_VERSION` | Zephyr's `SDK_VERSION` file, unchanged, v4.5.0 (it says `1.0.1`) |

The upstream files are Apache-2.0, as their headers say (`west.yml` and
`SDK_VERSION` are part of the same repository).

The commands on screen are the ones in Zephyr 4.5's getting started guide
(`doc/develop/getting_started/index.rst` at v4.5.0), for Ubuntu, except `west
sdk install -t arm-zephyr-eabi xtensa-espressif_esp32_zephyr-elf`, which
installs only the two toolchains this course needs instead of all 35. Their
real output is in `captured/`.

`python3 tools/build_lesson.py lessons/B02-install-zephyr` builds everything
listed in `firmware.toml` and checks what the native_sim builds print.
