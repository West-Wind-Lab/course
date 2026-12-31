/* The guests: three small threads the house does not trust. */
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

#include "fan.h"
#include "guests.h"

K_APPMEM_PARTITION_DEFINE(guest_room);
K_APP_BMEM(guest_room) int visits;

void clumsy(void *a, void *b, void *c)
{
	visits++;
	wind = -1; /* a bug: not our variable */
	printk("clumsy: all done\n");
}

void ringer(void *a, void *b, void *c)
{
	visits++;
	k_sem_give(&bell);
	printk("ringer: ding\n");
}

void cooler(void *a, void *b, void *c)
{
	visits++;
	printk("cooler: 50 gives %d\n", fan_speed(50));
	printk("cooler: 900 gives %d\n", fan_speed(900));
}
