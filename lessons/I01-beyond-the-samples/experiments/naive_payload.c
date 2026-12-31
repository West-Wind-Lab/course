/* SPDX-License-Identifier: Apache-2.0 */
/* The first try at payload(), which the test catches: between 0 and -1
 * degree, milli / 1000 is 0, and 0 has no sign, so -500 prints as "0.50". */
#include <stdio.h>
#include <stdlib.h>
#include "payload.h"

int payload(char *buf, size_t size, int32_t milli)
{
	return snprintf(buf, size, "%d.%02d", milli / 1000, abs(milli % 1000) / 10);
}
