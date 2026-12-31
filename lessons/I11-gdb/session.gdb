# The session of lesson I11: GDB on a core dump (capture.sh)
set pagination off
set print frame-arguments none
set trace-commands on
target remote localhost:1234
backtrace
frame 2
print *job
info threads
