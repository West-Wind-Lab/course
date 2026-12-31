/*
 * Plays the phone in the simulator: finds "roof station", connects, reads the
 * temperature, subscribes to it, asks for one every two seconds, and goes
 * away. Then it connects once more.
 */

#include <string.h>
#include <zephyr/bluetooth/bluetooth.h>
#include <zephyr/bluetooth/conn.h>
#include <zephyr/bluetooth/gatt.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

#include "../../station/src/roof.h"

static struct bt_conn *station;
static uint16_t temperature, interval;	/* handles */
static K_SEM_DEFINE(done, 0, 1);

static bool is_ours(struct bt_data *data, void *found)
{
	static const char name[] = "roof station";

	if (data->type == BT_DATA_NAME_COMPLETE && data->data_len == strlen(name) &&
	    memcmp(data->data, name, strlen(name)) == 0) {
		*(bool *)found = true;
	}
	return true;
}

static void on_scan(const bt_addr_le_t *addr, int8_t rssi, uint8_t type, struct net_buf_simple *ad)
{
	bool found = false;

	bt_data_parse(ad, is_ours, &found);
	if (found && station == NULL) {
		printk("found: roof station\n");
		bt_le_scan_stop();
		bt_conn_le_create(addr, BT_CONN_LE_CREATE_CONN, BT_LE_CONN_PARAM_DEFAULT, &station);
	}
}

static void on_connected(struct bt_conn *conn, uint8_t err)
{
	printk("connected: %d\n", err);
	k_sem_give(&done);
}

static void on_disconnected(struct bt_conn *conn, uint8_t reason)
{
	printk("disconnected\n");
	bt_conn_unref(station);
	station = NULL;
	k_sem_give(&done);
}

BT_CONN_CB_DEFINE(callbacks) = {.connected = on_connected, .disconnected = on_disconnected};

static uint8_t on_found(struct bt_conn *conn, const struct bt_gatt_attr *attr,
			struct bt_gatt_discover_params *params)
{
	const struct bt_gatt_chrc *chrc;

	if (attr == NULL) {
		k_sem_give(&done);
		return BT_GATT_ITER_STOP;
	}
	chrc = attr->user_data;
	if (bt_uuid_cmp(chrc->uuid, BT_UUID_TEMPERATURE) == 0) {
		temperature = chrc->value_handle;
	} else if (bt_uuid_cmp(chrc->uuid, BT_UUID_INTERVAL) == 0) {
		interval = chrc->value_handle;
	}
	return BT_GATT_ITER_CONTINUE;
}

static void show(const char *how, const void *data)
{
	int16_t value;

	memcpy(&value, data, sizeof(value));
	printk("%s: %d.%02d\n", how, value / 100, value % 100);
}

static uint8_t on_read(struct bt_conn *conn, uint8_t err, struct bt_gatt_read_params *params,
		       const void *data, uint16_t length)
{
	if (data != NULL) {
		show("read", data);
	}
	k_sem_give(&done);
	return BT_GATT_ITER_STOP;
}

static uint8_t on_notify(struct bt_conn *conn, struct bt_gatt_subscribe_params *params,
			 const void *data, uint16_t length)
{
	if (data != NULL) {
		show("notified", data);
	}
	return BT_GATT_ITER_CONTINUE;
}

static void on_write(struct bt_conn *conn, uint8_t err, struct bt_gatt_write_params *params)
{
	printk("written: %d\n", err);
	k_sem_give(&done);
}

static bool find(int seconds)
{
	bt_le_scan_start(BT_LE_SCAN_ACTIVE, on_scan);
	if (k_sem_take(&done, K_SECONDS(seconds)) != 0) {
		printk("nothing found\n");
		return false;
	}
	return true;
}

int main(void)
{
	static struct bt_gatt_discover_params discover = {
		.func = on_found,
		.start_handle = BT_ATT_FIRST_ATTRIBUTE_HANDLE,
		.end_handle = BT_ATT_LAST_ATTRIBUTE_HANDLE,
		.type = BT_GATT_DISCOVER_CHARACTERISTIC,
	};
	static struct bt_gatt_read_params read = {.func = on_read, .handle_count = 1};
	static struct bt_gatt_subscribe_params subscribe = {
		.notify = on_notify,
		.value = BT_GATT_CCC_NOTIFY,
	};
	static const uint8_t two = 2;
	static struct bt_gatt_write_params write = {
		.func = on_write,
		.data = &two,
		.length = 1,
	};

	bt_enable(NULL);
	if (!find(10)) {
		return 0;
	}
	bt_gatt_discover(station, &discover);
	k_sem_take(&done, K_FOREVER);

	read.single.handle = temperature;
	bt_gatt_read(station, &read);
	k_sem_take(&done, K_FOREVER);

	subscribe.value_handle = temperature;
	subscribe.ccc_handle = temperature + 1;
	bt_gatt_subscribe(station, &subscribe);
	k_sleep(K_SECONDS(12));

	write.handle = interval;
	bt_gatt_write(station, &write);
	k_sem_take(&done, K_FOREVER);
	k_sleep(K_SECONDS(5));

	bt_conn_disconnect(station, BT_HCI_ERR_REMOTE_USER_TERM_CONN);
	k_sem_take(&done, K_FOREVER);
	k_sleep(K_SECONDS(1));
	find(10);
	return 0;
}
