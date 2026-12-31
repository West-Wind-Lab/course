# The debugging session of lesson B17, typed by GDB itself (capture.sh)
set pagination off
set trace-commands on
target remote :1234
break average
continue
backtrace
print *m
finish
continue
print m->sum
next
print i
next
print *m
delete
watch desk.sum
continue
continue
info breakpoints
delete
tbreak average
continue
set var m->sum = 0
finish
detach
