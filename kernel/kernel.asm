
kernel/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
.section .text 
.global _entry 
_entry:

# clear bss section
la t0, __bss_start     # t0 = start
    80000000:	00000297          	auipc	t0,0x0
    80000004:	0e028293          	addi	t0,t0,224 # 800000e0 <__bss_end>
la t1, __bss_end       # t1 = end
    80000008:	00000317          	auipc	t1,0x0
    8000000c:	0d830313          	addi	t1,t1,216 # 800000e0 <__bss_end>

0000000080000010 <bss_clear>:
bss_clear:
    beq t0, t1, bss_done
    80000010:	00628663          	beq	t0,t1,8000001c <bss_done>
    sb zero, 0(t0)
    80000014:	00028023          	sb	zero,0(t0)
    addi t0, t0, 1
    80000018:	0285                	addi	t0,t0,1
    j bss_clear
    8000001a:	bfdd                	j	80000010 <bss_clear>

000000008000001c <bss_done>:
bss_done:

# set sp
la sp, stack_bottom 
    8000001c:	00000117          	auipc	sp,0x0
    80000020:	0c410113          	addi	sp,sp,196 # 800000e0 <__bss_end>
li a0,1024*4
    80000024:	6505                	lui	a0,0x1
add sp,sp,a0
    80000026:	912a                	add	sp,sp,a0

call kernel_main
    80000028:	022000ef          	jal	8000004a <kernel_main>

000000008000002c <spin>:
spin:
j spin
    8000002c:	a001                	j	8000002c <spin>

000000008000002e <_start>:

# 调试
_start:
li t0, 0x10000000 # UART基地址
    8000002e:	100002b7          	lui	t0,0x10000
li t1, 'S' # 启动标记
    80000032:	05300313          	li	t1,83
sb t1, 0(t0) # 输出字符S表示启动
    80000036:	00628023          	sb	t1,0(t0) # 10000000 <_entry-0x70000000>
# 设置栈后再输出一个字符验证
la sp, stack_top
    8000003a:	00001117          	auipc	sp,0x1
    8000003e:	0a610113          	addi	sp,sp,166 # 800010e0 <stack_top>
li t1, 'P' # 栈设置完成标记
    80000042:	05000313          	li	t1,80
    80000046:	00628023          	sb	t1,0(t0)

000000008000004a <kernel_main>:
#include "uart.h"

    8000004a:	1141                	addi	sp,sp,-16
    8000004c:	e406                	sd	ra,8(sp)
    8000004e:	e022                	sd	s0,0(sp)
    80000050:	0800                	addi	s0,sp,16
    80000052:	00000517          	auipc	a0,0x0
    80000056:	06e50513          	addi	a0,a0,110 # 800000c0 <uart_puts+0x32>
    8000005a:	034000ef          	jal	8000008e <uart_puts>
    8000005e:	60a2                	ld	ra,8(sp)
    80000060:	6402                	ld	s0,0(sp)
    80000062:	0141                	addi	sp,sp,16
    80000064:	8082                	ret

0000000080000066 <uart_putc>:

static inline volatile unsigned char *reg(unsigned long base, int offset) {
  return (volatile unsigned char *)(base + offset);
}

void uart_putc(char c) {
    80000066:	1141                	addi	sp,sp,-16
    80000068:	e406                	sd	ra,8(sp)
    8000006a:	e022                	sd	s0,0(sp)
    8000006c:	0800                	addi	s0,sp,16
  // 等待直到 UART 发送缓冲区空闲
  while ((*reg(UART0, LSR_OFFSET) & LSR_TX_IDLE) == 0)
    8000006e:	10000737          	lui	a4,0x10000
    80000072:	0715                	addi	a4,a4,5 # 10000005 <_entry-0x6ffffffb>
    80000074:	00074783          	lbu	a5,0(a4)
    80000078:	0207f793          	andi	a5,a5,32
    8000007c:	dfe5                	beqz	a5,80000074 <uart_putc+0xe>
    ;
  // 将字符写入 UART 发送缓冲区
  *reg(UART0, THR_OFFSET) = c;
    8000007e:	100007b7          	lui	a5,0x10000
    80000082:	00a78023          	sb	a0,0(a5) # 10000000 <_entry-0x70000000>
}
    80000086:	60a2                	ld	ra,8(sp)
    80000088:	6402                	ld	s0,0(sp)
    8000008a:	0141                	addi	sp,sp,16
    8000008c:	8082                	ret

000000008000008e <uart_puts>:

void uart_puts(const char *s) {
    8000008e:	1101                	addi	sp,sp,-32
    80000090:	ec06                	sd	ra,24(sp)
    80000092:	e822                	sd	s0,16(sp)
    80000094:	e426                	sd	s1,8(sp)
    80000096:	1000                	addi	s0,sp,32
    80000098:	84aa                	mv	s1,a0
  while (*s) {
    8000009a:	00054503          	lbu	a0,0(a0)
    8000009e:	c519                	beqz	a0,800000ac <uart_puts+0x1e>
    uart_putc(*s++);
    800000a0:	0485                	addi	s1,s1,1
    800000a2:	fc5ff0ef          	jal	80000066 <uart_putc>
  while (*s) {
    800000a6:	0004c503          	lbu	a0,0(s1)
    800000aa:	f97d                	bnez	a0,800000a0 <uart_puts+0x12>
  }
    800000ac:	60e2                	ld	ra,24(sp)
    800000ae:	6442                	ld	s0,16(sp)
    800000b0:	64a2                	ld	s1,8(sp)
    800000b2:	6105                	addi	sp,sp,32
    800000b4:	8082                	ret
