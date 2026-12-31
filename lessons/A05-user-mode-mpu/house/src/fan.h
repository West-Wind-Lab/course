#ifndef FAN_H
#define FAN_H

#include <zephyr/kernel.h>

__syscall int fan_speed(int percent);

#include <zephyr/syscalls/fan.h>

#endif
