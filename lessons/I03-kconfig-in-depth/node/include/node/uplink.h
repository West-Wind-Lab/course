#ifndef NODE_UPLINK_H
#define NODE_UPLINK_H

#include <zephyr/zbus/zbus.h>

struct node_message {
	char text[24];
};

/* The channel the node's readings go out on. */
ZBUS_CHAN_DECLARE(node_uplink_chan);

/* Publish a reading's text on node_uplink_chan. */
int uplink_send(const char *text);

#endif
