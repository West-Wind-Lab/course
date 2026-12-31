# The debugger's session of lesson A03: from the first instruction to main()
# on the emulated board. capture.sh runs it; every value is read from the
# program.
set pagination off
target remote :1234

printf "== table\n"
printf "0x00000000: 0x%08x\n", *(unsigned *)0
printf "0x00000004: 0x%08x\n", *(unsigned *)4
info symbol *(unsigned *)0 - 4
info symbol *(unsigned *)4

printf "== start\n"
printf "pc: 0x%08x\n", $pc
printf "sp: 0x%08x\n", $sp
info symbol $pc

# the assembler lines, one by one, until the first C function
printf "== reset\n"
frame
set $goal = (unsigned)&z_prep_c & ~1
while $pc < $goal || $pc > $goal + 8
  stepi
end

printf "== memory\n"
set $kept = (unsigned)&__data_region_load_start + ((unsigned)&lucky - (unsigned)&__data_region_start)
printf "in flash: %d\n", *(int *)$kept
printf "in RAM: %d\n", lucky
break z_cstart
continue
printf "== c ready\n"
printf "in flash: %d\n", *(int *)$kept
printf "in RAM: %d\n", lucky

break before_kernel
continue
printf "== before_kernel\n"
info symbol $sp
break after_kernel
continue
printf "== after_kernel\n"
info symbol $sp
bt
break main
continue
printf "== main\n"
printf "calls: %d\n", calls
