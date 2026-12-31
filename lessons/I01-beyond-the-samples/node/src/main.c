/* SPDX-License-Identifier: Apache-2.0 */
/* The channel, and a boot counter kept with the settings subsystem:
 * settings_load() hands the saved value to boots_set(), main() adds one
 * and saves it again. */
#include <errno.h>
#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include <zephyr/settings/settings.h>
#include "node.h"

LOG_MODULE_REGISTER(node);

/* Its name, its message type, no validator, no user data, the observers
 * zbus tells about a new message, and the message it starts with. */
ZBUS_CHAN_DEFINE(reading_chan,
		 struct reading,
		 NULL,
		 NULL,
		 ZBUS_OBSERVERS(logger, uplink),
		 ZBUS_MSG_INIT(0));

static uint32_t boots;

static int boots_set(const char *key, size_t len, settings_read_cb read, void *arg)
{
	if (strcmp(key, "boots") != 0 || len != sizeof(boots)) {
		return -ENOENT;
	}
	return read(arg, &boots, sizeof(boots)) == sizeof(boots) ? 0 : -EIO;
}

SETTINGS_STATIC_HANDLER_DEFINE(node, "node", NULL, boots_set, NULL, NULL);

int main(void)
{
	if (settings_subsys_init() != 0 || settings_load() != 0) {
		LOG_ERR("no settings storage");
		return 0;
	}
	boots++;
	settings_save_one("node/boots", &boots, sizeof(boots));
	LOG_INF("boot %u", boots);
	return 0;
}
