/*
 * A connected sensor node: this file only starts the parts, and decides
 * whether a new version is good.
 */

#include <stdlib.h>
#include <zephyr/app_version.h>
#include <zephyr/kernel.h>
#include <zephyr/settings/settings.h>
#include <zephyr/sys/printk.h>
#ifdef CONFIG_MCUBOOT_IMG_MANAGER
#include <zephyr/dfu/mcuboot.h>
#include <zephyr/sys/reboot.h>
#endif

#include "node.h"

ZBUS_SUBSCRIBER_DEFINE(check, 1);
ZBUS_CHAN_ADD_OBS(readings, check, 3);

static void on_reading(const struct zbus_channel *chan)
{
	const struct reading *r = zbus_chan_const_msg(chan);

	printk("%s%d.%d C\n", r->milli < 0 ? "-" : "", abs(r->milli) / 1000,
	       abs(r->milli) % 1000 / 100);
}

ZBUS_LISTENER_DEFINE(console, on_reading);
ZBUS_CHAN_ADD_OBS(readings, console, 1);

/* A new version is good if a reading comes over the bus within ten seconds. */
static void check_version(void)
{
#ifdef CONFIG_MCUBOOT_IMG_MANAGER
	const struct zbus_channel *chan;

	if (boot_is_img_confirmed()) {
		return;
	}
	if (zbus_sub_wait(&check, &chan, K_SECONDS(10)) != 0) {
		printk("no reading: back to the old version\n");
		k_msleep(100);
		sys_reboot(SYS_REBOOT_COLD);
	}
	boot_write_img_confirmed();
	printk("this version is good\n");
#endif
}

int main(void)
{
	settings_subsys_init();
	settings_load();
	printk("node %s, a reading every %d s\n", APP_VERSION_STRING, interval_get());

	check_version();
#ifdef CONFIG_MQTT_LIB
	network_start();
#endif
	return 0;
}
