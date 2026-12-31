/* SPDX-License-Identifier: Apache-2.0 */
#include <stdio.h>
#include "report.h"

int report_send(const int32_t hours[24], void (*send)(const char *text))
{
	char line[48];
	int length = 0;

	for (int h = 0; h < 24; h++) {
		length += snprintf(line, sizeof(line), "%02d:00 %d.%d degrees\n",
				   h, hours[h] / 1000, hours[h] % 1000 / 100);
		send(line);
	}
	return length;
}
