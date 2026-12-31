/* SPDX-License-Identifier: Apache-2.0 */
#include <zephyr/ztest.h>
#include <zephyr/drivers/sensor.h>
#include <thermo/emul.h>

static const struct device *const thermo = DEVICE_DT_GET(DT_NODELABEL(thermo));
static const struct emul *const chip = EMUL_DT_GET(DT_NODELABEL(thermo));

ZTEST(thermo, test_below_zero)
{
	struct sensor_value temp;

	thermo_emul_set(chip, -5500);
	zassert_ok(sensor_sample_fetch(thermo));
	zassert_ok(sensor_channel_get(thermo, SENSOR_CHAN_AMBIENT_TEMP, &temp));
	zassert_equal(sensor_value_to_milli(&temp), -5500);
}

ZTEST(thermo, test_no_humidity)
{
	zassert_equal(sensor_sample_fetch_chan(thermo, SENSOR_CHAN_HUMIDITY), -ENOTSUP);
}

ZTEST_SUITE(thermo, NULL, NULL, NULL, NULL, NULL);
