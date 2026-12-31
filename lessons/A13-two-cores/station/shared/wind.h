/* What the two programs say to each other. Both include this file, so the
 * messages have the same shape on both sides.
 */
#include <stdint.h>

struct wind {
	uint32_t number;
	uint32_t speed; /* centimetres a second */
};

struct interval {
	uint32_t ms;
};
