/* SPDX-License-Identifier: Apache-2.0 */
#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/led.h>

static const struct device *const leds =
	DEVICE_DT_GET(DT_PARENT(DT_ALIAS(led0)));

int main(void)
{
	int err;

	printk("name   %s\n", leds->name);
	printk("config %p\n", leds->config);
	printk("api    %p\n", leds->api);
	printk("data   %p\n", leds->data);
	printk("ready  %d\n", device_is_ready(leds));

	err = led_on(leds, 0);
	printk("led_on(leds, 0): %d\n", err);

	err = led_on(leds, 7);
	printk("led_on(leds, 7): %d\n", err);

	return 0;
}
