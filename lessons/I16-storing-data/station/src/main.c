/* SPDX-License-Identifier: Apache-2.0 */
#include <errno.h>
#include <zephyr/kernel.h>
#include <zephyr/settings/settings.h>

static int32_t offset; /* corrects the sensor, in thousandths of a degree */

static int station_set(const char *key, size_t len, settings_read_cb read, void *arg)
{
	if (settings_name_steq(key, "offset", NULL) && len == sizeof(offset)) {
		return read(arg, &offset, sizeof(offset)) < 0 ? -EIO : 0;
	}
	return -ENOENT;
}

SETTINGS_STATIC_HANDLER_DEFINE(station, "station", NULL, station_set, NULL, NULL);

int main(void)
{
	int err = settings_subsys_init();

	if (err) {
		printk("no storage: error %d\n", err);
		return 0;
	}

	settings_load();
	printk("offset: %d\n", offset);

	if (offset == 0) { /* not calibrated yet */
		offset = -300;
		err = settings_save_one("station/offset", &offset, sizeof(offset));
		printk("saved %d: %s\n", offset, err ? "failed" : "ok");
	}
	return 0;
}
