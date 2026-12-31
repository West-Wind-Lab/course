/* SPDX-License-Identifier: Apache-2.0 */
/* Where readings come from. In I22 a driver of your own (I13) reads a real
 * sensor; here a table stands in for it. One reading every
 * CONFIG_NODE_PERIOD_MS, published on reading_chan. */
#include <zephyr/kernel.h>
#include "node.h"

static const int32_t table[] = {24000, 24250, 24500, 24250};

K_TIMER_DEFINE(period, NULL, NULL);

static void publish_loop(void)
{
	struct reading r = {0};

	k_timer_start(&period, K_MSEC(CONFIG_NODE_PERIOD_MS), K_MSEC(CONFIG_NODE_PERIOD_MS));
	for (;;) {
		k_timer_status_sync(&period);
		r.milli = table[r.number % ARRAY_SIZE(table)];
		r.number++;
		zbus_chan_pub(&reading_chan, &r, K_MSEC(100));
	}
}

K_THREAD_DEFINE(source, 1024, publish_loop, NULL, NULL, NULL, 5, 0, 0);
