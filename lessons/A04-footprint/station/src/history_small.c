/* The last 1000 values in tenths, two bytes each. */
#include <stdint.h>

#include "history.h"

static int16_t history[HISTORY_LEN];

void history_put(size_t i, float value)
{
	history[i] = (int16_t)(value * 10.0f + 0.5f);
}

float history_get(size_t i)
{
	return history[i] / 10.0f;
}
