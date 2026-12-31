/* SPDX-License-Identifier: Apache-2.0 */
/* The node in miniature: a reading, and the zbus channel it travels on. */
#ifndef NODE_H
#define NODE_H

#include <stdint.h>
#include <zephyr/zbus/zbus.h>

struct reading {
	uint32_t number;
	int32_t milli; /* thousandths of a degree Celsius */
};

ZBUS_CHAN_DECLARE(reading_chan);

#endif
