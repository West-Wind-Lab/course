/*
 * Lesson B08, native_sim only: an emulated finger. Nobody can press the
 * emulated button, so a timer presses it: the timer's expiry function runs
 * in the timer interrupt and sets the emulated pin, so the button's
 * callback runs in an interrupt too, as it does on a board. Each press and
 * release bounces for a few milliseconds, like a real switch.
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
	{1, 1}, {0, 1}, {1, 1}, {0, 1}, {1, 400},	/* press 1, bouncing */
	{0, 1}, {1, 1}, {0, 600},			/* release, bouncing */
	{1, 2}, {0, 1}, {1, 400},			/* press 2, bouncing */
	{0, 1}, {1, 1}, {0, 600},			/* release, bouncing */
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
	/* The first press comes half a second after boot. */
	k_timer_start(&finger, K_MSEC(500), K_NO_WAIT);
	return 0;
}

SYS_INIT(finger_start, APPLICATION, 99);
