/* SPDX-License-Identifier: Apache-2.0 */
#include <zephyr/ztest.h>
#include "payload.h"

static char text[16];

ZTEST(payload, test_whole_degrees)
{
	payload(text, sizeof(text), 24000);
	zassert_str_equal(text, "24.00");
}

ZTEST(payload, test_below_zero)
{
	payload(text, sizeof(text), -500);
	zassert_str_equal(text, "-0.50");
}

ZTEST(payload, test_cut_not_rounded)
{
	payload(text, sizeof(text), 24999);
	zassert_str_equal(text, "24.99");
}

ZTEST_SUITE(payload, NULL, NULL, NULL, NULL, NULL);
