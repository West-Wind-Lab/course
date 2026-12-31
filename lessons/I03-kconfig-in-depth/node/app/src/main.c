#include <zephyr/kernel.h>
#include <zephyr/zbus/zbus.h>
#include <node/payload.h>
#include <node/uplink.h>

/* Stands in for the radio: prints what goes out on the uplink. */
static void print_message(const struct zbus_channel *chan)
{
	const struct node_message *msg = zbus_chan_const_msg(chan);

	printk("uplink: %s\n", msg->text);
}

ZBUS_LISTENER_DEFINE(printer, print_message);
ZBUS_CHAN_ADD_OBS(node_uplink_chan, printer, 0);

int main(void)
{
	static const int32_t readings[] = {24250, 24310, -500};
	char text[24];

	printk("node app on %s, a reading every %d ms\n", CONFIG_BOARD_TARGET,
	       CONFIG_NODE_PERIOD_MS);
	for (size_t i = 0; i < ARRAY_SIZE(readings); i++) {
		payload(text, sizeof(text), readings[i]);
		uplink_send(text);
		k_msleep(CONFIG_NODE_PERIOD_MS);
	}
	return 0;
}
