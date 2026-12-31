/*
 * A red square on a display, without a library: 40 x 40 pixels, two bytes
 * for each one (RGB 565, the high byte first).
 */

#include <zephyr/device.h>
#include <zephyr/drivers/display.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/byteorder.h>
#include <zephyr/sys/printk.h>

#define SIDE 40
#define RED  0xF800

static const struct device *const screen = DEVICE_DT_GET(DT_CHOSEN(zephyr_display));
static uint16_t pixels[SIDE * SIDE];

int main(void)
{
	struct display_buffer_descriptor size = {
		.buf_size = sizeof(pixels),
		.width = SIDE,
		.height = SIDE,
		.pitch = SIDE,
	};

	if (!device_is_ready(screen)) {
		printk("no display\n");
		return 0;
	}

	for (int i = 0; i < SIDE * SIDE; i++) {
		pixels[i] = sys_cpu_to_be16(RED);
	}
	display_write(screen, 140, 100, &size, pixels);
	display_blanking_off(screen);

	printk("a red square\n");
	return 0;
}
