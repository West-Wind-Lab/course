/* The same messages from a heap and from a slab. */
#include <zephyr/kernel.h>
#include <zephyr/sys/sys_heap.h>

#define COUNT 8

K_HEAP_DEFINE(heap, 1024);
K_MEM_SLAB_DEFINE_STATIC(slab, 112, COUNT, 8);

int main(void)
{
	void *block[COUNT + 2] = {0};
	int n = 0;

	while (n < COUNT + 2 && (block[n] = k_heap_alloc(&heap, 100, K_NO_WAIT)) != NULL) {
		n++;
	}
	printk("heap: %d blocks of 100 bytes\n", n);
	for (int i = 0; i < n; i += 2) {
		k_heap_free(&heap, block[i]);
	}
	printk("heap: freed %d of them, %d bytes\n", (n + 1) / 2, (n + 1) / 2 * 100);
	printk("heap: 200 bytes in one piece: %s\n",
	       k_heap_alloc(&heap, 200, K_NO_WAIT) ? "yes" : "no");

	for (int i = 0; i < COUNT; i++) {
		k_mem_slab_alloc(&slab, &block[i], K_NO_WAIT);
	}
	printk("slab: %u used, %u free\n", k_mem_slab_num_used_get(&slab),
	       k_mem_slab_num_free_get(&slab));
	printk("slab: one more, no wait: %d\n", k_mem_slab_alloc(&slab, &block[COUNT], K_NO_WAIT));
	k_mem_slab_free(&slab, block[3]);
	printk("slab: one back, one more: %d\n",
	       k_mem_slab_alloc(&slab, &block[COUNT], K_NO_WAIT));
	return 0;
}
