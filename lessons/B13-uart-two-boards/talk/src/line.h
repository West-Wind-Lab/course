/* SPDX-License-Identifier: Apache-2.0 */
/*
 * Lines of text over a UART: bytes up to a '\n'. line_send() is in
 * main.c; line_init() and line_read() come from line_polled.c or
 * line_irq.c, whichever Kconfig chose.
 */
#ifndef LINE_H
#define LINE_H

#include <zephyr/device.h>

#define LINE_SIZE 32 /* a line and its '\0'; longer lines are cut */

void line_send(const struct device *uart, const char *text);
void line_init(const struct device *uart);
void line_read(const struct device *uart, char line[LINE_SIZE]);

#endif /* LINE_H */
