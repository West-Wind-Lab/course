#include <string.h>

#include <zephyr/zbus/zbus.h>
#include <node/uplink.h>

ZBUS_CHAN_DEFINE(node_uplink_chan, struct node_message, NULL, NULL,
		 ZBUS_OBSERVERS_EMPTY, ZBUS_MSG_INIT(0));

int uplink_send(const char *text)
{
	struct node_message msg = {0};

	strncpy(msg.text, text, sizeof(msg.text) - 1);
	return zbus_chan_pub(&node_uplink_chan, &msg, K_MSEC(100));
}
