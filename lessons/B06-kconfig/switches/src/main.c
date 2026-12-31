/*
 * West Wind Lab B06, Kconfig: an app that changes what it does when
 * Kconfig options change (prj.conf, debug.conf, menuconfig), with no
 * change to this file.
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include <zephyr/debug/thread_analyzer.h>

LOG_MODULE_REGISTER(app);

int main(void)
{
#ifdef CONFIG_LOG
	printk("logging on, default level %d\n", CONFIG_LOG_DEFAULT_LEVEL);
#else
	printk("logging off\n");
#endif

	if (IS_ENABLED(CONFIG_THREAD_ANALYZER)) {
		thread_analyzer_print(0);
	} else {
		printk("thread analyzer off\n");
	}

	LOG_INF("an info message");
	LOG_DBG("a debug message");
	return 0;
}
