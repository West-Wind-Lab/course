/* In Zephyr 4.5.0, the second core's program is loaded without its last
 * eight bytes (default_appcpu.ld counts from an aligned start). Without this
 * padding, that is the list of shadow channels.
 */
SECTION_PROLOGUE(last_area,,)
{
	LONG(0) LONG(0) LONG(0) LONG(0)
} GROUP_ROM_LINK_IN(RAMABLE_REGION, ROMABLE_REGION)
