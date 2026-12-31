/* The last 1000 values, four bytes each. */
#include "history.h"

static float history[HISTORY_LEN];

void history_put(size_t i, float value)
{
	history[i] = value;
}

float history_get(size_t i)
{
	return history[i];
}
