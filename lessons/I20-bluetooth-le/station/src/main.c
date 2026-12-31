/*
 * The station as a Bluetooth LE device. It tells everybody near it that it is
 * here (advertising); a phone connects, reads the temperature, is told about
 * every new one (notify), and can change how often that is (write).
 */

#include <zephyr/bluetooth/bluetooth.h>
#include <zephyr/bluetooth/conn.h>
#include <zephyr/bluetooth/gatt.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

#include "roof.h"

static int16_t temperature = 2150;	/* hundredths of a degree: 21.50 */
static uint8_t interval = 5;		/* seconds */

static ssize_t read_temperature(struct bt_conn *conn, const struct bt_gatt_attr *attr,
				void *buf, uint16_t len, uint16_t offset)
{
	return bt_gatt_attr_read(conn, attr, buf, len, offset, &temperature, sizeof(temperature));
}

static ssize_t read_interval(struct bt_conn *conn, const struct bt_gatt_attr *attr,
			     void *buf, uint16_t len, uint16_t offset)
{
	return bt_gatt_attr_read(conn, attr, buf, len, offset, &interval, sizeof(interval));
}

static ssize_t write_interval(struct bt_conn *conn, const struct bt_gatt_attr *attr,
			      const void *buf, uint16_t len, uint16_t offset, uint8_t flags)
{
	uint8_t seconds = len == 1 ? *(const uint8_t *)buf : 0;

	if (seconds == 0) {
		return BT_GATT_ERR(BT_ATT_ERR_VALUE_NOT_ALLOWED);
	}
	interval = seconds;
	printk("every %d s now\n", interval);
	return len;
}

BT_GATT_SERVICE_DEFINE(roof,
	BT_GATT_PRIMARY_SERVICE(BT_UUID_ROOF),
	BT_GATT_CHARACTERISTIC(BT_UUID_TEMPERATURE, BT_GATT_CHRC_READ | BT_GATT_CHRC_NOTIFY,
			       BT_GATT_PERM_READ, read_temperature, NULL, NULL),
	BT_GATT_CCC(NULL, BT_GATT_PERM_READ | BT_GATT_PERM_WRITE),
	BT_GATT_CHARACTERISTIC(BT_UUID_INTERVAL, BT_GATT_CHRC_READ | BT_GATT_CHRC_WRITE,
			       BT_GATT_PERM_READ | BT_GATT_PERM_WRITE,
			       read_interval, write_interval, NULL),
);

static const struct bt_data here[] = {
	BT_DATA_BYTES(BT_DATA_FLAGS, BT_LE_AD_GENERAL | BT_LE_AD_NO_BREDR),
	BT_DATA(BT_DATA_NAME_COMPLETE, CONFIG_BT_DEVICE_NAME, sizeof(CONFIG_BT_DEVICE_NAME) - 1),
};

static void advertise(void)
{
	int err = bt_le_adv_start(BT_LE_ADV_CONN_FAST_2, here, ARRAY_SIZE(here), NULL, 0);

	printk("advertising: %d\n", err);
}

static void on_connected(struct bt_conn *conn, uint8_t err)
{
	printk("connected: %d\n", err);
}

static void on_disconnected(struct bt_conn *conn, uint8_t reason)
{
	printk("disconnected: 0x%02x\n", reason);
}

BT_CONN_CB_DEFINE(callbacks) = {
	.connected = on_connected,
	.disconnected = on_disconnected,
	.recycled = advertise,
};

int main(void)
{
	if (bt_enable(NULL) != 0) {
		printk("no Bluetooth\n");
		return 0;
	}
	advertise();

	while (1) {
		k_sleep(K_SECONDS(interval));
		temperature += 10;	/* your station reads the sensor here */
		bt_gatt_notify(NULL, &roof.attrs[1], &temperature, sizeof(temperature));
	}
}
