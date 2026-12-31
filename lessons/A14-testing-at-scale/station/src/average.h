/* SPDX-License-Identifier: Apache-2.0 */
#pragma once

#include <stdint.h>

/* Keep a reading, in thousandths of a degree */
void average_add(int32_t milli);

/* The average of the last four readings (of fewer, right after a start) */
int32_t average_get(void);

/* Forget all readings */
void average_reset(void);
