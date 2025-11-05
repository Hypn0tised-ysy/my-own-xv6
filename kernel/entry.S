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
la sp, stack_bottom 
li a0,1024*4
add sp,sp,a0

call kernel_main
spin:
j spin

# 调试
_start:
li t0, 0x10000000 # UART基地址
li t1, 'S' # 启动标记
sb t1, 0(t0) # 输出字符S表示启动
# 设置栈后再输出一个字符验证
la sp, stack_top
li t1, 'P' # 栈设置完成标记
sb t1, 0(t0)