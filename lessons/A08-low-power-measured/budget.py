"""budget.py LOG...: the average current of each run, from its times and the
STM32F401xE datasheet (DocID025644 Rev 3; typical, 25 degrees C, 3.3 V)."""
import re
import sys

RUN = 21600    # uA: run mode, 84 MHz, from flash, peripherals off (table 25)
SLEEP = 5300   # uA: sleep mode, 84 MHz, peripherals off (table 26)
STOP = 42      # uA: stop mode, low-power regulator, flash in stop (table 28)
BATTERY = 2000 # mAh

for path in sys.argv[1:]:
    text = open(path).read()
    run, sleep, stop = (int(re.search(rf"{w} (\d+) us", text).group(1)) for w in ("run", "sleep", "stop"))
    total = run + sleep + stop
    parts = [run * RUN / total, sleep * SLEEP / total, stop * STOP / total]
    average = sum(parts)
    days = BATTERY * 1000 / average / 24
    name = path.split("/")[-1].removesuffix(".log")
    print(f"{name}: run {parts[0]:.0f} + sleep {parts[1]:.0f} + stop {parts[2]:.0f} = {average:.0f} uA, {days:.0f} days")
