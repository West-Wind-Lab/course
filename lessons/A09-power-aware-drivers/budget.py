"""budget.py LOG...: the station's average current with this sensor. The chip's
87 uA are from A08 (lessons/A08-low-power-measured/logs/budget.log), the
sensor's currents from the LM75B datasheet (SNIS153D, typical, 25 degrees C)."""
import re
import sys

STATION = 87   # uA, on average, in Stop mode most of the time
AWAKE = 250    # uA
ASLEEP = 4     # uA
BATTERY = 2000 # mAh

for path in sys.argv[1:]:
    awake, total = map(int, re.search(r"awake for (\d+) ms of (\d+)", open(path).read()).groups())
    sensor = (awake * AWAKE + (total - awake) * ASLEEP) / total
    all_ = STATION + sensor
    name = path.split("/")[-1].removesuffix(".log")
    print(f"{name}: station {STATION} + sensor {sensor:.0f} = {all_:.0f} uA, {BATTERY * 1000 / all_ / 24:.0f} days")
