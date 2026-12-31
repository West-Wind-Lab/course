/*
 * Lesson B18: the desk monitor. main() takes each reading from the queue,
 * logs it and decides the alarm: on above CONFIG_MONITOR_ALARM_MILLI, and
 * off again only CONFIG_MONITOR_HYSTERESIS_MILLI below it. A timer blinks
 * the status LED (B12). A key press logs the lowest and highest readings
 * since the last press, and starts counting again (B08, B11).
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#include <zephyr/input/input.h>
#include <zephyr/logging/log.h>
#include "monitor.h"

LOG_MODULE_REGISTER(monitor, LOG_LEVEL_INF);

/* Shared by main() and the key callback, which runs in the input thread:
 * the lock keeps a press from reading them halfway through an update. */
static K_MUTEX_DEFINE(lock);
static int32_t lowest = INT32_MAX;
static int32_t highest = INT32_MIN;
static uint32_t count;

static void heartbeat(struct k_timer *timer)
{
	gpio_pin_toggle_dt(&status_led);
}

K_TIMER_DEFINE(beat, heartbeat, NULL);

static void on_key(struct input_event *evt, void *user_data)
{
	if (evt->type != INPUT_EV_KEY || evt->value == 0) {
		return;	/* presses only */
	}
	k_mutex_lock(&lock, K_FOREVER);
	if (count == 0) {
		LOG_INF("no readings since the last press");
	} else {
		LOG_INF("%u readings: lowest " CELSIUS_FMT ", highest " CELSIUS_FMT " C",
			count, CELSIUS(lowest), CELSIUS(highest));
	}
	lowest = INT32_MAX;
	highest = INT32_MIN;
	count = 0;
	k_mutex_unlock(&lock);
}

INPUT_CALLBACK_DEFINE(NULL, on_key, NULL);

static bool alarm_after(bool alarm, int32_t milli)
{
	if (milli > CONFIG_MONITOR_ALARM_MILLI) {
		return true;
	}
	if (milli < CONFIG_MONITOR_ALARM_MILLI - CONFIG_MONITOR_HYSTERESIS_MILLI) {
		return false;
	}
	return alarm;	/* in between: as it was */
}

int main(void)
{
	struct reading r;
	bool alarm = false;

	if (!gpio_is_ready_dt(&status_led) || !gpio_is_ready_dt(&alarm_led)) {
		LOG_ERR("LEDs not ready");
		return 0;
	}
	gpio_pin_configure_dt(&status_led, GPIO_OUTPUT_INACTIVE);
	gpio_pin_configure_dt(&alarm_led, GPIO_OUTPUT_INACTIVE);
	k_timer_start(&beat, K_MSEC(500), K_MSEC(500));
	LOG_INF("desk monitor on %s, alarm above " CELSIUS_FMT " C", CONFIG_BOARD_TARGET,
		CELSIUS(CONFIG_MONITOR_ALARM_MILLI));

	for (;;) {
		k_msgq_get(&readings, &r, K_FOREVER);

		k_mutex_lock(&lock, K_FOREVER);
		lowest = MIN(lowest, r.milli);
		highest = MAX(highest, r.milli);
		count++;
		k_mutex_unlock(&lock);

		LOG_INF("reading %u: " CELSIUS_FMT " C", r.number, CELSIUS(r.milli));
		if (alarm_after(alarm, r.milli) != alarm) {
			alarm = !alarm;
			gpio_pin_set_dt(&alarm_led, alarm);
			if (alarm) {
				LOG_WRN("too warm: alarm LED on");
			} else {
				LOG_INF("cool again: alarm LED off");
			}
		}
	}
	return 0;
}
