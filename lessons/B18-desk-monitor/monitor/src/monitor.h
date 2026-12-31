/*
 * Lesson B18: what the desk monitor's files share.
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#ifndef MONITOR_H
#define MONITOR_H

#include <stdlib.h>
#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/gpio.h>

/* board.c: the parts the board's devicetree names */
extern const struct device *const ambient;
extern const struct gpio_dt_spec status_led;
extern const struct gpio_dt_spec alarm_led;

/* reader.c puts one in the queue each period; main() takes them out. */
struct reading {
	uint32_t number;	/* 1, 2, 3, ... */
	int32_t milli;		/* thousandths of a degree */
};

extern struct k_msgq readings;

/* A temperature in thousandths as "24.50": three printf arguments, the
 * sign on its own so that -0.25 does not print as 0.25 (B14). */
#define CELSIUS_FMT "%s%d.%02d"
#define CELSIUS(milli) ((milli) < 0 ? "-" : ""), abs(milli) / 1000, abs(milli) % 1000 / 10

#endif /* MONITOR_H */
