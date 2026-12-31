/* SPDX-License-Identifier: Apache-2.0 */
#ifndef PAYLOAD_H
#define PAYLOAD_H

#include <stddef.h>
#include <stdint.h>

/* A reading as text: "24.50" for 24500 thousandths of a degree. */
int payload(char *buf, size_t size, int32_t milli);

#endif
