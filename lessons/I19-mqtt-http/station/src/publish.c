/* MQTT: connect to the broker, then publish the temperature every five seconds. */

#include <errno.h>
#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/net/mqtt.h>
#include <zephyr/net/socket.h>
#include <zephyr/sys/printk.h>

#include "station.h"

#define BROKER "pc.lan"
#define PORT   "1883"

#define TEMPERATURE "roof/temperature"
#define STATUS      "roof/status"

static struct mqtt_client client;
static struct zsock_pollfd broker;
static uint8_t rx[128], tx[128];
static bool connected;

static void on_mqtt(struct mqtt_client *c, const struct mqtt_evt *evt)
{
	if (evt->type == MQTT_EVT_CONNACK) {
		connected = evt->result == 0;
	} else if (evt->type == MQTT_EVT_DISCONNECT) {
		connected = false;
	}
}

static int publish(const char *topic, const char *text, bool retain)
{
	struct mqtt_publish_param msg = {
		.message.topic.topic = MQTT_UTF8_LITERAL(""),
		.message.payload.data = (uint8_t *)text,
		.message.payload.len = strlen(text),
		.retain_flag = retain,
	};

	msg.message.topic.topic.utf8 = topic;
	msg.message.topic.topic.size = strlen(topic);
	return mqtt_publish(&client, &msg);
}

/* What the broker sends us, for up to `ms` milliseconds. */
static void listen_to_broker(int ms)
{
	if (zsock_poll(&broker, 1, ms) > 0) {
		mqtt_input(&client);
	}
}

static int connect_to_broker(void)
{
	static struct mqtt_utf8 gone = MQTT_UTF8_LITERAL("offline");
	static struct mqtt_topic status = {.topic = MQTT_UTF8_LITERAL(STATUS)};
	static struct sockaddr_storage address;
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
	client.client_id = MQTT_UTF8_LITERAL("roof-station");
	client.rx_buf = rx;
	client.rx_buf_size = sizeof(rx);
	client.tx_buf = tx;
	client.tx_buf_size = sizeof(tx);

	/* The last will: the broker publishes this when we are gone */
	client.will_topic = &status;
	client.will_message = &gone;
	client.will_retain = 1;

	err = mqtt_connect(&client);
	if (err != 0) {
		return err;
	}
	broker.fd = client.transport.tcp.sock;
	broker.events = ZSOCK_POLLIN;
	listen_to_broker(5000);
	if (!connected) {
		mqtt_abort(&client);
		return -ETIMEDOUT;
	}
	return 0;
}

int publish_forever(void)
{
	char text[16];
	int value;
	int err = connect_to_broker();

	if (err == 0) {
		printk("connected to the broker\n");
		err = publish(STATUS, "online", true);
	}
	while (err == 0) {
		value = temperature();
		snprintk(text, sizeof(text), "%d.%d", value / 10, value % 10);
		err = publish(TEMPERATURE, text, false);
		listen_to_broker(5000);
		if (err == 0 && !connected) {
			err = -ENOTCONN;
		}
	}
	return err;
}
