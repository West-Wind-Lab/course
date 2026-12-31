/* The simulator has no Stop mode: wait, as the real one would. */
#include <zephyr/kernel.h>
#include <zephyr/pm/pm.h>

void pm_state_set(enum pm_state state, uint8_t substate)
{
	k_cpu_idle();
}

void pm_state_exit_post_ops(enum pm_state state, uint8_t substate)
{
}
