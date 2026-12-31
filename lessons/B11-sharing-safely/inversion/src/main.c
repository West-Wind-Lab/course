/*
 * Lesson B11: priority inversion.
 *
 * low (priority 9) takes the lock and works 60 ms holding it. high (5)
 * starts a little later and needs the same lock. medium (7) starts after
 * that, needs no lock, and works 100 ms. A lower number is more urgent.
 *
 * By default the lock is a mutex: while a more urgent thread waits for it,
 * its owner runs at that thread's priority. With
 * experiments/semaphore_lock.conf the lock is a semaphore, which has no
 * owner and changes no priority.
 */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(app, LOG_LEVEL_INF);

static void work(int ms)
{
	for (int i = 0; i < ms; i++) {
		k_busy_wait(1000);
	}
}

#if defined(CONFIG_INVERSION_SEMAPHORE)
K_SEM_DEFINE(lock_sem, 1, 1);

static void lock(void)
{
	k_sem_take(&lock_sem, K_FOREVER);
}

static void unlock(void)
{
	k_sem_give(&lock_sem);
}
#else
K_MUTEX_DEFINE(lock_mutex);

static void lock(void)
{
	k_mutex_lock(&lock_mutex, K_FOREVER);
}

static void unlock(void)
{
	k_mutex_unlock(&lock_mutex);
}
#endif

static int my_priority(void)
{
	return k_thread_priority_get(k_current_get());
}

static void low_job(void *p1, void *p2, void *p3)
{
	lock();
	LOG_INF("low: has the lock");
	work(25);
	LOG_INF("low: still working, priority %d", my_priority());
	work(35);
	LOG_INF("low: gives the lock back, priority %d", my_priority());
	unlock();
	LOG_INF("low: done, priority %d", my_priority());
}

static void high_job(void *p1, void *p2, void *p3)
{
	int64_t asked = k_uptime_get();

	LOG_INF("high: wants the lock");
	lock();
	LOG_INF("high: has the lock, after %lld ms", k_uptime_get() - asked);
	work(10);
	unlock();
	LOG_INF("high: done");
}

static void medium_job(void *p1, void *p2, void *p3)
{
	LOG_INF("medium: start, needs no lock");
	work(100);
	LOG_INF("medium: done");
}

/* The last value is a start delay in milliseconds. */
K_THREAD_DEFINE(low, 1024, low_job, NULL, NULL, NULL, 9, 0, 0);
K_THREAD_DEFINE(high, 1024, high_job, NULL, NULL, NULL, 5, 0, 10);
K_THREAD_DEFINE(medium, 1024, medium_job, NULL, NULL, NULL, 7, 0, 20);

int main(void)
{
	return 0;
}
