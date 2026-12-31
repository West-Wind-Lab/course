/* Reads the sensor, and tells everybody. */

#include <zephyr/device.h>
#include <zephyr/drivers/sensor.h>
#include <zephyr/kernel.h>

#include "node.h"

ZBUS_CHAN_DEFINE(readings, struct reading, NULL, NULL, ZBUS_OBSERVERS_EMPTY, ZBUS_MSG_INIT(0));

static const struct device *const thermo = DEVICE_DT_GET(DT_NODELABEL(thermo));

static void sensor_thread(void *a, void *b, void *c)
{
	struct sensor_value value;
	struct reading r;

	while (1) {
		if (sensor_sample_fetch(thermo) == 0 &&
		    sensor_channel_get(thermo, SENSOR_CHAN_AMBIENT_TEMP, &value) == 0) {
			r.milli = sensor_value_to_milli(&value);
			zbus_chan_pub(&readings, &r, K_MSEC(100));
		}
		interval_wait();
	}
}

K_THREAD_DEFINE(sensor, 2048, sensor_thread, NULL, NULL, NULL, 7, 0, 100);
