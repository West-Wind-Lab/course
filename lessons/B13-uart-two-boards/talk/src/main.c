/* SPDX-License-Identifier: Apache-2.0 */
/*
 * Two boards, one UART line between them. The asking board sends
 * "ping 1", "ping 2", ...; the answering board answers each with
 * "pong 1", "pong 2", ... The line is the UART the devicetree alias
 * "peer" names, so this file is the same on every board.
 */
#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/logging/log.h>
#include "line.h"

LOG_MODULE_REGISTER(app, LOG_LEVEL_INF);

static const struct device *const peer = DEVICE_DT_GET(DT_ALIAS(peer));

/* Send text and a '\n', one byte at a time: uart_poll_out() waits until
 * the transmitter takes the byte.
 */
void line_send(const struct device *uart, const char *text)
{
	for (const char *c = text; *c != '\0'; c++) {
		uart_poll_out(uart, *c);
	}
	uart_poll_out(uart, '\n');
}

#if defined(CONFIG_TALK_ASK)
static void talk(void)
{
	char line[LINE_SIZE];

	for (int n = 1; n <= CONFIG_TALK_COUNT; n++) {
		snprintk(line, sizeof(line), "ping %d", n);
		int64_t sent = k_uptime_get();

		line_send(peer, line);
		LOG_INF("sent \"%s\"", line);
		if (IS_ENABLED(CONFIG_TALK_BURST)) {
			continue; /* all at once: read the answers afterwards */
		}
		line_read(peer, line);
		LOG_INF("got \"%s\" after %lld ms", line, k_uptime_get() - sent);
		k_msleep(200);
	}
	if (IS_ENABLED(CONFIG_TALK_BURST)) {
		for (;;) {
			line_read(peer, line);
			LOG_INF("got \"%s\"", line);
		}
	}
}
#else
static void talk(void)
{
	char line[LINE_SIZE];
	char answer[LINE_SIZE];

	for (;;) {
		line_read(peer, line);
		LOG_INF("got \"%s\"", line);
		if (CONFIG_TALK_WORK_MS > 0) {
			k_msleep(CONFIG_TALK_WORK_MS); /* a slow job for each line */
		}
		if (strncmp(line, "ping ", 5) == 0) {
			snprintk(answer, sizeof(answer), "pong %s", line + 5);
			line_send(peer, answer);
			LOG_INF("sent \"%s\"", answer);
		}
	}
}
#endif

int main(void)
{
	if (!device_is_ready(peer)) {
		LOG_ERR("%s is not ready", peer->name);
		return 0;
	}
	line_init(peer);
	talk();
	return 0;
}
