#include <zephyr/kernel.h>
#include <zephyr/devicetree.h>
#include <zephyr/zbus/zbus.h>
#include <node/payload.h>
#include <node/uplink.h>

#define SENSOR DT_NODELABEL(node_sensor)

/* The stand-in readings, straight from the devicetree. */
static const int32_t readings[] = DT_PROP(SENSOR, readings);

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
	char text[24];

	printk("sensor: %s (enum index %d), offset %d, %s, %d readings\n",
	       DT_PROP(SENSOR, location), DT_ENUM_IDX(SENSOR, location),
	       DT_PROP(SENSOR, offset_milli),
	       DT_PROP(SENSOR, low_power) ? "low power" : "always on",
	       DT_PROP_LEN(SENSOR, readings));
	for (size_t i = 0; i < ARRAY_SIZE(readings); i++) {
		payload(text, sizeof(text), readings[i] + DT_PROP(SENSOR, offset_milli));
		uplink_send(text);
		k_msleep(CONFIG_NODE_PERIOD_MS);
	}
	return 0;
}
