/*
 * Lesson B08: the button, debounced. Every edge only restarts a 30 ms
 * timer; when the pin has been quiet that long, a work item reads it, in
 * a thread, where printing and waiting are allowed.
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/sys/printk.h>

static const struct gpio_dt_spec button = GPIO_DT_SPEC_GET(DT_ALIAS(sw0), gpios);
static struct gpio_callback button_cb;
static int presses;

static void settled(struct k_work *work)
{
	if (gpio_pin_get_dt(&button) == 1) {
		presses++;
		printk("press %d at %u ms\n", presses, k_uptime_get_32());
	}
}

static K_WORK_DELAYABLE_DEFINE(debounce, settled);

static void on_edge(const struct device *port, struct gpio_callback *cb,
		    gpio_port_pins_t pins)
{
	k_work_reschedule(&debounce, K_MSEC(30));
}

int main(void)
{
	if (!gpio_is_ready_dt(&button)) {
		printk("Button not ready\n");
		return 0;
	}
	gpio_pin_configure_dt(&button, GPIO_INPUT);
	gpio_pin_interrupt_configure_dt(&button, GPIO_INT_EDGE_TO_ACTIVE);
	gpio_init_callback(&button_cb, on_edge, BIT(button.pin));
	gpio_add_callback(button.port, &button_cb);
	printk("Waiting for the button on %s\n", CONFIG_BOARD_TARGET);
	return 0;
}
