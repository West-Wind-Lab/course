/* SPDX-License-Identifier: Apache-2.0 */
#include <stdio.h>
#include "report.h"

int report_send(const int32_t hours[24], void (*send)(const char *text))
{
	char day[4096] = "";
	int length = 0;

	for (int h = 0; h < 24; h++) {
		length += snprintf(day + length, sizeof(day) - length,
				   "%02d:00 %d.%d degrees\n",
				   h, hours[h] / 1000, hours[h] % 1000 / 100);
	}
	send(day);
	return length;
}
