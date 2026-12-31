/*
 * Lesson B18, native_sim only: a warm afternoon for the emulated sensor
 * (as in B14). The first temperature is there from the start; each next one
 * is set half a period before its reading. Up past the alarm, then down
 * with a wobble around it; after the list, the last one stays.
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#include <zephyr/kernel.h>
#include <zephyr/drivers/emul.h>
#include <zephyr/drivers/emul_sensor.h>

#define SHIFT 8	/* q31 with 8 integer bits: -256 to +256 degrees */

static const int32_t afternoon[] = {	/* thousandths of a degree */
	24000, 24500, 25000, 25500, 26000, 26500, 27000,
	26500, 25750, 26250, 25500, 25250, 24750, 24250,
};

K_TIMER_DEFINE(half_period, NULL, NULL);

static void weather(void *p1, void *p2, void *p3)
{
	const struct emul *chip = EMUL_DT_GET(DT_ALIAS(ambient));
	struct sensor_chan_spec temp = {.chan_type = SENSOR_CHAN_AMBIENT_TEMP, .chan_idx = 0};

	k_timer_start(&half_period, K_MSEC(CONFIG_MONITOR_PERIOD_MS * 3 / 2),
		      K_MSEC(CONFIG_MONITOR_PERIOD_MS));
	for (size_t n = 0; n < ARRAY_SIZE(afternoon); n++) {
		q31_t value = (q31_t)(((int64_t)afternoon[n] << (31 - SHIFT)) / 1000);

		emul_sensor_backend_set_channel(chip, temp, &value, SHIFT);
		k_timer_status_sync(&half_period);
	}
}

K_THREAD_DEFINE(weather_thread, 1024, weather, NULL, NULL, NULL, -1, 0, 0);
