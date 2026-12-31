/* SPDX-License-Identifier: Apache-2.0 */
/* How many times does the flash erase a block for 10,000 saves? */
#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/settings/settings.h>
#include <zephyr/stats/stats.h>

static int find_erases(struct stats_hdr *hdr, void *arg, const char *name, uint16_t off)
{
	if (strcmp(name, "flash_erase_calls") == 0) {
		*(uint32_t *)arg = *(uint32_t *)((uint8_t *)hdr + off);
	}
	return 0;
}

static uint32_t erases(void)
{
	uint32_t n = 0;

	stats_walk(stats_group_find("flash_sim_stats"), find_erases, &n);
	return n;
}

static void save(const char *what, int step)
{
	uint32_t before = erases();
	int errors = 0;

	for (int32_t i = 1; i <= 10000; i++) {
		int32_t value = i * step;

		errors += settings_save_one("station/offset", &value, sizeof(value)) != 0;
	}
	printk("10000 saves, %s: %u erases, %d errors\n", what, erases() - before, errors);
}

int main(void)
{
	settings_subsys_init();
	save("the same value", 0);
	save("a new value", 1);
	return 0;
}
