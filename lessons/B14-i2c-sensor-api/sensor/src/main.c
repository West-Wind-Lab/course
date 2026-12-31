/* Read a sensor through Zephyr's sensor API: whichever chip the devicetree
 * alias "ambient" names (boards/*.overlay), with the same code. */
#include <stdlib.h>
#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/sensor.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(app);

static const struct device *const sensor = DEVICE_DT_GET(DT_ALIAS(ambient));

/* What we ask every sensor for; a driver answers -ENOTSUP for what its chip
 * does not measure. */
static const struct {
	enum sensor_channel channel;
	const char *name;
	const char *unit;
} wanted[] = {
	{SENSOR_CHAN_AMBIENT_TEMP, "temperature", "C"},
	{SENSOR_CHAN_HUMIDITY, "humidity", "%"},
	{SENSOR_CHAN_PRESS, "pressure", "kPa"},
};

int main(void)
{
	if (!device_is_ready(sensor)) {
		LOG_ERR("%s is not ready", sensor->name);
		return 0;
	}
	LOG_INF("reading %s", sensor->name);

	for (int n = 1; n <= CONFIG_SENSOR_READINGS; n++) {
		/* One trip over the bus: the driver keeps the chip's raw values */
		int err = sensor_sample_fetch(sensor);

		if (err) {
			LOG_ERR("fetch failed: %d", err);
			k_msleep(1000);
			continue;
		}
		for (size_t k = 0; k < ARRAY_SIZE(wanted); k++) {
			struct sensor_value v;

			/* No bus traffic: the driver converts what it fetched */
			err = sensor_channel_get(sensor, wanted[k].channel, &v);
			if (err == -ENOTSUP) {
				if (n == 1) {
					LOG_INF("no %s on this sensor", wanted[k].name);
				}
				continue;
			}
			LOG_INF("%s: val1 %d, val2 %d", wanted[k].name, v.val1, v.val2);

			/* val1 and val2 carry the same sign: let Zephyr add them up */
			int32_t milli = (int32_t)sensor_value_to_milli(&v);

			LOG_INF("%s %s%d.%02d %s", wanted[k].name, milli < 0 ? "-" : "",
				abs(milli) / 1000, abs(milli) % 1000 / 10, wanted[k].unit);
		}
		k_msleep(1000);
	}
	return 0;
}
