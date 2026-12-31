/*
 * Two threads and main, the smallest picture of Zephyr's threads
 * (video 01, scene 07). Same pattern as Zephyr's samples/basic/threads.
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

void sensor_thread(void)
{
	while (1) {
		printk("read the sensor\n");
		k_msleep(100);
	}
}

void display_thread(void)
{
	while (1) {
		printk("redraw the display\n");
		k_msleep(500);
	}
}

K_THREAD_DEFINE(sensor_id, 1024, sensor_thread, NULL, NULL, NULL, 5, 0, 0);
K_THREAD_DEFINE(display_id, 1024, display_thread, NULL, NULL, NULL, 7, 0, 0);

int main(void)
{
	printk("main is a thread too\n");
	return 0;
}
