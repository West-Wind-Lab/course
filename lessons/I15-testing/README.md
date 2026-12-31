# I15: Testing without hardware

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
west build -p always -b native_sim lessons/I15-testing/station/tests/average -t run -- -DCONFIG_ASAN=y -DCONFIG_UBSAN=y
```

You should see, among other lines:

```text
PROJECT EXECUTION SUCCESSFUL
```

```bash
west build -p always -b native_sim lessons/I15-testing/station/tests/thermo -t run
```

You should see, among other lines:

```text
PROJECT EXECUTION SUCCESSFUL
```

**Every test at once, with Twister**, in the simulator and on an emulated Cortex-M3:

```bash
west twister -T lessons/I15-testing/station -p native_sim -p qemu_cortex_m3 -O /tmp/twister
```

You should see, among other lines:

```text
4 of 4 executed test configurations passed
```

With the bug from the video, the program with the sanitizers fails, as it should:

```sh
west twister -T lessons/I15-testing/station/tests/average -p native_sim -O /tmp/twister-bug \
  -x=AVERAGE_C=/work/lessons/I15-testing/experiments/average_second.c
```

Everything at once, with what the simulator prints checked:

```bash
python3 tools/build_lesson.py lessons/I15-testing
```

In VS Code: open a file of the program and press `Ctrl+Shift+B` ([how to
connect VS Code](../../README.md#everything-in-vs-code)).

## The files

| Path | What it is |
|------|------------|
| `station/src/average.c` | the average of the last four readings, as it should be |
| `experiments/average_first.c` | the first try: always divides by four |
| `experiments/average_second.c` | the second: the average is right, but the fifth reading is written after the array |
| `station/tests/average/` | its Ztest suite; `-DAVERAGE_C=...` tests one of the other two files |
| `station/tests/thermo/` | tests lesson I13's driver (`../I13-out-of-tree-driver/thermo`) with its emulated chip |
| `firmware.toml` | what `tools/build_lesson.py` builds and runs |
| `capture.sh` | makes `logs/` |

| Log | What it is |
|-----|------------|
| `first.log` | the first try: one test of two fails |
| `second.log` | the second: both pass |
| `asan.log`, `ubsan.log` | the second with the address sanitizer (stops) and with the undefined behaviour sanitizer (reports, and the test still passes) |
| `final.log` | the final file, with both sanitizers |
| `twister.log` | Twister, all tests, on `native_sim` and `qemu_cortex_m3` |
| `twister-bug.log` | Twister on the average's test with the second try: only the sanitizer build fails |

Everything ran on a computer: `native_sim`, and QEMU's Cortex-M3. Twister
needs a few Python packages more than a build does; with Zephyr's own setup,
`west packages pip --install` brings them.
