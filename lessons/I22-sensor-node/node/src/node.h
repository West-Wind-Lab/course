#ifndef NODE_H
#define NODE_H

#include <stdint.h>
#include <zephyr/zbus/zbus.h>

struct reading {
	int32_t milli; /* thousandths of a degree */
};

/* Every part of the node knows this channel, and no other part. */
ZBUS_CHAN_DECLARE(readings);

/* Seconds between two readings; kept in flash. */
int interval_get(void);
int interval_set(int seconds);

/* Waits for `interval` seconds, or until somebody changes it. */
void interval_wait(void);

/* Returns when the node has an address. */
void network_start(void);

#endif
