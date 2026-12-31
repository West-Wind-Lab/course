/* SPDX-License-Identifier: Apache-2.0 */
#include <zephyr/drivers/gpio.h>
#include <zephyr/ztest.h>

static const struct gpio_dt_spec out = GPIO_DT_SPEC_GET(DT_PATH(zephyr_user), out_gpios);
static const struct gpio_dt_spec in = GPIO_DT_SPEC_GET(DT_PATH(zephyr_user), in_gpios);

ZTEST(wire, test_the_other_end)
{
	zassert_ok(gpio_pin_configure_dt(&out, GPIO_OUTPUT_LOW));
	zassert_ok(gpio_pin_configure_dt(&in, GPIO_INPUT));

	for (int level = 0; level < 2; level++) {
		gpio_pin_set_dt(&out, level);
		k_busy_wait(100);
		zassert_equal(gpio_pin_get_dt(&in), level);
	}
}

ZTEST_SUITE(wire, NULL, NULL, NULL, NULL, NULL);
