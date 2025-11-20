# load kernel at 0x80000000
# kernel.ld place following code to 0x80000000

# single core

.section .text 
.global _entry 
_entry:




# set sp
la sp, stack0 
li a0,1024*4
add sp,sp,a0

call start
spin:
j spin

