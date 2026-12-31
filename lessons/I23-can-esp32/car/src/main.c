#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>
#include "car.h"

int main(void)
{
	int err;

	if (!device_is_ready(bus)) {
		printk("no CAN controller\n");
		return 0;
	}

	if (IS_ENABLED(CONFIG_APP_ALONE)) {
		err = can_set_mode(bus, CAN_MODE_LOOPBACK);
		if (err) {
			printk("no loopback: %d\n", err);
			return 0;
		}
	}

	err = can_start(bus);
	if (err) {
		printk("no start: %d\n", err);
		return 0;
	}
	printk("%s: started\n", bus->name);
	return 0;
}
