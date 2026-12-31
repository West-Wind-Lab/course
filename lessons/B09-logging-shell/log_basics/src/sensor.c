/*
 * Lesson B09: the second module. Its level comes from Kconfig
 * (CONFIG_SENSOR_LOG_LEVEL, set to DBG in prj.conf), so its debug
 * messages print while those of main.c do not.
 */
#include <zephyr/logging/log.h>

#include "sensor.h"

LOG_MODULE_REGISTER(sensor, CONFIG_SENSOR_LOG_LEVEL);

int sensor_read(void)
{
	static int raw = 1000;   /* no hardware: the value climbs a little */

	raw += 13;
	int tenths = raw / 4;

	LOG_DBG("raw %d, %d tenths of a degree", raw, tenths);
	return tenths;
}
