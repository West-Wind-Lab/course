/* SPDX-License-Identifier: Apache-2.0 */
/*
 * Receiving lines with the interrupt-driven UART API, as Zephyr's sample
 * samples/drivers/uart/echo_bot does: the callback runs in the UART's
 * interrupt, adds each byte to a line, and queues whole lines; the
 * thread sleeps until a line is there.
 */
#include <zephyr/kernel.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/logging/log.h>
#include "line.h"

LOG_MODULE_DECLARE(app);

K_MSGQ_DEFINE(lines, LINE_SIZE, CONFIG_TALK_QUEUE_LINES, 4);
static atomic_t dropped;

static void on_uart(const struct device *uart, void *user_data)
{
	static char line[LINE_SIZE];
	static size_t len;
	uint8_t c;

	uart_irq_update(uart);
	if (!uart_irq_rx_ready(uart)) {
		return;
	}
	while (uart_fifo_read(uart, &c, 1) == 1) { /* every byte there */
		if (c != '\n') {
			if (len < LINE_SIZE - 1) {
				line[len++] = c;
			}
			continue;
		}
		line[len] = '\0';
		len = 0;
		if (k_msgq_put(&lines, line, K_NO_WAIT) != 0) {
			atomic_inc(&dropped); /* queue full: the line is lost */
		}
	}
}

void line_init(const struct device *uart)
{
	uart_irq_callback_user_data_set(uart, on_uart, NULL);
	uart_irq_rx_enable(uart);
}

void line_read(const struct device *uart, char line[LINE_SIZE])
{
	ARG_UNUSED(uart);
	k_msgq_get(&lines, line, K_FOREVER);

	atomic_val_t lost = atomic_clear(&dropped);

	if (lost > 0) {
		LOG_WRN("%ld lines dropped: the queue was full", (long)lost);
	}
}
