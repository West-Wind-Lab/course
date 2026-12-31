/*
 * The station sends its temperature over the network: it waits until it is
 * connected, then every ten seconds it looks up the PC's name, opens a TCP
 * connection, sends one line and closes it. The same file runs on native_sim
 * (a virtual network card) and on the ESP32 (Wi-Fi).
 */

#include <errno.h>
#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/net/conn_mgr_monitor.h>
#include <zephyr/net/dhcpv4.h>
#include <zephyr/net/net_if.h>
#include <zephyr/net/net_mgmt.h>
#include <zephyr/net/socket.h>
#include <zephyr/net/wifi_mgmt.h>
#include <zephyr/sys/printk.h>

#define SERVER "pc.lan"
#define PORT   "4242"

static K_SEM_DEFINE(online, 0, 1);
static struct net_mgmt_event_callback callback;

static void on_event(struct net_mgmt_event_callback *cb, uint64_t event, struct net_if *iface)
{
	if (event == NET_EVENT_L4_CONNECTED) {
		k_sem_give(&online);
	}
}

static int send_line(const char *line)
{
	struct zsock_addrinfo hints = {.ai_family = AF_INET, .ai_socktype = SOCK_STREAM};
	struct zsock_addrinfo *server;
	int sock, err = 0;

	if (zsock_getaddrinfo(SERVER, PORT, &hints, &server) != 0) {
		return -EHOSTUNREACH;
	}

	sock = zsock_socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
	if (zsock_connect(sock, server->ai_addr, server->ai_addrlen) < 0 ||
	    zsock_send(sock, line, strlen(line), 0) < 0) {
		err = -errno;
	}

	zsock_close(sock);
	zsock_freeaddrinfo(server);
	return err;
}

int main(void)
{
	struct net_if *iface = net_if_get_default();
	char address[NET_IPV4_ADDR_LEN];
	int err;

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

	while (1) {
		err = send_line("temperature 21.5\n");
		if (err == 0) {
			printk("sent\n");
		} else {
			printk("not sent: %d\n", err);
		}
		k_sleep(K_SECONDS(10));
	}
}
