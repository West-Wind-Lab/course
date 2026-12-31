/* SPDX-License-Identifier: Apache-2.0 */
/* A listener: zbus calls it in the publisher's thread, inside
 * zbus_chan_pub(), so it must be quick. It only logs. */
#include <zephyr/logging/log.h>
#include "node.h"
#include "payload.h"

LOG_MODULE_REGISTER(logger);

static void on_reading(const struct zbus_channel *chan)
{
	const struct reading *r = zbus_chan_const_msg(chan);
	char text[16];

	payload(text, sizeof(text), r->milli);
	LOG_INF("reading %u: %s C", r->number, text);
}

ZBUS_LISTENER_DEFINE(logger, on_reading);
