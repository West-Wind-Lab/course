# The crash, opened at the desk (code/capture.sh starts the server).
set pagination off
target remote localhost:1234
echo == where\n
backtrace
echo == count\n
print count
