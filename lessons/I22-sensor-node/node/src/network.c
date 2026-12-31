/* As in I18: Wi-Fi or a cable, an address, and then the uplink may start. */

#include <zephyr/kernel.h>
#include <zephyr/net/conn_mgr_monitor.h>
#include <zephyr/net/dhcpv4.h>
#include <zephyr/net/net_if.h>
#include <zephyr/net/net_mgmt.h>
#include <zephyr/net/wifi_mgmt.h>

#include "node.h"

static K_SEM_DEFINE(online, 0, 1);
static struct net_mgmt_event_callback callback;

static void on_event(struct net_mgmt_event_callback *cb, uint64_t event, struct net_if *iface)
{
	k_sem_give(&online);
}

void network_start(void)
{
	struct net_if *iface = net_if_get_default();

	net_mgmt_init_event_callback(&callback, on_event, NET_EVENT_L4_CONNECTED);
	net_mgmt_add_event_callback(&callback);
#ifdef CONFIG_WIFI
	net_mgmt(NET_REQUEST_WIFI_CONNECT_STORED, iface, NULL, 0);
#endif
	net_dhcpv4_start(iface);
	k_sem_take(&online, K_FOREVER);
	printk("online\n");
}
