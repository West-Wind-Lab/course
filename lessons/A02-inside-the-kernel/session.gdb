# The debugger's session of lesson A02: stop the emulated board in the middle
# of one thread switch. capture.sh runs it; every line it prints is read from
# the stopped program.
set pagination off
target remote :1234

break k_sem_give if sem == &ready
continue
printf "== give\n"
printf "running: %s\n", _kernel.cpus[0].current->name
printf "waiter_id: state 0x%02x\n", _k_thread_obj_waiter_id.base.thread_state
printf "first in the queue: %s\n", ((struct k_thread *)ready.wait_q.waitq.head)->name
printf "ready: count %u\n", ready.count
delete

break z_arm_pendsv
continue
printf "== pendsv\n"
printf "running: %s\n", _kernel.cpus[0].current->name
printf "next: %s\n", _kernel.ready_q.cache->name
printf "waiter_id: state 0x%02x\n", _k_thread_obj_waiter_id.base.thread_state
printf "queue empty: %d\n", ready.wait_q.waitq.head == &ready.wait_q.waitq
printf "ready: count %u\n", ready.count
printf "== stack\n"
set $s = (unsigned *)$psp
printf "r0  0x%08x\n", $s[0]
printf "r1  0x%08x\n", $s[1]
printf "r2  0x%08x\n", $s[2]
printf "r3  0x%08x\n", $s[3]
printf "r12 0x%08x\n", $s[4]
printf "lr  0x%08x\n", $s[5]
printf "pc  0x%08x\n", $s[6]
printf "psr 0x%08x\n", $s[7]
delete

# step to where the current thread has changed, then to the way out
printf "== switch\n"
printf "current: %s\n", _kernel.cpus[0].current->name
while _kernel.cpus[0].current == &_k_thread_obj_giver_id
  stepi
end
printf "current: %s\n", _kernel.cpus[0].current->name
printf "saved in giver_id: stack 0x%08x\n", _k_thread_obj_giver_id.callee_saved.psp
printf "stack: 0x%08x\n", $psp
while $psp == _k_thread_obj_giver_id.callee_saved.psp
  stepi
end
printf "stack: 0x%08x\n", $psp
info symbol $psp
printf "== back\n"
tbreak *(((unsigned *)$psp)[6] & ~1)
continue
stepi 2
bt 3
