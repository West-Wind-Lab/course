# How many instructions run before main(): one step at a time from reset.
set pagination off
target remote :1234
set $n = 0
set $goal = (unsigned)&main & ~1
while $pc != $goal && $n < 200000
  stepi
  set $n = $n + 1
end
printf "instructions before main: %d\n", $n
