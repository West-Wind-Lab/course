/* Two threads with neighbouring stacks: the parser's grows with its message. */
#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/debug/thread_analyzer.h> /* needs kernel.h before it */

#define STACK_SIZE 768

K_THREAD_STACK_ARRAY_DEFINE(stacks, 2, STACK_SIZE);
static struct k_thread counter, parser;

static void count(void *a, void *b, void *c)
{
	volatile uint32_t ticks[8] = {0};

	while (ticks[0] < 8) {
		ticks[0]++;
		k_msleep(100);
		printk("counter: %u\n", ticks[0]);
	}
}

static int parse(int level)
{
	volatile char text[64];

	memset((void *)text, 'x', sizeof(text));
	return level > 1 ? parse(level - 1) + text[0] : text[0];
}

static void run_parser(void *a, void *b, void *c)
{
	k_msleep(250);
	printk("parser: %d levels\n", CONFIG_LEVELS);
	parse(CONFIG_LEVELS);
	printk("parser: done\n");
	k_sleep(K_FOREVER);
}

int main(void)
{
	k_thread_create(&counter, stacks[0], STACK_SIZE, count, NULL, NULL, NULL, 5, 0, K_NO_WAIT);
	k_thread_name_set(&counter, "counter");
	k_thread_create(&parser, stacks[1], STACK_SIZE, run_parser, NULL, NULL, NULL, 6, 0,
			K_NO_WAIT);
	k_thread_name_set(&parser, "parser");
	k_msleep(550);
	if (IS_ENABLED(CONFIG_THREAD_ANALYZER)) {
		thread_analyzer_print(0);
	}
	return 0;
}
