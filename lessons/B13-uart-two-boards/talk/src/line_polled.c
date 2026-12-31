/* SPDX-License-Identifier: Apache-2.0 */
/*
 * Receiving lines by polling: uart_poll_in() gives one byte and returns
 * 0, or returns -1 when no byte has arrived. Between tries the thread
 * sleeps for a millisecond.
 */
#include <zephyr/kernel.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/logging/log.h>
#include "line.h"

LOG_MODULE_DECLARE(app);

void line_init(const struct device *uart)
{
	ARG_UNUSED(uart); /* nothing to set up */
}

void line_read(const struct device *uart, char line[LINE_SIZE])
{
	unsigned int empty = 0;
	size_t len = 0;
	unsigned char c;

	for (;;) {
		if (uart_poll_in(uart, &c) != 0) {
			empty++; /* nothing yet: look again in 1 ms */
			k_msleep(1);
			continue;
		}
		if (c == '\n') {
			break;
		}
		if (len < LINE_SIZE - 1) {
			line[len++] = c;
		}
	}
	line[len] = '\0';
	LOG_INF("%u empty polls", empty);
}
