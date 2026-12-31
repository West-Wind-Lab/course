/* From the bus to the broker, and new settings from the broker. */

#include <errno.h>
#include <stdlib.h>
#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/net/mqtt.h>
#include <zephyr/net/socket.h>
#include <zephyr/sys/printk.h>

#include "node.h"

#define BROKER "pc.lan"
#define PORT   "1883"

static struct mqtt_client client;
static struct zsock_pollfd broker;
static uint8_t rx[128], tx[128];
static bool connected;

ZBUS_SUBSCRIBER_DEFINE(uplink, 1);
ZBUS_CHAN_ADD_OBS(readings, uplink, 2);

/* "roof/interval": somebody wants another interval. */
static void on_interval(struct mqtt_client *c, size_t len)
{
	char text[8] = "";
	int seconds;

	if (len >= sizeof(text)) {
		mqtt_disconnect(c, NULL);
		return;
	}
	mqtt_readall_publish_payload(c, (uint8_t *)text, len);
	seconds = atoi(text);
	printk("interval %d: %s\n", seconds, interval_set(seconds) == 0 ? "saved" : "refused");
}

static void on_mqtt(struct mqtt_client *c, const struct mqtt_evt *evt)
{
	if (evt->type == MQTT_EVT_CONNACK) {
		connected = evt->result == 0;
	} else if (evt->type == MQTT_EVT_DISCONNECT) {
		connected = false;
	} else if (evt->type == MQTT_EVT_PUBLISH) {
		on_interval(c, evt->param.publish.message.payload.len);
	}
}

static int publish(const struct reading *r)
{
	char text[16];
	struct mqtt_publish_param msg = {
		.message.topic.topic = MQTT_UTF8_LITERAL("roof/temperature"),
		.message.payload.data = (uint8_t *)text,
	};

	msg.message.payload.len = snprintk(text, sizeof(text), "%s%d.%d", r->milli < 0 ? "-" : "",
					   abs(r->milli) / 1000, abs(r->milli) % 1000 / 100);
	return mqtt_publish(&client, &msg);
}

static int connect_to_broker(void)
{
	static struct sockaddr_storage address;
	struct mqtt_topic topic = {.topic = MQTT_UTF8_LITERAL("roof/interval")};
	struct mqtt_subscription_list wanted = {.list = &topic, .list_count = 1, .message_id = 1};
	struct zsock_addrinfo hints = {.ai_family = AF_INET, .ai_socktype = SOCK_STREAM};
	struct zsock_addrinfo *found;
	int err;

	if (zsock_getaddrinfo(BROKER, PORT, &hints, &found) != 0) {
		return -EHOSTUNREACH;
	}
	memcpy(&address, found->ai_addr, found->ai_addrlen);
	zsock_freeaddrinfo(found);

	mqtt_client_init(&client);
	client.broker = &address;
	client.evt_cb = on_mqtt;
	client.client_id = MQTT_UTF8_LITERAL("roof-node");
	client.rx_buf = rx;
	client.rx_buf_size = sizeof(rx);
	client.tx_buf = tx;
	client.tx_buf_size = sizeof(tx);

	err = mqtt_connect(&client);
	if (err != 0) {
		return err;
	}
	broker.fd = client.transport.tcp.sock;
	broker.events = ZSOCK_POLLIN;
	if (zsock_poll(&broker, 1, 5000) > 0) {
		mqtt_input(&client);
	}
	if (!connected) {
		mqtt_abort(&client);
		return -ETIMEDOUT;
	}
	return mqtt_subscribe(&client, &wanted);
}

static void uplink_thread(void *a, void *b, void *c)
{
	const struct zbus_channel *chan;
	struct reading r;
	int err;

	while (1) {
		err = connect_to_broker();
		printk("broker: %d\n", err);
		while (err == 0 && connected) {
			if (zbus_sub_wait(&uplink, &chan, K_MSEC(200)) == 0) {
				zbus_chan_read(&readings, &r, K_FOREVER);
				err = publish(&r);
			}
			if (zsock_poll(&broker, 1, 0) > 0) {
				err = mqtt_input(&client);
			}
			mqtt_live(&client);
		}
		k_sleep(K_SECONDS(5));
	}
}

K_THREAD_DEFINE(uplink_id, 4096, uplink_thread, NULL, NULL, NULL, 8, 0, 1000);
