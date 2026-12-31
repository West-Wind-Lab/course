/* SPDX-License-Identifier: Apache-2.0 */
#include <stdlib.h>

#include <zephyr/kernel.h>
#include <zephyr/drivers/sensor.h>

static const struct device *const thermo = DEVICE_DT_GET(DT_NODELABEL(thermo));

int main(void)
{
	struct sensor_value temp;

	if (!device_is_ready(thermo)) {
		printk("%s is not ready\n", thermo->name);
		return 0;
	}

	while (1) {
		k_sleep(K_TIMEOUT_ABS_MS((k_uptime_get() / 1000 + 1) * 1000));
		sensor_sample_fetch(thermo);
		sensor_channel_get(thermo, SENSOR_CHAN_AMBIENT_TEMP, &temp);

		int milli = sensor_value_to_milli(&temp);

		printk("%s%d.%03d C\n", milli < 0 ? "-" : "", abs(milli) / 1000, abs(milli) % 1000);
	}
	return 0;
}
