#ifndef STATION_H
#define STATION_H

/* The temperature in tenths of a degree: 215 is 21.5. */
int temperature(void);

/* Connects to the broker and publishes until something fails. */
int publish_forever(void);

#endif
