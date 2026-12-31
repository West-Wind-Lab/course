# The hang, opened at the desk.
set pagination off
set print frame-arguments none
target remote localhost:1234
echo == threads\n
info threads
echo == sender\n
thread 2
backtrace
echo == where it waits\n
frame 8
