/*
 * The station, now with updates over the air: main() waits for the network
 * and fetches the new version (update.c). A new version that reaches the
 * network confirms itself.
 */
#include <zephyr/kernel.h>
#include <zephyr/mgmt/fota_http.h>
#include <zephyr/net/conn_mgr_monitor.h>
#include <zephyr/net/dhcpv4.h>
#include <zephyr/net/net_if.h>
#include <zephyr/net/net_mgmt.h>
#include <zephyr/net/wifi_mgmt.h>
#include <zephyr/sys/printk.h>

int update(void);

#ifdef CONFIG_WIFI
static K_SEM_DEFINE(online, 0, 1);
static struct net_mgmt_event_callback callback;

static void on_event(struct net_mgmt_event_callback *cb, uint64_t event, struct net_if *iface)
{
	if (event == NET_EVENT_L4_CONNECTED) {
		k_sem_give(&online);
	}
}

static void wait_for_network(void)
{
	struct net_if *iface = net_if_get_default();

	net_mgmt_init_event_callback(&callback, on_event, NET_EVENT_L4_CONNECTED);
	net_mgmt_add_event_callback(&callback);
	net_mgmt(NET_REQUEST_WIFI_CONNECT_STORED, iface, NULL, 0);
	net_dhcpv4_start(iface);
	k_sem_take(&online, K_FOREVER);
}
#else
static void wait_for_network(void)
{
	/* the simulator uses the PC's network: it is there */
}
#endif

int main(void)
{
	int err;

	wait_for_network();
	if (fota_http_confirm_pending()) {
		fota_http_confirm(0);
	}

	err = update();
	if (err != 0) {
		printk("no update (%d)\n", err);
	} else {
		printk("the new version is in slot 1\n");
	}

	return 0;
}
