#include <stddef.h>

void history_put(size_t i, float value);
float history_get(size_t i);
#define HISTORY_LEN 1000
