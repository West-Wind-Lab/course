/* SPDX-License-Identifier: Apache-2.0 */
#include <zephyr/sys/util.h>
#include "average.h"

static int32_t last[4];
static size_t next, count;

void average_add(int32_t milli)
{
	last[next] = milli;
	next++;
	if (next == ARRAY_SIZE(last)) {
		next = 0;
	}
	count = MIN(count + 1, ARRAY_SIZE(last));
}

int32_t average_get(void)
{
	int32_t sum = 0;

	for (size_t i = 0; i < count; i++) {
		sum += last[i];
	}
	return count ? sum / (int32_t)count : 0;
}

void average_reset(void)
{
	next = 0;
	count = 0;
}
