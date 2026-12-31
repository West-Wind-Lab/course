/* SPDX-License-Identifier: Apache-2.0 */
/* Only with the emulated chip: it gets colder, half a second after each reading. */
#include <zephyr/kernel.h>
#include <thermo/emul.h>

static const struct emul *const chip = EMUL_DT_GET(DT_NODELABEL(thermo));

static void colder(struct k_timer *timer)
{
	static const int32_t milli[] = {500, -5500};
	static size_t next;

	if (next < ARRAY_SIZE(milli)) {
		thermo_emul_set(chip, milli[next++]);
	}
}

K_TIMER_DEFINE(weather, colder, NULL);

static int weather_start(void)
{
	k_timer_start(&weather, K_MSEC(500), K_MSEC(1000));
	return 0;
}
SYS_INIT(weather_start, APPLICATION, 0);
