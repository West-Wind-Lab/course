/* Lesson B11: what main.c and the three versions of add() share. */
#ifndef RACE_H
#define RACE_H

/* Keep the CPU busy for about ms milliseconds (main.c). */
void work(int ms);

/* Add 1 to the shared counter, and log it (add_plain.c, add_mutex.c or
 * add_atomic.c, chosen by Kconfig).
 */
void add(const char *name);

/* The counter's value at the end. */
int total(void);

#endif
