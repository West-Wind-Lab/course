/*
 * The station from I18, now with MQTT and a web page. main() waits for the
 * network, starts the web server (web.c) and publishes the temperature
 * (publish.c); after any error it connects again.
 */

#include <zephyr/kernel.h>
#include <zephyr/net/conn_mgr_monitor.h>
#include <zephyr/net/dhcpv4.h>
#include <zephyr/net/http/server.h>
#include <zephyr/net/net_if.h>
#include <zephyr/net/net_mgmt.h>
#include <zephyr/net/wifi_mgmt.h>
#include <zephyr/sys/printk.h>

#include "station.h"

static K_SEM_DEFINE(online, 0, 1);
static struct net_mgmt_event_callback callback;

static void on_event(struct net_mgmt_event_callback *cb, uint64_t event, struct net_if *iface)
{
	if (event == NET_EVENT_L4_CONNECTED) {
		k_sem_give(&online);
	}
}

/* No sensor here: one tenth warmer every five seconds. Yours reads the sensor. */
int temperature(void)
{
	return 215 + (int)(k_uptime_seconds() / 5) % 20;
}

int main(void)
{
	struct net_if *iface = net_if_get_default();
	char address[NET_IPV4_ADDR_LEN];

	net_mgmt_init_event_callback(&callback, on_event, NET_EVENT_L4_CONNECTED);
	net_mgmt_add_event_callback(&callback);
#ifdef CONFIG_WIFI
	net_mgmt(NET_REQUEST_WIFI_CONNECT_STORED, iface, NULL, 0);
#endif
	net_dhcpv4_start(iface);
	k_sem_take(&online, K_FOREVER);

	net_addr_ntop(AF_INET, net_if_ipv4_get_global_addr(iface, NET_ADDR_PREFERRED),
		      address, sizeof(address));
	printk("my address is %s\n", address);

	http_server_start();

	while (1) {
		printk("the broker is gone: %d\n", publish_forever());
		k_sleep(K_SECONDS(5));
	}
}
