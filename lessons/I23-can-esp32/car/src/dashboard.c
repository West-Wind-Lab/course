/* The dashboard: it takes only what it needs, and it notices silence. */
#include <zephyr/kernel.h>
#include <zephyr/sys/byteorder.h>
#include <zephyr/sys/printk.h>
#include "car.h"

CAN_MSGQ_DEFINE(inbox, 8);

static const struct can_filter filter = {
	.id = ID_SPEED,
	.mask = CONFIG_APP_MASK,
};

static void show(const struct can_frame *frame)
{
	if (frame->id == ID_SPEED && frame->dlc == 2) {
		uint16_t speed = sys_get_be16(frame->data);

		printk("speed %u.%u km/h\n", speed / 10, speed % 10);
	} else {
		printk("also here: ID %03x, %u bytes\n", frame->id, frame->dlc);
	}
}

static void dashboard(void *a, void *b, void *c)
{
	struct can_frame frame;
	int slot = can_add_rx_filter_msgq(bus, &inbox, &filter);

	if (slot < 0) {
		printk("dashboard: no filter (%d)\n", slot);
		return;
	}

	while (1) {
		if (k_msgq_get(&inbox, &frame, K_SECONDS(2)) == 0) {
			show(&frame);
		} else {
			printk("speed --\n");
		}
	}
}

K_THREAD_DEFINE(dashboard_id, 2048, dashboard, NULL, NULL, NULL, 5, 0, 0);
