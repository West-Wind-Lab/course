#include <zephyr/irq.h>
#include <zephyr/kernel.h>

/* Two interrupt lines of the chip that nothing else uses here. */
#define SLOW_LINE 29
#define FAST_LINE 30

static const char *seen[8];
static size_t used;

static void note(const char *what)
{
	seen[used++] = what;
}

static void fast_isr(const void *arg)
{
	note("    fast: in and out");
}

static void slow_isr(const void *arg)
{
	note("  slow: starts");
	NVIC_SetPendingIRQ(FAST_LINE);
	k_busy_wait(100);
	note("  slow: ends");
}

int main(void)
{
	/* a lower number is more urgent */
	IRQ_CONNECT(SLOW_LINE, 3, slow_isr, NULL, 0);
	IRQ_CONNECT(FAST_LINE, 1, fast_isr, NULL, 0);
	irq_enable(SLOW_LINE);
	irq_enable(FAST_LINE);

	note("main: triggers slow");
	NVIC_SetPendingIRQ(SLOW_LINE);
	note("main: goes on");

	for (size_t i = 0; i < used; i++) {
		printk("%s\n", seen[i]);
	}
	return 0;
}
