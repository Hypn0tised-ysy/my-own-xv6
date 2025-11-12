# load kernel at 0x80000000
# kernel.ld place following code to 0x80000000

# single core

.section .text 
.global _entry 
_entry:

# clear bss section
la t0, __bss_start     # t0 = start
la t1, __bss_end       # t1 = end
bss_clear:
    beq t0, t1, bss_done
    sb zero, 0(t0)
    addi t0, t0, 1
    j bss_clear
bss_done:

# set sp
la sp, stack0 
li a0,1024*4
add sp,sp,a0

call start
spin:
j spin

