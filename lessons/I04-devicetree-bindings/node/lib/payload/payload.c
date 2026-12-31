#include <stdio.h>
#include <stdlib.h>

#include <zephyr/logging/log.h>
#include <zephyr/sys/util.h>
#include <node/payload.h>

LOG_MODULE_REGISTER(payload, CONFIG_NODE_PAYLOAD_LOG_LEVEL);

#define DECIMALS CONFIG_NODE_PAYLOAD_DECIMALS
#define UNIT     (IS_ENABLED(CONFIG_NODE_PAYLOAD_FAHRENHEIT) ? "F" : "C")

/* what to divide the thousandths by to keep DECIMALS digits */
static const int32_t cut[] = {1000, 100, 10, 1};

int payload(char *buf, size_t size, int32_t milli)
{
	if (IS_ENABLED(CONFIG_NODE_PAYLOAD_FAHRENHEIT)) {
		milli = milli * 9 / 5 + 32000;
	}

	const char *sign = milli < 0 ? "-" : "";
	int32_t whole = abs(milli) / 1000;
	int32_t part = abs(milli) % 1000 / cut[DECIMALS];
	int n;

	if (DECIMALS == 0) {
		n = snprintf(buf, size, "%s%d %s", sign, whole, UNIT);
	} else {
		n = snprintf(buf, size, "%s%d.%0*d %s", sign, whole, DECIMALS, part, UNIT);
	}
	LOG_DBG("%d -> \"%s\"", milli, buf);
	return n;
}
