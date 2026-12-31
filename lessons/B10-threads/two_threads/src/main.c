/*
 * Lesson B10: two jobs, two threads.
 *
 * One thread blinks the LED every 500 ms, the other reads a pretend
 * sensor every 1300 ms. Each is a plain endless loop with a sleep, and the
 * kernel runs whichever one is ready. main() has nothing left to do and
 * returns; the two threads go on.
 */
#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(app, LOG_LEVEL_INF);

static const struct gpio_dt_spec led = GPIO_DT_SPEC_GET(DT_ALIAS(led0), gpios);

static void blink_loop(void *p1, void *p2, void *p3)
{
	bool on = false;

	if (!gpio_is_ready_dt(&led) || gpio_pin_configure_dt(&led, GPIO_OUTPUT_INACTIVE) < 0) {
		LOG_ERR("LED not ready");
		return;
	}
	while (1) {
		on = !on;
		gpio_pin_set_dt(&led, on);
		LOG_INF("LED %s", on ? "on" : "off");
		k_msleep(500);
	}
}

static void sensor_loop(void *p1, void *p2, void *p3)
{
	int tenths = 253;

	while (1) {
		LOG_INF("temperature %d.%d C", tenths / 10, tenths % 10);
		tenths += 3;
		k_msleep(1300);
	}
}

/* name, stack size, entry, three parameters, priority, options, delay */
K_THREAD_DEFINE(blink, 1024, blink_loop, NULL, NULL, NULL, 7, 0, 0);
K_THREAD_DEFINE(sensor, 1024, sensor_loop, NULL, NULL, NULL, 7, 0, 0);

int main(void)
{
	LOG_INF("main: nothing left to do, returning");
	return 0;
}
