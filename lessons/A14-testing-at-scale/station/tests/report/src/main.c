/* SPDX-License-Identifier: Apache-2.0 */
#include <string.h>
#include <zephyr/ztest.h>
#include "report.h"

static size_t sent;

static void count(const char *text)
{
	sent += strlen(text);
}

ZTEST(report, test_a_whole_day)
{
	int32_t hours[24] = {0};

	zassert_equal(report_send(hours, count), 24 * 18);
	zassert_equal(sent, 24 * 18);
}

ZTEST_SUITE(report, NULL, NULL, NULL, NULL, NULL);
