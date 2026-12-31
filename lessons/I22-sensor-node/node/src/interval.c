/* The seconds between two readings: anybody can change them, and the flash
 * remembers them.
 */

#include <errno.h>
#include <zephyr/kernel.h>
#include <zephyr/settings/settings.h>

#include "node.h"

static int32_t interval = 5;
static K_SEM_DEFINE(changed, 0, 1);

static int node_set(const char *key, size_t len, settings_read_cb read, void *arg)
{
	if (settings_name_steq(key, "interval", NULL) && len == sizeof(interval)) {
		return read(arg, &interval, sizeof(interval)) < 0 ? -EIO : 0;
	}
	return -ENOENT;
}

SETTINGS_STATIC_HANDLER_DEFINE(node, "node", NULL, node_set, NULL, NULL);

int interval_get(void)
{
	return interval;
}

int interval_set(int seconds)
{
	if (seconds < 1 || seconds > 3600) {
		return -EINVAL;
	}
	interval = seconds;
	k_sem_give(&changed);
	return settings_save_one("node/interval", &interval, sizeof(interval));
}

void interval_wait(void)
{
	k_sem_take(&changed, K_SECONDS(interval));
}
