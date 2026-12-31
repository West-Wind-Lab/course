#ifndef NODE_PAYLOAD_H
#define NODE_PAYLOAD_H

#include <stddef.h>
#include <stdint.h>

/* A reading in thousandths of a degree as text with two decimals, cut
 * and not rounded: 24250 -> "24.25", -500 -> "-0.50". Returns what
 * snprintf returns. */
int payload(char *buf, size_t size, int32_t milli);

#endif
