/* Lesson B11: add() with no protection (the default). */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

#include "race.h"

LOG_MODULE_DECLARE(app, LOG_LEVEL_INF);

static int counter;

void add(const char *name)
{
	int value = counter;     /* 1. read */

	work(3);                 /* 2. work out the new value */
	counter = value + 1;     /* 3. write */
	LOG_INF("%s: %d -> %d", name, value, value + 1);
}

int total(void)
{
	return counter;
}
