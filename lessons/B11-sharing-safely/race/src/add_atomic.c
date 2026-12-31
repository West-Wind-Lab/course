/* Lesson B11: add() with an atomic counter (experiments/atomic.conf). */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include <zephyr/sys/atomic.h>

#include "race.h"

LOG_MODULE_DECLARE(app, LOG_LEVEL_INF);

static atomic_t counter;

void add(const char *name)
{
	work(3);
	/* Read, add 1 and write as one step; returns the value before. */
	atomic_val_t old = atomic_inc(&counter);

	LOG_INF("%s: %ld -> %ld", name, (long)old, (long)old + 1);
}

int total(void)
{
	return (int)atomic_get(&counter);
}
