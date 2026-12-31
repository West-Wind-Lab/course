/* A reader that is sometimes late, and a writer that is in its way. */
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

/* A smaller number goes first. */
#ifdef CONFIG_READER_FIRST
#define READER_PRIORITY 3
#else
#define READER_PRIORITY 7
#endif
#define WRITER_PRIORITY 5

static K_SEM_DEFINE(time_to_read, 0, 10);
static int64_t due;
static int worst;

static void ring(struct k_timer *timer)
{
	due = k_uptime_ticks();
	k_sem_give(&time_to_read);
}
static K_TIMER_DEFINE(every_10_ms, ring, NULL);

static void reader(void *a, void *b, void *c)
{
	while (1) {
		k_sem_take(&time_to_read, K_FOREVER);
		worst = MAX(worst, (int)k_ticks_to_ms_floor32(k_uptime_ticks() - due));
		k_busy_wait(1000); /* read the wind: 1 ms */
	}
}

static void writer(void *a, void *b, void *c)
{
	while (1) {
		k_msleep(33);
		k_busy_wait(8000); /* save a page: 8 ms */
	}
}

K_THREAD_DEFINE(reader_id, 1024, reader, NULL, NULL, NULL, READER_PRIORITY, 0, 0);
K_THREAD_DEFINE(writer_id, 1024, writer, NULL, NULL, NULL, WRITER_PRIORITY, 0, 0);

int main(void)
{
	k_thread_name_set(reader_id, "reader");
	k_thread_name_set(writer_id, "writer");
	k_timer_start(&every_10_ms, K_MSEC(10), K_MSEC(10));
	k_msleep(300);
	printk("reader: %d ms late at worst\n", worst);
	return 0;
}
