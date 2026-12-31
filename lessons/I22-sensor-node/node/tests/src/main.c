#include <zephyr/settings/settings.h>
#include <zephyr/ztest.h>
#include <thermo/emul.h>
#include "node.h"

static const struct emul *const chip = EMUL_DT_GET(DT_NODELABEL(thermo));

ZBUS_SUBSCRIBER_DEFINE(listener, 4);
ZBUS_CHAN_ADD_OBS(readings, listener, 1);

ZTEST(node, test_cold_reading_on_the_bus)
{
	const struct zbus_channel *chan;
	struct reading r;

	thermo_emul_set(chip, -5500);
	zassert_ok(interval_set(1));
	k_msleep(1500);
	while (zbus_sub_wait(&listener, &chan, K_NO_WAIT) == 0) {
	}
	zassert_ok(zbus_sub_wait(&listener, &chan, K_SECONDS(2)));
	zassert_ok(zbus_chan_read(&readings, &r, K_MSEC(100)));
	zassert_equal(r.milli, -5500);
}

ZTEST(node, test_wrong_interval)
{
	zassert_ok(interval_set(2));
	zassert_equal(interval_set(0), -EINVAL);
	zassert_equal(interval_set(4000), -EINVAL);
	zassert_equal(interval_get(), 2);
}

static void *setup(void)
{
	zassert_ok(settings_subsys_init());
	return NULL;
}

ZTEST_SUITE(node, NULL, setup, NULL, NULL, NULL);
