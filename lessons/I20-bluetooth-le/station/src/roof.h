/* The names of our service and its values, for the station and the phone. */

#ifndef ROOF_H
#define ROOF_H

#include <zephyr/bluetooth/uuid.h>

/* Our own: made once with uuidgen, the last digit counts up */
#define ROOF_SERVICE  BT_UUID_128_ENCODE(0x3f1a7c60, 0x52d4, 0x4b8e, 0x9a07, 0xc1d2e3f4a5b0)
#define ROOF_INTERVAL BT_UUID_128_ENCODE(0x3f1a7c60, 0x52d4, 0x4b8e, 0x9a07, 0xc1d2e3f4a5b1)

#define BT_UUID_ROOF     BT_UUID_DECLARE_128(ROOF_SERVICE)
#define BT_UUID_INTERVAL BT_UUID_DECLARE_128(ROOF_INTERVAL)

#endif
