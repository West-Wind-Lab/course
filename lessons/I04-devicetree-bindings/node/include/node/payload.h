#ifndef NODE_PAYLOAD_H
#define NODE_PAYLOAD_H

#include <stddef.h>
#include <stdint.h>

/* A reading in thousandths of a degree as text, cut and not rounded, with
 * CONFIG_NODE_PAYLOAD_DECIMALS digits after the point and the unit chosen
 * in Kconfig: 24250 -> "24.25 C" (or "75.65 F"). Returns what snprintf
 * returns. */
int payload(char *buf, size_t size, int32_t milli);

#endif
