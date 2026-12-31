/*
 * Lesson B07: the LED follows the button, on every board.
 * The code asks only for the aliases led0 and sw0; each board's
 * devicetree, with an overlay where needed, says where they are.
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/sys/printk.h>

static const struct gpio_dt_spec led = GPIO_DT_SPEC_GET(DT_ALIAS(led0), gpios);
static const struct gpio_dt_spec button = GPIO_DT_SPEC_GET(DT_ALIAS(sw0), gpios);

int main(void)
{
	if (!gpio_is_ready_dt(&led) || !gpio_is_ready_dt(&button)) {
		printk("GPIO not ready\n");
		return 0;
	}
	gpio_pin_configure_dt(&led, GPIO_OUTPUT_INACTIVE);
	gpio_pin_configure_dt(&button, GPIO_INPUT);
	printk("Ready on %s: press the button\n", CONFIG_BOARD_TARGET);

	int last = -1;

	while (1) {
		int pressed = gpio_pin_get_dt(&button);

		if (pressed != last) {
			gpio_pin_set_dt(&led, pressed);
			printk("Button %s\n", pressed ? "pressed" : "released");
			last = pressed;
		}
		k_msleep(10);
	}
	return 0;
}
