/*
 * Lesson B09: a hundred log messages in a row, with no pause.
 *
 * Immediate mode (native_sim's default) prints each one inside the call.
 * Deferred mode (the default on the boards; on native_sim add
 * experiments/deferred.conf) copies each one into a buffer for the log
 * thread, which cannot run until main stops: the buffer fills up.
 */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(burst, LOG_LEVEL_INF);

int main(void)
{
	LOG_INF("before the burst");
	for (int i = 1; i <= 100; i++) {
		LOG_INF("message %d of 100", i);
	}
	LOG_INF("after the burst");
	return 0;
}
