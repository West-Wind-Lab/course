/*
 * Lesson B09: a blinking LED you can talk to.
 *
 * The shell runs on the console UART. Besides its own commands (help,
 * kernel, device, log), this app adds one: "blink" shows the period,
 * "blink 200" sets it. Each toggle is a debug message: "log enable inf
 * app" in the shell hides them, "log enable dbg app" shows them again.
 */
#include <stdlib.h>
#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/logging/log.h>
#include <zephyr/shell/shell.h>

LOG_MODULE_REGISTER(app, LOG_LEVEL_DBG);

static const struct gpio_dt_spec led = GPIO_DT_SPEC_GET(DT_ALIAS(led0), gpios);
static atomic_t period_ms = ATOMIC_INIT(1000);

static int cmd_blink(const struct shell *sh, size_t argc, char **argv)
{
	if (argc == 1) {
		shell_print(sh, "period: %ld ms", (long)atomic_get(&period_ms));
		return 0;
	}

	char *end;
	long ms = strtol(argv[1], &end, 10);

	if (*end != '\0' || ms < 50 || ms > 5000) {
		shell_error(sh, "give a period from 50 to 5000 ms");
		return -EINVAL;
	}
	atomic_set(&period_ms, ms);
	shell_print(sh, "period now %ld ms", ms);
	return 0;
}

/* blink [ms]: one mandatory argument (the name), one optional. */
SHELL_CMD_ARG_REGISTER(blink, NULL, "Show or set the blink period: blink [ms]",
		       cmd_blink, 1, 1);

int main(void)
{
	bool on = false;

	if (!gpio_is_ready_dt(&led) || gpio_pin_configure_dt(&led, GPIO_OUTPUT_INACTIVE) < 0) {
		LOG_ERR("LED not ready");
		return 0;
	}
	LOG_INF("blinking every %ld ms", (long)atomic_get(&period_ms));

	while (1) {
		on = !on;
		gpio_pin_set_dt(&led, on);
		LOG_DBG("LED %s", on ? "on" : "off");
		k_msleep(atomic_get(&period_ms));
	}
	return 0;
}
