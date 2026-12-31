/* SPDX-License-Identifier: Apache-2.0 */
/* Only with the emulated chip: one degree colder every second. */
#include <zephyr/kernel.h>
#include <thermo/emul.h>

static const struct emul *const chip = EMUL_DT_GET(DT_NODELABEL(thermo));

static void colder(struct k_timer *timer)
{
	static int32_t milli = 21500;

	milli -= 1000;
	thermo_emul_set(chip, milli);
}

K_TIMER_DEFINE(weather, colder, NULL);

static void after_ten_seconds(struct k_timer *timer)
{
	printk("the chip was awake for %d ms of %d\n", (int)thermo_emul_awake(chip),
	       (int)k_uptime_get());
}

K_TIMER_DEFINE(report, after_ten_seconds, NULL);

static int weather_start(void)
{
	k_timer_start(&weather, K_MSEC(500), K_MSEC(1000));
	k_timer_start(&report, K_MSEC(10500), K_FOREVER);
	return 0;
}
SYS_INIT(weather_start, APPLICATION, 0);
