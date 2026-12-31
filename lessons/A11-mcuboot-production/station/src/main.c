/*
 * The station, with updates (lesson I17): MCUmgr receives a new version in
 * the background; a new version confirms itself, or restarts so that MCUboot
 * goes back to the old one.
 */
#include <zephyr/kernel.h>
#include <zephyr/app_version.h>
#include <zephyr/dfu/mcuboot.h>
#include <zephyr/sys/printk.h>
#include <zephyr/sys/reboot.h>

int self_test(void);

int main(void)
{
	printk("station %s\n", APP_VERSION_STRING);

	if (!boot_is_img_confirmed()) {
		if (self_test() != 0) {
			printk("self test failed\n");
			k_msleep(100);
			sys_reboot(SYS_REBOOT_COLD);
		}
		boot_write_img_confirmed();
		printk("confirmed\n");
	}

	return 0;
}
