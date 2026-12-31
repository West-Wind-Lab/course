/*
 * Lesson B08: the button through Zephyr's input subsystem. The gpio-keys
 * driver owns the pin, debounces it and reports key events; this
 * callback gets them in the input thread.
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#include <zephyr/kernel.h>
#include <zephyr/input/input.h>
#include <zephyr/sys/printk.h>

static void on_key(struct input_event *evt, void *user_data)
{
	if (evt->type != INPUT_EV_KEY) {
		return;
	}
	printk("key %u %s at %u ms\n", evt->code,
	       evt->value ? "pressed" : "released", k_uptime_get_32());
}

INPUT_CALLBACK_DEFINE(NULL, on_key, NULL);

int main(void)
{
	printk("Waiting for keys on %s\n", CONFIG_BOARD_TARGET);
	return 0;
}
