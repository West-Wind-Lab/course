/* What to do with a crash: restart, and send the dump home the next time. */
#include <zephyr/kernel.h> /* first: coredump.h needs it */
#include <zephyr/debug/coredump.h>
#include <zephyr/fatal.h>
#include <zephyr/sys/printk.h>
#include <zephyr/sys/reboot.h>

#include "station.h"

void k_sys_fatal_error_handler(unsigned int reason, const struct arch_esf *esf)
{
	printk("station: restart\n\n");
	sys_reboot(SYS_REBOOT_COLD);
}

void send_dump_home(void)
{
#ifdef CONFIG_DEBUG_COREDUMP
	static uint8_t part[32];

	if (coredump_query(COREDUMP_QUERY_HAS_STORED_DUMP, NULL) != 1) {
		return;
	}
	int size = coredump_query(COREDUMP_QUERY_GET_STORED_DUMP_SIZE, NULL);

	printk("station: a dump from last time, %d bytes\n", size);
	printk("#CD:BEGIN#\n");
	for (int at = 0; at < size; at += sizeof(part)) {
		struct coredump_cmd_copy_arg copy = {at, part, MIN(sizeof(part), size - at)};

		coredump_cmd(COREDUMP_CMD_COPY_STORED_DUMP, &copy);
		printk("#CD:");
		for (int i = 0; i < copy.length; i++) {
			printk("%02x", part[i]);
		}
		printk("\n");
	}
	printk("#CD:END#\n");
	coredump_cmd(COREDUMP_CMD_ERASE_STORED_DUMP, NULL);
	k_sleep(K_FOREVER); /* this demo ends here */
#endif
}
