/*
 * Lesson B16: the field app. B05's blinky with two extras, the chip's ID
 * (hwinfo) and a buffer whose size is a Kconfig option. It builds on
 * native_sim, the Nucleo and the ESP32; code/capture.sh then breaks it on
 * purpose, one mistake at a time, to read each error.
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/drivers/hwinfo.h>

static const struct gpio_dt_spec led = GPIO_DT_SPEC_GET(DT_ALIAS(led1), gpios);
static uint8_t buffer[CONFIG_FIELD_BUFFER_KB * 1024];

int main(void)
{
	uint8_t id[8];
	ssize_t len = hwinfo_get_device_id(id, sizeof(id));

	printk("device id:");
	for (ssize_t i = 0; i < len; i++) {
		printk(" %02x", id[i]);
	}
	printk(" (%d bytes)\n", (int)len);

	memset(buffer, 0, sizeof(buffer));
	printk("buffer: %u KB\n", (unsigned int)(sizeof(buffer) / 1024));

	if (!gpio_is_ready_dt(&led) || gpio_pin_configure_dt(&led, GPIO_OUTPUT_INACTIVE) < 0) {
		printk("no LED\n");
		return 0;
	}
	if (!IS_ENABLED(CONFIG_FIELD_BLINK)) {
		printk("blinking is off\n");
		return 0;
	}
	for (bool on = true;; on = !on) {
		gpio_pin_set_dt(&led, on);
		printk("LED %s\n", on ? "on" : "off");
		k_msleep(CONFIG_FIELD_BLINK_MS);
	}
	return 0;
}
