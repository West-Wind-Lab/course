/* SPDX-License-Identifier: Apache-2.0 */
/* A subscriber: zbus queues a notice, and this thread reads the channel
 * when it gets to it. In I22 it sends the reading over MQTT (I19); here it
 * says what it would send. */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include "node.h"
#include "payload.h"

LOG_MODULE_REGISTER(uplink);

ZBUS_SUBSCRIBER_DEFINE(uplink, 4);

static void uplink_loop(void)
{
	const struct zbus_channel *chan;
	struct reading r;
	char text[16];

	while (zbus_sub_wait(&uplink, &chan, K_FOREVER) == 0) {
		zbus_chan_read(chan, &r, K_MSEC(100));
		payload(text, sizeof(text), r.milli);
		LOG_INF("would publish node/temperature %s", text);
	}
}

K_THREAD_DEFINE(uplink_thread, 1024, uplink_loop, NULL, NULL, NULL, 6, 0, 0);
