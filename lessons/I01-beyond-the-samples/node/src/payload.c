/* SPDX-License-Identifier: Apache-2.0 */
/* A reading as text, "24.50" for 24500 thousandths of a degree: two
 * decimals, cut rather than rounded, and a minus sign below zero. */
#include <stdio.h>
#include <stdlib.h>
#include "payload.h"

int payload(char *buf, size_t size, int32_t milli)
{
	return snprintf(buf, size, "%s%d.%02d", milli < 0 ? "-" : "",
			abs(milli) / 1000, abs(milli) % 1000 / 10);
}
