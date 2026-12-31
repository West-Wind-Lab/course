/* One word in the shared memory: 1 when the sensor is awake. */
#include <zephyr/devicetree.h>
#include <zephyr/sys/sys_io.h>

#define AWAKE DT_REG_ADDR(DT_NODELABEL(awake))
