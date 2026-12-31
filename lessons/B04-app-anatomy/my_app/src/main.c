/*
 * my_app: written for West Wind Lab B04, after Zephyr's
 * samples/basic/blinky. Two lines print values the build generated:
 * CONFIG_BOARD_TARGET (autoconf.h) and the LED's pin (devicetree).
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>

#define LED0_NODE DT_ALIAS(led0)

static const struct gpio_dt_spec led = GPIO_DT_SPEC_GET(LED0_NODE, gpios);

int main(void)
{
	printk("Board: %s\n", CONFIG_BOARD_TARGET);
	printk("led0 is pin %d\n", DT_GPIO_PIN(LED0_NODE, gpios));

	if (!gpio_is_ready_dt(&led)) {
		return 0;
	}
	gpio_pin_configure_dt(&led, GPIO_OUTPUT_ACTIVE);

	while (1) {
		gpio_pin_toggle_dt(&led);
		k_msleep(500);
	}
	return 0;
}
