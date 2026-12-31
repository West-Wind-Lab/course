/* SPDX-License-Identifier: Apache-2.0 */
#pragma once

#include <stddef.h>
#include <stdint.h>

/* Send one line for each hour of the day; returns how many characters. */
int report_send(const int32_t hours[24], void (*send)(const char *text));
