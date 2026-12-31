/*
 * Lesson B18: the reading thread. Once a period (CONFIG_MONITOR_PERIOD_MS)
 * it reads the temperature and puts it in the queue, without waiting for
 * the rest of the app. A periodic timer keeps the rhythm (B12).
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#include <zephyr/drivers/sensor.h>
#include <zephyr/logging/log.h>
#include "monitor.h"

LOG_MODULE_REGISTER(reader, LOG_LEVEL_INF);

/* Room for 4 readings, in case main() falls behind (B13). */
K_MSGQ_DEFINE(readings, sizeof(struct reading), 4, 4);

/* No expiry function: the thread waits for the timer itself. */
K_TIMER_DEFINE(period, NULL, NULL);

static void read_loop(void *p1, void *p2, void *p3)
{
	struct sensor_value value;
	struct reading r = {0};

	if (!device_is_ready(ambient)) {
		LOG_ERR("%s is not ready", ambient->name);
		return;
	}
	k_timer_start(&period, K_MSEC(CONFIG_MONITOR_PERIOD_MS),
		      K_MSEC(CONFIG_MONITOR_PERIOD_MS));
	for (;;) {
		k_timer_status_sync(&period);
		r.number++;
		if (sensor_sample_fetch(ambient) < 0 ||
		    sensor_channel_get(ambient, SENSOR_CHAN_AMBIENT_TEMP, &value) < 0) {
			LOG_WRN("reading %u failed", r.number);
			continue;
		}
		r.milli = (int32_t)sensor_value_to_milli(&value);
		if (k_msgq_put(&readings, &r, K_NO_WAIT) != 0) {
			LOG_WRN("queue full: reading %u dropped", r.number);
		}
	}
}

K_THREAD_DEFINE(reader_thread, 1024, read_loop, NULL, NULL, NULL, 5, 0, 0);
