#include <stdio.h>
#include <stdlib.h>

#include <node/payload.h>

int payload(char *buf, size_t size, int32_t milli)
{
	return snprintf(buf, size, "%s%d.%02d", milli < 0 ? "-" : "",
			abs(milli) / 1000, abs(milli) % 1000 / 10);
}
