/* A small wind station: a shell, a log, and the last 1000 values. */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include <zephyr/shell/shell.h>

#include "history.h"

LOG_MODULE_REGISTER(station, LOG_LEVEL_INF);

static size_t last;

static int cmd_last(const struct shell *sh, size_t argc, char **argv)
{
	shell_print(sh, "last: %.1f", (double)history_get(last));
	return 0;
}
SHELL_CMD_REGISTER(last, NULL, "Show the last value", cmd_last);

int main(void)
{
	for (size_t i = 0;; i = (i + 1) % HISTORY_LEN) {
		history_put(i, 4.0f + (float)(i % 30) / 10.0f);
		last = i;
		LOG_INF("wind: %.1f m/s", (double)history_get(i));
		k_msleep(1000);
	}
	return 0;
}
