/* SPDX-License-Identifier: Apache-2.0 */
#include <zephyr/ztest.h>
#include "average.h"

static void before(void *fixture)
{
	average_reset();
}

ZTEST(average, test_one_reading)
{
	average_add(20000);
	zassert_equal(average_get(), 20000);
}

ZTEST(average, test_many_readings)
{
	for (int i = 0; i < 10; i++) {
		average_add(20000);
	}
	zassert_equal(average_get(), 20000);
}

ZTEST_SUITE(average, NULL, NULL, before, NULL, NULL);
