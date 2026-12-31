#ifndef GUESTS_H
#define GUESTS_H

#include <zephyr/app_memory/app_memdomain.h>
#include <zephyr/kernel.h>

extern int wind;
extern int visits;
extern struct k_sem bell;

#ifdef CONFIG_USERSPACE
extern struct k_mem_partition guest_room;
#endif

void clumsy(void *a, void *b, void *c);
void ringer(void *a, void *b, void *c);
void cooler(void *a, void *b, void *c);

#endif
