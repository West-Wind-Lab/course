/*
 * Lesson B11: what counter++ is on the processor.
 *
 * Built for the Nucleo only, to read its machine code: capture.sh
 * disassembles the two functions below. A plain increment is a load, an
 * add and a store, three instructions an interrupt can come between. The
 * atomic one repeats an exclusive load and store until nothing came in
 * between.
 */
#include <zephyr/kernel.h>
#include <zephyr/sys/atomic.h>

int counter;
atomic_t safe_counter;

__attribute__((noinline)) void plain_increment(void)
{
	counter++;
}

__attribute__((noinline)) void atomic_increment(void)
{
	atomic_inc(&safe_counter);
}

int main(void)
{
	plain_increment();
	atomic_increment();
	printk("counter %d, safe_counter %ld\n", counter, (long)atomic_get(&safe_counter));
	return 0;
}
