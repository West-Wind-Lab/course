/*
 * Lesson B18, native_sim only: a finger on the emulated button (as in
 * B08). A timer presses it at 4.5 s and again at 12.5 s, 200 ms each time.
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#include <zephyr/kernel.h>
#include <zephyr/init.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/drivers/gpio/gpio_emul.h>

static const struct gpio_dt_spec button = GPIO_DT_SPEC_GET(DT_ALIAS(sw0), gpios);

/* The pin's level, and how many milliseconds it stays there. */
static const struct {
	uint8_t level;
	uint16_t ms;
} steps[] = {
	{1, 200}, {0, 7800},	/* press 1 at 4.5 s */
	{1, 200}, {0, 0},	/* press 2 at 12.5 s */
};

static size_t next;

static void finger_step(struct k_timer *timer)
{
	if (next == ARRAY_SIZE(steps)) {
		return;
	}
	gpio_emul_input_set(button.port, button.pin, steps[next].level);
	k_timer_start(timer, K_MSEC(steps[next].ms), K_NO_WAIT);
	next++;
}

K_TIMER_DEFINE(finger, finger_step, NULL);

static int finger_start(void)
{
	k_timer_start(&finger, K_MSEC(4500), K_NO_WAIT);
	return 0;
}

SYS_INIT(finger_start, APPLICATION, 99);
