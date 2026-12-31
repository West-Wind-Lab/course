/*
 * Lesson B09: printk next to the logging subsystem.
 *
 * main.c is the module "app", registered at level INF: its LOG_DBG is
 * left out. src/sensor.c is the module "sensor", at the level Kconfig
 * gives it (DBG in prj.conf).
 */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include <zephyr/sys/printk.h>

#include "sensor.h"

LOG_MODULE_REGISTER(app, LOG_LEVEL_INF);

int main(void)
{
	printk("printk: just the text\n");

	LOG_ERR("an error, code %d", -5);
	LOG_WRN("a warning, %d %% left", 15);
	LOG_INF("information: running on %s", CONFIG_BOARD_TARGET);
	LOG_DBG("a detail for debugging, value %d", 42);

	for (int i = 1; i <= 3; i++) {
		int t = sensor_read();

		LOG_INF("reading %d: %d.%d C", i, t / 10, t % 10);
		k_msleep(1000);
	}
	return 0;
}
