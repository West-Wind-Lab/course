#include <zephyr/init.h>
#include <zephyr/kernel.h>

static struct {
	const char *where;
	bool pre_kernel;
} seen[8];
static size_t used;

static void note(const char *where)
{
	seen[used].where = where;
	seen[used++].pre_kernel = k_is_pre_kernel();
}

#define NOTE_LEVEL(level)                                                      \
	static int note_##level(void)                                          \
	{                                                                      \
		note(#level);                                                  \
		return 0;                                                      \
	}                                                                      \
	SYS_INIT(note_##level, level, 99)

NOTE_LEVEL(EARLY);
NOTE_LEVEL(PRE_KERNEL_1);
NOTE_LEVEL(PRE_KERNEL_2);
NOTE_LEVEL(POST_KERNEL);
NOTE_LEVEL(APPLICATION);

static void urgent(void *a, void *b, void *c)
{
	note("a thread, priority -1");
}

static void normal(void *a, void *b, void *c)
{
	note("a thread, priority 5");
}

K_THREAD_DEFINE(t_urgent, 1024, urgent, NULL, NULL, NULL, -1, 0, 0);
K_THREAD_DEFINE(t_normal, 1024, normal, NULL, NULL, NULL, 5, 0, 0);

int main(void)
{
	note("main(), priority 0");
	k_msleep(10);
	for (size_t i = 0; i < used; i++) {
		printk("%u  %-22s %s\n", (unsigned int)i + 1, seen[i].where,
		       seen[i].pre_kernel ? "no threads yet" : "threads work");
	}
	return 0;
}
