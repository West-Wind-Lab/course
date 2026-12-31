/* Lesson B11: add() with a mutex around read, work, write
 * (experiments/mutex.conf).
 */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

#include "race.h"

LOG_MODULE_DECLARE(app, LOG_LEVEL_INF);

static int counter;
K_MUTEX_DEFINE(lock);

void add(const char *name)
{
	k_mutex_lock(&lock, K_FOREVER);
	int value = counter;     /* 1. read */

	work(3);                 /* 2. work out the new value */
	counter = value + 1;     /* 3. write */
	LOG_INF("%s: %d -> %d", name, value, value + 1);
	k_mutex_unlock(&lock);
}

int total(void)
{
	return counter;
}
