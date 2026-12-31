/* A worker runs jobs from a queue; one job has no function. */
#include <zephyr/kernel.h>

struct job {
	const char *name;
	void (*run)(int value);
	int value;
};

static void show(int value)
{
	printk("show: %d\n", value);
}

static struct job jobs[] = {
	{.name = "temperature", .run = show, .value = 21},
	{.name = "humidity", .run = show, .value = 40},
	{.name = "pressure", .value = 1013},
};

K_MSGQ_DEFINE(queue, sizeof(struct job *), 4, 4);
static K_SEM_DEFINE(button, 0, 1);

static void do_job(struct job *job)
{
	job->run(job->value);
}

static void work(void *a, void *b, void *c)
{
	struct job *job;

	while (1) {
		k_msgq_get(&queue, &job, K_FOREVER);
		do_job(job);
	}
}

static void wait_button(void *a, void *b, void *c)
{
	k_sem_take(&button, K_FOREVER);
	printk("button\n");
}

K_THREAD_DEFINE(worker, 2048, work, NULL, NULL, NULL, 5, 0, 0);
K_THREAD_DEFINE(buttons, 2048, wait_button, NULL, NULL, NULL, 6, 0, 0);

int main(void)
{
	for (int i = 0; i < ARRAY_SIZE(jobs); i++) {
		struct job *next = &jobs[i];

		k_msgq_put(&queue, &next, K_FOREVER);
		k_msleep(100);
	}
	return 0;
}
