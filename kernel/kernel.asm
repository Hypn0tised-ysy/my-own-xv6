
kernel/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
.section .text 
.global _entry 
_entry:

# clear bss section
la t0, __bss_start     # t0 = start
    80000000:	00001297          	auipc	t0,0x1
    80000004:	ca028293          	addi	t0,t0,-864 # 80000ca0 <__bss_end>
la t1, __bss_end       # t1 = end
    80000008:	00001317          	auipc	t1,0x1
    8000000c:	c9830313          	addi	t1,t1,-872 # 80000ca0 <__bss_end>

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
    8000001c:	00001117          	auipc	sp,0x1
    80000020:	c8410113          	addi	sp,sp,-892 # 80000ca0 <__bss_end>
li a0,1024*4
    80000024:	6505                	lui	a0,0x1
add sp,sp,a0
    80000026:	912a                	add	sp,sp,a0

call kernel_main
    80000028:	212000ef          	jal	8000023a <kernel_main>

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
    8000003a:	00002117          	auipc	sp,0x2
    8000003e:	c6610113          	addi	sp,sp,-922 # 80001ca0 <stack_top>
li t1, 'P' # 栈设置完成标记
    80000042:	05000313          	li	t1,80
    80000046:	00628023          	sb	t1,0(t0)

000000008000004a <test_printf_basic>:
#include "def.h"

void test_printf_basic() {
    8000004a:	1141                	addi	sp,sp,-16
    8000004c:	e406                	sd	ra,8(sp)
    8000004e:	e022                	sd	s0,0(sp)
    80000050:	0800                	addi	s0,sp,16
  printf("Testing integer: %d\n", 42);
    80000052:	02a00593          	li	a1,42
    80000056:	00001517          	auipc	a0,0x1
    8000005a:	96a50513          	addi	a0,a0,-1686 # 800009c0 <uart_puts+0x34>
    8000005e:	5d0000ef          	jal	8000062e <printf>
  printf("Testing negative: %d\n", -123);
    80000062:	f8500593          	li	a1,-123
    80000066:	00001517          	auipc	a0,0x1
    8000006a:	97250513          	addi	a0,a0,-1678 # 800009d8 <uart_puts+0x4c>
    8000006e:	5c0000ef          	jal	8000062e <printf>
  printf("Testing zero: %d\n", 0);
    80000072:	4581                	li	a1,0
    80000074:	00001517          	auipc	a0,0x1
    80000078:	97c50513          	addi	a0,a0,-1668 # 800009f0 <uart_puts+0x64>
    8000007c:	5b2000ef          	jal	8000062e <printf>
  printf("Testing hex: 0x%x\n", 0xABC);
    80000080:	6585                	lui	a1,0x1
    80000082:	abc58593          	addi	a1,a1,-1348 # abc <_entry-0x7ffff544>
    80000086:	00001517          	auipc	a0,0x1
    8000008a:	98250513          	addi	a0,a0,-1662 # 80000a08 <uart_puts+0x7c>
    8000008e:	5a0000ef          	jal	8000062e <printf>
  printf("Testing string: %s\n", "Hello");
    80000092:	00001597          	auipc	a1,0x1
    80000096:	98e58593          	addi	a1,a1,-1650 # 80000a20 <uart_puts+0x94>
    8000009a:	00001517          	auipc	a0,0x1
    8000009e:	98e50513          	addi	a0,a0,-1650 # 80000a28 <uart_puts+0x9c>
    800000a2:	58c000ef          	jal	8000062e <printf>
  printf("Testing char: %c\n", 'X');
    800000a6:	05800593          	li	a1,88
    800000aa:	00001517          	auipc	a0,0x1
    800000ae:	99650513          	addi	a0,a0,-1642 # 80000a40 <uart_puts+0xb4>
    800000b2:	57c000ef          	jal	8000062e <printf>
  printf("Testing percent: %%\n");
    800000b6:	00001517          	auipc	a0,0x1
    800000ba:	9a250513          	addi	a0,a0,-1630 # 80000a58 <uart_puts+0xcc>
    800000be:	570000ef          	jal	8000062e <printf>
}
    800000c2:	60a2                	ld	ra,8(sp)
    800000c4:	6402                	ld	s0,0(sp)
    800000c6:	0141                	addi	sp,sp,16
    800000c8:	8082                	ret

00000000800000ca <test_printf_edge_cases>:
void test_printf_edge_cases() {
    800000ca:	1141                	addi	sp,sp,-16
    800000cc:	e406                	sd	ra,8(sp)
    800000ce:	e022                	sd	s0,0(sp)
    800000d0:	0800                	addi	s0,sp,16
  printf("INT_MAX: %d\n", 2147483647);
    800000d2:	800005b7          	lui	a1,0x80000
    800000d6:	fff5c593          	not	a1,a1
    800000da:	00001517          	auipc	a0,0x1
    800000de:	99650513          	addi	a0,a0,-1642 # 80000a70 <uart_puts+0xe4>
    800000e2:	54c000ef          	jal	8000062e <printf>
  printf("INT_MIN: %d\n", -2147483648);
    800000e6:	800005b7          	lui	a1,0x80000
    800000ea:	00001517          	auipc	a0,0x1
    800000ee:	99650513          	addi	a0,a0,-1642 # 80000a80 <uart_puts+0xf4>
    800000f2:	53c000ef          	jal	8000062e <printf>
  printf("NULL string: %s\n", (char *)0);
    800000f6:	4581                	li	a1,0
    800000f8:	00001517          	auipc	a0,0x1
    800000fc:	99850513          	addi	a0,a0,-1640 # 80000a90 <uart_puts+0x104>
    80000100:	52e000ef          	jal	8000062e <printf>
  printf("Empty string: %s\n", "");
    80000104:	00001597          	auipc	a1,0x1
    80000108:	b4458593          	addi	a1,a1,-1212 # 80000c48 <uart_puts+0x2bc>
    8000010c:	00001517          	auipc	a0,0x1
    80000110:	99c50513          	addi	a0,a0,-1636 # 80000aa8 <uart_puts+0x11c>
    80000114:	51a000ef          	jal	8000062e <printf>
}
    80000118:	60a2                	ld	ra,8(sp)
    8000011a:	6402                	ld	s0,0(sp)
    8000011c:	0141                	addi	sp,sp,16
    8000011e:	8082                	ret

0000000080000120 <test_clear_line>:
void test_clear_line() {
    80000120:	1141                	addi	sp,sp,-16
    80000122:	e406                	sd	ra,8(sp)
    80000124:	e022                	sd	s0,0(sp)
    80000126:	0800                	addi	s0,sp,16
  printf("CLEAR_LINE TESTS START:\n");
    80000128:	00001517          	auipc	a0,0x1
    8000012c:	99850513          	addi	a0,a0,-1640 # 80000ac0 <uart_puts+0x134>
    80000130:	4fe000ef          	jal	8000062e <printf>
  printf("This line will be cleared.");
    80000134:	00001517          	auipc	a0,0x1
    80000138:	9ac50513          	addi	a0,a0,-1620 # 80000ae0 <uart_puts+0x154>
    8000013c:	4f2000ef          	jal	8000062e <printf>
  clear_line();
    80000140:	1c0000ef          	jal	80000300 <clear_line>
  printf("Line cleared!\n");
    80000144:	00001517          	auipc	a0,0x1
    80000148:	9bc50513          	addi	a0,a0,-1604 # 80000b00 <uart_puts+0x174>
    8000014c:	4e2000ef          	jal	8000062e <printf>
  printf("CLEAR_LINE TESTS END:\n\n");
    80000150:	00001517          	auipc	a0,0x1
    80000154:	9c050513          	addi	a0,a0,-1600 # 80000b10 <uart_puts+0x184>
    80000158:	4d6000ef          	jal	8000062e <printf>
}
    8000015c:	60a2                	ld	ra,8(sp)
    8000015e:	6402                	ld	s0,0(sp)
    80000160:	0141                	addi	sp,sp,16
    80000162:	8082                	ret

0000000080000164 <test_printf_color>:
void test_printf_color() {
    80000164:	1141                	addi	sp,sp,-16
    80000166:	e406                	sd	ra,8(sp)
    80000168:	e022                	sd	s0,0(sp)
    8000016a:	0800                	addi	s0,sp,16
  printf("PRINTF_COLOR TESTS START:\n");
    8000016c:	00001517          	auipc	a0,0x1
    80000170:	9bc50513          	addi	a0,a0,-1604 # 80000b28 <uart_puts+0x19c>
    80000174:	4ba000ef          	jal	8000062e <printf>
  printf_color(RED, "This is red text.\n");
    80000178:	00001597          	auipc	a1,0x1
    8000017c:	9d058593          	addi	a1,a1,-1584 # 80000b48 <uart_puts+0x1bc>
    80000180:	457d                	li	a0,31
    80000182:	32a000ef          	jal	800004ac <printf_color>
  printf_color(GREEN, "This is green text.\n");
    80000186:	00001597          	auipc	a1,0x1
    8000018a:	9da58593          	addi	a1,a1,-1574 # 80000b60 <uart_puts+0x1d4>
    8000018e:	02000513          	li	a0,32
    80000192:	31a000ef          	jal	800004ac <printf_color>
  printf_color(BLUE, "This is blue text.\n");
    80000196:	00001597          	auipc	a1,0x1
    8000019a:	9e258593          	addi	a1,a1,-1566 # 80000b78 <uart_puts+0x1ec>
    8000019e:	02200513          	li	a0,34
    800001a2:	30a000ef          	jal	800004ac <printf_color>
  printf_color(CYAN, "This is cyan text.\n");
    800001a6:	00001597          	auipc	a1,0x1
    800001aa:	9ea58593          	addi	a1,a1,-1558 # 80000b90 <uart_puts+0x204>
    800001ae:	02400513          	li	a0,36
    800001b2:	2fa000ef          	jal	800004ac <printf_color>
  printf("PRINTF_COLOR TESTS END\n\n");
    800001b6:	00001517          	auipc	a0,0x1
    800001ba:	9f250513          	addi	a0,a0,-1550 # 80000ba8 <uart_puts+0x21c>
    800001be:	470000ef          	jal	8000062e <printf>
}
    800001c2:	60a2                	ld	ra,8(sp)
    800001c4:	6402                	ld	s0,0(sp)
    800001c6:	0141                	addi	sp,sp,16
    800001c8:	8082                	ret

00000000800001ca <test_clear_screen>:
void test_clear_screen() {
    800001ca:	1101                	addi	sp,sp,-32
    800001cc:	ec06                	sd	ra,24(sp)
    800001ce:	e822                	sd	s0,16(sp)
    800001d0:	1000                	addi	s0,sp,32
  printf("CLEAR_SCREEN TESTS START:\n");
    800001d2:	00001517          	auipc	a0,0x1
    800001d6:	9f650513          	addi	a0,a0,-1546 # 80000bc8 <uart_puts+0x23c>
    800001da:	454000ef          	jal	8000062e <printf>
  printf("This screen will be cleared in seconds...\n");
    800001de:	00001517          	auipc	a0,0x1
    800001e2:	a0a50513          	addi	a0,a0,-1526 # 80000be8 <uart_puts+0x25c>
    800001e6:	448000ef          	jal	8000062e <printf>
  // Simulate delay
  for (volatile int i = 0; i < 1000000000; i++)
    800001ea:	fe042623          	sw	zero,-20(s0)
    800001ee:	fec42703          	lw	a4,-20(s0)
    800001f2:	2701                	sext.w	a4,a4
    800001f4:	3b9ad7b7          	lui	a5,0x3b9ad
    800001f8:	9ff78793          	addi	a5,a5,-1537 # 3b9ac9ff <_entry-0x44653601>
    800001fc:	00e7cd63          	blt	a5,a4,80000216 <test_clear_screen+0x4c>
    80000200:	873e                	mv	a4,a5
    80000202:	fec42783          	lw	a5,-20(s0)
    80000206:	2785                	addiw	a5,a5,1
    80000208:	fef42623          	sw	a5,-20(s0)
    8000020c:	fec42783          	lw	a5,-20(s0)
    80000210:	2781                	sext.w	a5,a5
    80000212:	fef758e3          	bge	a4,a5,80000202 <test_clear_screen+0x38>
    ;
  clear_screen();
    80000216:	106000ef          	jal	8000031c <clear_screen>
  printf("Screen cleared!\n");
    8000021a:	00001517          	auipc	a0,0x1
    8000021e:	9fe50513          	addi	a0,a0,-1538 # 80000c18 <uart_puts+0x28c>
    80000222:	40c000ef          	jal	8000062e <printf>
  printf("CLEAR_SCREEN TESTS END\n\n");
    80000226:	00001517          	auipc	a0,0x1
    8000022a:	a0a50513          	addi	a0,a0,-1526 # 80000c30 <uart_puts+0x2a4>
    8000022e:	400000ef          	jal	8000062e <printf>
}
    80000232:	60e2                	ld	ra,24(sp)
    80000234:	6442                	ld	s0,16(sp)
    80000236:	6105                	addi	sp,sp,32
    80000238:	8082                	ret

000000008000023a <kernel_main>:
void kernel_main() {
    8000023a:	1141                	addi	sp,sp,-16
    8000023c:	e406                	sd	ra,8(sp)
    8000023e:	e022                	sd	s0,0(sp)
    80000240:	0800                	addi	s0,sp,16
  uart_puts("Hello OS from Hypnotised\n");
    80000242:	00001517          	auipc	a0,0x1
    80000246:	a0e50513          	addi	a0,a0,-1522 # 80000c50 <uart_puts+0x2c4>
    8000024a:	742000ef          	jal	8000098c <uart_puts>
  test_printf_basic();
    8000024e:	dfdff0ef          	jal	8000004a <test_printf_basic>
  test_printf_edge_cases();
    80000252:	e79ff0ef          	jal	800000ca <test_printf_edge_cases>
  test_clear_line();
    80000256:	ecbff0ef          	jal	80000120 <test_clear_line>
  test_printf_color();
    8000025a:	f0bff0ef          	jal	80000164 <test_printf_color>
  test_clear_screen();
    8000025e:	f6dff0ef          	jal	800001ca <test_clear_screen>
    80000262:	60a2                	ld	ra,8(sp)
    80000264:	6402                	ld	s0,0(sp)
    80000266:	0141                	addi	sp,sp,16
    80000268:	8082                	ret

000000008000026a <printint>:
  buf[3] = 'm';
  buf[4] = '\0';
  consputs(buf);
}

static void printint(long long xx, int base, int sign) {
    8000026a:	7139                	addi	sp,sp,-64
    8000026c:	fc06                	sd	ra,56(sp)
    8000026e:	f822                	sd	s0,48(sp)
    80000270:	f04a                	sd	s2,32(sp)
    80000272:	0080                	addi	s0,sp,64
  char buf[20];
  int i;
  unsigned long long x;

  if (sign && (sign = xx < 0))
    80000274:	c219                	beqz	a2,8000027a <printint+0x10>
    80000276:	08054163          	bltz	a0,800002f8 <printint+0x8e>
    x = -xx;
  else
    x = xx;
    8000027a:	4301                	li	t1,0

  i = 0;
    8000027c:	fc840913          	addi	s2,s0,-56
    x = xx;
    80000280:	86ca                	mv	a3,s2
  i = 0;
    80000282:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
    80000284:	00001817          	auipc	a6,0x1
    80000288:	a0480813          	addi	a6,a6,-1532 # 80000c88 <digits>
    8000028c:	88ba                	mv	a7,a4
    8000028e:	0017061b          	addiw	a2,a4,1
    80000292:	8732                	mv	a4,a2
    80000294:	02b577b3          	remu	a5,a0,a1
    80000298:	97c2                	add	a5,a5,a6
    8000029a:	0007c783          	lbu	a5,0(a5)
    8000029e:	00f68023          	sb	a5,0(a3)
  } while ((x /= base) != 0);
    800002a2:	87aa                	mv	a5,a0
    800002a4:	02b55533          	divu	a0,a0,a1
    800002a8:	0685                	addi	a3,a3,1
    800002aa:	feb7f1e3          	bgeu	a5,a1,8000028c <printint+0x22>

  if (sign)
    800002ae:	00030c63          	beqz	t1,800002c6 <printint+0x5c>
    buf[i++] = '-';
    800002b2:	fe060793          	addi	a5,a2,-32
    800002b6:	00878633          	add	a2,a5,s0
    800002ba:	02d00793          	li	a5,45
    800002be:	fef60423          	sb	a5,-24(a2)
    800002c2:	0028871b          	addiw	a4,a7,2

  while (--i >= 0)
    800002c6:	02e05463          	blez	a4,800002ee <printint+0x84>
    800002ca:	f426                	sd	s1,40(sp)
    800002cc:	377d                	addiw	a4,a4,-1
    800002ce:	00e904b3          	add	s1,s2,a4
    800002d2:	197d                	addi	s2,s2,-1
    800002d4:	993a                	add	s2,s2,a4
    800002d6:	1702                	slli	a4,a4,0x20
    800002d8:	9301                	srli	a4,a4,0x20
    800002da:	40e90933          	sub	s2,s2,a4
    consputc(buf[i]);
    800002de:	0004c503          	lbu	a0,0(s1)
    800002e2:	656000ef          	jal	80000938 <consputc>
  while (--i >= 0)
    800002e6:	14fd                	addi	s1,s1,-1
    800002e8:	ff249be3          	bne	s1,s2,800002de <printint+0x74>
    800002ec:	74a2                	ld	s1,40(sp)
}
    800002ee:	70e2                	ld	ra,56(sp)
    800002f0:	7442                	ld	s0,48(sp)
    800002f2:	7902                	ld	s2,32(sp)
    800002f4:	6121                	addi	sp,sp,64
    800002f6:	8082                	ret
    x = -xx;
    800002f8:	40a00533          	neg	a0,a0
  if (sign && (sign = xx < 0))
    800002fc:	4305                	li	t1,1
    x = -xx;
    800002fe:	bfbd                	j	8000027c <printint+0x12>

0000000080000300 <clear_line>:
void clear_line(void) { consputs("\033[K"); }
    80000300:	1141                	addi	sp,sp,-16
    80000302:	e406                	sd	ra,8(sp)
    80000304:	e022                	sd	s0,0(sp)
    80000306:	0800                	addi	s0,sp,16
    80000308:	00001517          	auipc	a0,0x1
    8000030c:	96850513          	addi	a0,a0,-1688 # 80000c70 <uart_puts+0x2e4>
    80000310:	640000ef          	jal	80000950 <consputs>
    80000314:	60a2                	ld	ra,8(sp)
    80000316:	6402                	ld	s0,0(sp)
    80000318:	0141                	addi	sp,sp,16
    8000031a:	8082                	ret

000000008000031c <clear_screen>:
void clear_screen(void) { consputs("\033[2J"); }
    8000031c:	1141                	addi	sp,sp,-16
    8000031e:	e406                	sd	ra,8(sp)
    80000320:	e022                	sd	s0,0(sp)
    80000322:	0800                	addi	s0,sp,16
    80000324:	00001517          	auipc	a0,0x1
    80000328:	95450513          	addi	a0,a0,-1708 # 80000c78 <uart_puts+0x2ec>
    8000032c:	624000ef          	jal	80000950 <consputs>
    80000330:	60a2                	ld	ra,8(sp)
    80000332:	6402                	ld	s0,0(sp)
    80000334:	0141                	addi	sp,sp,16
    80000336:	8082                	ret

0000000080000338 <cursor_goto_xy>:
void cursor_goto_xy(int x, int y) {
    80000338:	7179                	addi	sp,sp,-48
    8000033a:	f406                	sd	ra,40(sp)
    8000033c:	f022                	sd	s0,32(sp)
    8000033e:	1800                	addi	s0,sp,48
  buf[i++] = '\033';
    80000340:	47ed                	li	a5,27
    80000342:	fef40023          	sb	a5,-32(s0)
  buf[i++] = '[';
    80000346:	05b00793          	li	a5,91
    8000034a:	fef400a3          	sb	a5,-31(s0)
  if (y == 0) {
    8000034e:	cda5                	beqz	a1,800003c6 <cursor_goto_xy+0x8e>
    while (ty > 0) {
    80000350:	fd840693          	addi	a3,s0,-40
    80000354:	8836                	mv	a6,a3
    int j = 0;
    80000356:	4601                	li	a2,0
      tbuf[j++] = (ty % 10) + '0';
    80000358:	66666e37          	lui	t3,0x66666
    8000035c:	667e0e13          	addi	t3,t3,1639 # 66666667 <_entry-0x19999999>
    while (ty > 0) {
    80000360:	4ea5                	li	t4,9
  buf[i++] = '[';
    80000362:	4309                	li	t1,2
    while (ty > 0) {
    80000364:	06b05663          	blez	a1,800003d0 <cursor_goto_xy+0x98>
      tbuf[j++] = (ty % 10) + '0';
    80000368:	8332                	mv	t1,a2
    8000036a:	2605                	addiw	a2,a2,1
    8000036c:	03c58733          	mul	a4,a1,t3
    80000370:	9709                	srai	a4,a4,0x22
    80000372:	41f5d89b          	sraiw	a7,a1,0x1f
    80000376:	4117073b          	subw	a4,a4,a7
    8000037a:	0027179b          	slliw	a5,a4,0x2
    8000037e:	9fb9                	addw	a5,a5,a4
    80000380:	0017979b          	slliw	a5,a5,0x1
    80000384:	40f587bb          	subw	a5,a1,a5
    80000388:	0307879b          	addiw	a5,a5,48
    8000038c:	00f80023          	sb	a5,0(a6)
      ty /= 10;
    80000390:	88ae                	mv	a7,a1
    80000392:	85ba                	mv	a1,a4
    while (ty > 0) {
    80000394:	0805                	addi	a6,a6,1
    80000396:	fd1ec9e3          	blt	t4,a7,80000368 <cursor_goto_xy+0x30>
    while (--j >= 0) {
    8000039a:	0c034763          	bltz	t1,80000468 <cursor_goto_xy+0x130>
    8000039e:	00d30733          	add	a4,t1,a3
    800003a2:	fe040793          	addi	a5,s0,-32
    800003a6:	02031693          	slli	a3,t1,0x20
    800003aa:	9281                	srli	a3,a3,0x20
    800003ac:	fe140613          	addi	a2,s0,-31
    800003b0:	9636                	add	a2,a2,a3
      buf[i++] = tbuf[j];
    800003b2:	00074683          	lbu	a3,0(a4)
    800003b6:	00d78123          	sb	a3,2(a5)
    while (--j >= 0) {
    800003ba:	177d                	addi	a4,a4,-1
    800003bc:	0785                	addi	a5,a5,1
    800003be:	fec79ae3          	bne	a5,a2,800003b2 <cursor_goto_xy+0x7a>
    800003c2:	230d                	addiw	t1,t1,3
    800003c4:	a031                	j	800003d0 <cursor_goto_xy+0x98>
    buf[i++] = '1';
    800003c6:	03100793          	li	a5,49
    800003ca:	fef40123          	sb	a5,-30(s0)
    800003ce:	430d                	li	t1,3
  buf[i++] = ';';
    800003d0:	00130f1b          	addiw	t5,t1,1
    800003d4:	03b00713          	li	a4,59
    800003d8:	ff030793          	addi	a5,t1,-16
    800003dc:	97a2                	add	a5,a5,s0
    800003de:	fee78823          	sb	a4,-16(a5)
  if (x == 0) {
    800003e2:	c549                	beqz	a0,8000046c <cursor_goto_xy+0x134>
    while (tx > 0) {
    800003e4:	fd840693          	addi	a3,s0,-40
    800003e8:	85b6                	mv	a1,a3
    int j = 0;
    800003ea:	4601                	li	a2,0
      tbuf[j++] = (tx % 10) + '0';
    800003ec:	66666e37          	lui	t3,0x66666
    800003f0:	667e0e13          	addi	t3,t3,1639 # 66666667 <_entry-0x19999999>
    while (tx > 0) {
    800003f4:	4ea5                	li	t4,9
  buf[i++] = ';';
    800003f6:	87fa                	mv	a5,t5
    while (tx > 0) {
    800003f8:	08a05463          	blez	a0,80000480 <cursor_goto_xy+0x148>
      tbuf[j++] = (tx % 10) + '0';
    800003fc:	88b2                	mv	a7,a2
    800003fe:	2605                	addiw	a2,a2,1
    80000400:	03c50733          	mul	a4,a0,t3
    80000404:	9709                	srai	a4,a4,0x22
    80000406:	41f5581b          	sraiw	a6,a0,0x1f
    8000040a:	4107073b          	subw	a4,a4,a6
    8000040e:	0027179b          	slliw	a5,a4,0x2
    80000412:	9fb9                	addw	a5,a5,a4
    80000414:	0017979b          	slliw	a5,a5,0x1
    80000418:	40f507bb          	subw	a5,a0,a5
    8000041c:	0307879b          	addiw	a5,a5,48
    80000420:	00f58023          	sb	a5,0(a1)
      tx /= 10;
    80000424:	882a                	mv	a6,a0
    80000426:	853a                	mv	a0,a4
    while (tx > 0) {
    80000428:	0585                	addi	a1,a1,1
    8000042a:	fd0ec9e3          	blt	t4,a6,800003fc <cursor_goto_xy+0xc4>
    while (--j >= 0) {
    8000042e:	0608cd63          	bltz	a7,800004a8 <cursor_goto_xy+0x170>
    80000432:	00d88733          	add	a4,a7,a3
    80000436:	0013069b          	addiw	a3,t1,1
    8000043a:	fe040793          	addi	a5,s0,-32
    8000043e:	97b6                	add	a5,a5,a3
    80000440:	fe140613          	addi	a2,s0,-31
    80000444:	9636                	add	a2,a2,a3
    80000446:	02089693          	slli	a3,a7,0x20
    8000044a:	9281                	srli	a3,a3,0x20
    8000044c:	9636                	add	a2,a2,a3
      buf[i++] = tbuf[j];
    8000044e:	00074683          	lbu	a3,0(a4)
    80000452:	00d78023          	sb	a3,0(a5)
    while (--j >= 0) {
    80000456:	177d                	addi	a4,a4,-1
    80000458:	0785                	addi	a5,a5,1
    8000045a:	fec79ae3          	bne	a5,a2,8000044e <cursor_goto_xy+0x116>
    8000045e:	0023079b          	addiw	a5,t1,2
    80000462:	011787bb          	addw	a5,a5,a7
    80000466:	a829                	j	80000480 <cursor_goto_xy+0x148>
  buf[i++] = '[';
    80000468:	4309                	li	t1,2
    8000046a:	b79d                	j	800003d0 <cursor_goto_xy+0x98>
    buf[i++] = '1';
    8000046c:	0023079b          	addiw	a5,t1,2
    80000470:	ff0f0713          	addi	a4,t5,-16
    80000474:	00870f33          	add	t5,a4,s0
    80000478:	03100713          	li	a4,49
    8000047c:	feef0823          	sb	a4,-16(t5)
  buf[i++] = 'H';
    80000480:	ff078713          	addi	a4,a5,-16
    80000484:	9722                	add	a4,a4,s0
    80000486:	04800693          	li	a3,72
    8000048a:	fed70823          	sb	a3,-16(a4)
    8000048e:	2785                	addiw	a5,a5,1
  buf[i] = '\0';
    80000490:	17c1                	addi	a5,a5,-16
    80000492:	97a2                	add	a5,a5,s0
    80000494:	fe078823          	sb	zero,-16(a5)
  consputs(buf);
    80000498:	fe040513          	addi	a0,s0,-32
    8000049c:	4b4000ef          	jal	80000950 <consputs>
}
    800004a0:	70a2                	ld	ra,40(sp)
    800004a2:	7402                	ld	s0,32(sp)
    800004a4:	6145                	addi	sp,sp,48
    800004a6:	8082                	ret
  buf[i++] = ';';
    800004a8:	87fa                	mv	a5,t5
    800004aa:	bfd9                	j	80000480 <cursor_goto_xy+0x148>

00000000800004ac <printf_color>:
void printf_color(int color, char *fmt, ...) {
    800004ac:	7135                	addi	sp,sp,-160
    800004ae:	f486                	sd	ra,104(sp)
    800004b0:	f0a2                	sd	s0,96(sp)
    800004b2:	eca6                	sd	s1,88(sp)
    800004b4:	1880                	addi	s0,sp,112
    800004b6:	84ae                	mv	s1,a1
    800004b8:	e010                	sd	a2,0(s0)
    800004ba:	e414                	sd	a3,8(s0)
    800004bc:	e818                	sd	a4,16(s0)
    800004be:	ec1c                	sd	a5,24(s0)
    800004c0:	03043023          	sd	a6,32(s0)
    800004c4:	03143423          	sd	a7,40(s0)
  buf[i++] = '\033';
    800004c8:	47ed                	li	a5,27
    800004ca:	faf40023          	sb	a5,-96(s0)
  buf[i++] = '[';
    800004ce:	05b00793          	li	a5,91
    800004d2:	faf400a3          	sb	a5,-95(s0)
  while (tc > 0) {
    800004d6:	0aa05a63          	blez	a0,8000058a <printf_color+0xde>
    800004da:	f9840693          	addi	a3,s0,-104
    800004de:	85b6                	mv	a1,a3
  int j = 0;
    800004e0:	4601                	li	a2,0
    tbuf[j++] = (tc % 10) + '0';
    800004e2:	666668b7          	lui	a7,0x66666
    800004e6:	66788893          	addi	a7,a7,1639 # 66666667 <_entry-0x19999999>
  while (tc > 0) {
    800004ea:	4325                	li	t1,9
    tbuf[j++] = (tc % 10) + '0';
    800004ec:	8832                	mv	a6,a2
    800004ee:	2605                	addiw	a2,a2,1
    800004f0:	03150733          	mul	a4,a0,a7
    800004f4:	9709                	srai	a4,a4,0x22
    800004f6:	41f5579b          	sraiw	a5,a0,0x1f
    800004fa:	9f1d                	subw	a4,a4,a5
    800004fc:	0027179b          	slliw	a5,a4,0x2
    80000500:	9fb9                	addw	a5,a5,a4
    80000502:	0017979b          	slliw	a5,a5,0x1
    80000506:	40f507bb          	subw	a5,a0,a5
    8000050a:	0307879b          	addiw	a5,a5,48
    8000050e:	00f58023          	sb	a5,0(a1)
    tc /= 10;
    80000512:	87aa                	mv	a5,a0
    80000514:	853a                	mv	a0,a4
  while (tc > 0) {
    80000516:	0585                	addi	a1,a1,1
    80000518:	fcf34ae3          	blt	t1,a5,800004ec <printf_color+0x40>
  while (--j >= 0) {
    8000051c:	06084963          	bltz	a6,8000058e <printf_color+0xe2>
    80000520:	00d80733          	add	a4,a6,a3
    80000524:	fa040793          	addi	a5,s0,-96
    80000528:	02081693          	slli	a3,a6,0x20
    8000052c:	9281                	srli	a3,a3,0x20
    8000052e:	fa140613          	addi	a2,s0,-95
    80000532:	9636                	add	a2,a2,a3
    buf[i++] = tbuf[j];
    80000534:	00074683          	lbu	a3,0(a4)
    80000538:	00d78123          	sb	a3,2(a5)
  while (--j >= 0) {
    8000053c:	177d                	addi	a4,a4,-1
    8000053e:	0785                	addi	a5,a5,1
    80000540:	fec79ae3          	bne	a5,a2,80000534 <printf_color+0x88>
    80000544:	280d                	addiw	a6,a6,3
  buf[i++] = 'm';
    80000546:	fc080793          	addi	a5,a6,-64
    8000054a:	97a2                	add	a5,a5,s0
    8000054c:	06d00713          	li	a4,109
    80000550:	fee78023          	sb	a4,-32(a5)
    80000554:	2805                	addiw	a6,a6,1
  buf[i] = '\0';
    80000556:	fc080793          	addi	a5,a6,-64
    8000055a:	00878833          	add	a6,a5,s0
    8000055e:	fe080023          	sb	zero,-32(a6)
  consputs(buf);
    80000562:	fa040513          	addi	a0,s0,-96
    80000566:	3ea000ef          	jal	80000950 <consputs>
  va_start(ap, fmt);
    8000056a:	f8843823          	sd	s0,-112(s0)
  for (i = 0; (buf[i] = fmt[i] & 0xff) != 0; i++) {
    8000056e:	0004c503          	lbu	a0,0(s1)
    80000572:	faa40023          	sb	a0,-96(s0)
    80000576:	c151                	beqz	a0,800005fa <printf_color+0x14e>
    80000578:	e8ca                	sd	s2,80(sp)
    8000057a:	e0d2                	sd	s4,64(sp)
    8000057c:	fc56                	sd	s5,56(sp)
    8000057e:	4901                	li	s2,0
    if (buf[i] != '%') {
    80000580:	02500a13          	li	s4,37
    if (buf[i] == 's') {
    80000584:	07300a93          	li	s5,115
    80000588:	a025                	j	800005b0 <printf_color+0x104>
  buf[i++] = '[';
    8000058a:	4809                	li	a6,2
    8000058c:	bf6d                	j	80000546 <printf_color+0x9a>
    8000058e:	4809                	li	a6,2
    80000590:	bf5d                	j	80000546 <printf_color+0x9a>
      consputc(buf[i]);
    80000592:	3a6000ef          	jal	80000938 <consputc>
  for (i = 0; (buf[i] = fmt[i] & 0xff) != 0; i++) {
    80000596:	0019079b          	addiw	a5,s2,1
    8000059a:	893e                	mv	s2,a5
    8000059c:	00f48733          	add	a4,s1,a5
    800005a0:	00074503          	lbu	a0,0(a4)
    800005a4:	fc078793          	addi	a5,a5,-64
    800005a8:	97a2                	add	a5,a5,s0
    800005aa:	fea78023          	sb	a0,-32(a5)
    800005ae:	c139                	beqz	a0,800005f4 <printf_color+0x148>
    if (buf[i] != '%') {
    800005b0:	ff4511e3          	bne	a0,s4,80000592 <printf_color+0xe6>
    i++;
    800005b4:	0019079b          	addiw	a5,s2,1
    800005b8:	893e                	mv	s2,a5
    if (buf[i] == 's') {
    800005ba:	fc078793          	addi	a5,a5,-64
    800005be:	97a2                	add	a5,a5,s0
    800005c0:	fe07c783          	lbu	a5,-32(a5)
    800005c4:	fd5799e3          	bne	a5,s5,80000596 <printf_color+0xea>
    800005c8:	e4ce                	sd	s3,72(sp)
      char *s = va_arg(ap, char *);
    800005ca:	f9043783          	ld	a5,-112(s0)
    800005ce:	00878713          	addi	a4,a5,8
    800005d2:	f8e43823          	sd	a4,-112(s0)
    800005d6:	0007b983          	ld	s3,0(a5)
      for (; *s; s++)
    800005da:	0009c503          	lbu	a0,0(s3)
    800005de:	c909                	beqz	a0,800005f0 <printf_color+0x144>
        consputc(*s);
    800005e0:	358000ef          	jal	80000938 <consputc>
      for (; *s; s++)
    800005e4:	0985                	addi	s3,s3,1
    800005e6:	0009c503          	lbu	a0,0(s3)
    800005ea:	f97d                	bnez	a0,800005e0 <printf_color+0x134>
    800005ec:	69a6                	ld	s3,72(sp)
    800005ee:	b765                	j	80000596 <printf_color+0xea>
    800005f0:	69a6                	ld	s3,72(sp)
    800005f2:	b755                	j	80000596 <printf_color+0xea>
    800005f4:	6946                	ld	s2,80(sp)
    800005f6:	6a06                	ld	s4,64(sp)
    800005f8:	7ae2                	ld	s5,56(sp)
  buf[0] = '\033';
    800005fa:	47ed                	li	a5,27
    800005fc:	faf40023          	sb	a5,-96(s0)
  buf[1] = '[';
    80000600:	05b00793          	li	a5,91
    80000604:	faf400a3          	sb	a5,-95(s0)
  buf[2] = '0';
    80000608:	03000793          	li	a5,48
    8000060c:	faf40123          	sb	a5,-94(s0)
  buf[3] = 'm';
    80000610:	06d00793          	li	a5,109
    80000614:	faf401a3          	sb	a5,-93(s0)
  buf[4] = '\0';
    80000618:	fa040223          	sb	zero,-92(s0)
  consputs(buf);
    8000061c:	fa040513          	addi	a0,s0,-96
    80000620:	330000ef          	jal	80000950 <consputs>
}
    80000624:	70a6                	ld	ra,104(sp)
    80000626:	7406                	ld	s0,96(sp)
    80000628:	64e6                	ld	s1,88(sp)
    8000062a:	610d                	addi	sp,sp,160
    8000062c:	8082                	ret

000000008000062e <printf>:
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
}

// Print to the console.
int printf(char *fmt, ...) {
    8000062e:	7131                	addi	sp,sp,-192
    80000630:	fc86                	sd	ra,120(sp)
    80000632:	f8a2                	sd	s0,112(sp)
    80000634:	f0ca                	sd	s2,96(sp)
    80000636:	0100                	addi	s0,sp,128
    80000638:	892a                	mv	s2,a0
    8000063a:	e40c                	sd	a1,8(s0)
    8000063c:	e810                	sd	a2,16(s0)
    8000063e:	ec14                	sd	a3,24(s0)
    80000640:	f018                	sd	a4,32(s0)
    80000642:	f41c                	sd	a5,40(s0)
    80000644:	03043823          	sd	a6,48(s0)
    80000648:	03143c23          	sd	a7,56(s0)
  va_list ap;
  int i, cx, c0, c1, c2;
  char *s;

  va_start(ap, fmt);
    8000064c:	00840793          	addi	a5,s0,8
    80000650:	f8f43423          	sd	a5,-120(s0)
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    80000654:	00054503          	lbu	a0,0(a0)
    80000658:	20050f63          	beqz	a0,80000876 <printf+0x248>
    8000065c:	f4a6                	sd	s1,104(sp)
    8000065e:	ecce                	sd	s3,88(sp)
    80000660:	e8d2                	sd	s4,80(sp)
    80000662:	e4d6                	sd	s5,72(sp)
    80000664:	e0da                	sd	s6,64(sp)
    80000666:	fc5e                	sd	s7,56(sp)
    80000668:	f862                	sd	s8,48(sp)
    8000066a:	f06a                	sd	s10,32(sp)
    8000066c:	ec6e                	sd	s11,24(sp)
    8000066e:	4a01                	li	s4,0
    if (cx != '%') {
    80000670:	02500993          	li	s3,37
      printint(va_arg(ap, uint64), 10, 1);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
      printint(va_arg(ap, uint64), 10, 1);
      i += 2;
    } else if (c0 == 'u') {
    80000674:	07500c13          	li	s8,117
      printint(va_arg(ap, uint64), 10, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
      printint(va_arg(ap, uint64), 10, 0);
      i += 2;
    } else if (c0 == 'x') {
    80000678:	07800d13          	li	s10,120
      printint(va_arg(ap, uint64), 16, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
      printint(va_arg(ap, uint64), 16, 0);
      i += 2;
    } else if (c0 == 'p') {
    8000067c:	07000d93          	li	s11,112
      printint(va_arg(ap, uint64), 10, 0);
    80000680:	4b29                	li	s6,10
    if (c0 == 'd') {
    80000682:	06400b93          	li	s7,100
    80000686:	a819                	j	8000069c <printf+0x6e>
      consputc(cx);
    80000688:	2b0000ef          	jal	80000938 <consputc>
      continue;
    8000068c:	84d2                	mv	s1,s4
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    8000068e:	2485                	addiw	s1,s1,1
    80000690:	8a26                	mv	s4,s1
    80000692:	94ca                	add	s1,s1,s2
    80000694:	0004c503          	lbu	a0,0(s1)
    80000698:	1c050663          	beqz	a0,80000864 <printf+0x236>
    if (cx != '%') {
    8000069c:	ff3516e3          	bne	a0,s3,80000688 <printf+0x5a>
    i++;
    800006a0:	001a079b          	addiw	a5,s4,1
    800006a4:	84be                	mv	s1,a5
    c0 = fmt[i + 0] & 0xff;
    800006a6:	00f90733          	add	a4,s2,a5
    800006aa:	00074a83          	lbu	s5,0(a4)
    if (c0)
    800006ae:	1e0a8363          	beqz	s5,80000894 <printf+0x266>
      c1 = fmt[i + 1] & 0xff;
    800006b2:	00174683          	lbu	a3,1(a4)
    if (c1)
    800006b6:	1c068663          	beqz	a3,80000882 <printf+0x254>
    if (c0 == 'd') {
    800006ba:	037a8863          	beq	s5,s7,800006ea <printf+0xbc>
    } else if (c0 == 'l' && c1 == 'd') {
    800006be:	f94a8713          	addi	a4,s5,-108
    800006c2:	00173713          	seqz	a4,a4
    800006c6:	f9c68613          	addi	a2,a3,-100
    800006ca:	ee05                	bnez	a2,80000702 <printf+0xd4>
    800006cc:	cb1d                	beqz	a4,80000702 <printf+0xd4>
      printint(va_arg(ap, uint64), 10, 1);
    800006ce:	f8843783          	ld	a5,-120(s0)
    800006d2:	00878713          	addi	a4,a5,8
    800006d6:	f8e43423          	sd	a4,-120(s0)
    800006da:	4605                	li	a2,1
    800006dc:	85da                	mv	a1,s6
    800006de:	6388                	ld	a0,0(a5)
    800006e0:	b8bff0ef          	jal	8000026a <printint>
      i += 1;
    800006e4:	002a049b          	addiw	s1,s4,2
    800006e8:	b75d                	j	8000068e <printf+0x60>
      printint(va_arg(ap, int), 10, 1);
    800006ea:	f8843783          	ld	a5,-120(s0)
    800006ee:	00878713          	addi	a4,a5,8
    800006f2:	f8e43423          	sd	a4,-120(s0)
    800006f6:	4605                	li	a2,1
    800006f8:	85da                	mv	a1,s6
    800006fa:	4388                	lw	a0,0(a5)
    800006fc:	b6fff0ef          	jal	8000026a <printint>
    80000700:	b779                	j	8000068e <printf+0x60>
      c2 = fmt[i + 2] & 0xff;
    80000702:	97ca                	add	a5,a5,s2
    80000704:	8636                	mv	a2,a3
    80000706:	0027c683          	lbu	a3,2(a5)
    8000070a:	aa59                	j	800008a0 <printf+0x272>
      printint(va_arg(ap, uint64), 10, 1);
    8000070c:	f8843783          	ld	a5,-120(s0)
    80000710:	00878713          	addi	a4,a5,8
    80000714:	f8e43423          	sd	a4,-120(s0)
    80000718:	4605                	li	a2,1
    8000071a:	45a9                	li	a1,10
    8000071c:	6388                	ld	a0,0(a5)
    8000071e:	b4dff0ef          	jal	8000026a <printint>
      i += 2;
    80000722:	003a049b          	addiw	s1,s4,3
    80000726:	b7a5                	j	8000068e <printf+0x60>
      printint(va_arg(ap, uint32), 10, 0);
    80000728:	f8843783          	ld	a5,-120(s0)
    8000072c:	00878713          	addi	a4,a5,8
    80000730:	f8e43423          	sd	a4,-120(s0)
    80000734:	4601                	li	a2,0
    80000736:	85da                	mv	a1,s6
    80000738:	0007e503          	lwu	a0,0(a5)
    8000073c:	b2fff0ef          	jal	8000026a <printint>
    80000740:	b7b9                	j	8000068e <printf+0x60>
      printint(va_arg(ap, uint64), 10, 0);
    80000742:	f8843783          	ld	a5,-120(s0)
    80000746:	00878713          	addi	a4,a5,8
    8000074a:	f8e43423          	sd	a4,-120(s0)
    8000074e:	4601                	li	a2,0
    80000750:	85da                	mv	a1,s6
    80000752:	6388                	ld	a0,0(a5)
    80000754:	b17ff0ef          	jal	8000026a <printint>
      i += 1;
    80000758:	002a049b          	addiw	s1,s4,2
    8000075c:	bf0d                	j	8000068e <printf+0x60>
      printint(va_arg(ap, uint64), 10, 0);
    8000075e:	f8843783          	ld	a5,-120(s0)
    80000762:	00878713          	addi	a4,a5,8
    80000766:	f8e43423          	sd	a4,-120(s0)
    8000076a:	4601                	li	a2,0
    8000076c:	45a9                	li	a1,10
    8000076e:	6388                	ld	a0,0(a5)
    80000770:	afbff0ef          	jal	8000026a <printint>
      i += 2;
    80000774:	003a049b          	addiw	s1,s4,3
    80000778:	bf19                	j	8000068e <printf+0x60>
      printint(va_arg(ap, uint32), 16, 0);
    8000077a:	f8843783          	ld	a5,-120(s0)
    8000077e:	00878713          	addi	a4,a5,8
    80000782:	f8e43423          	sd	a4,-120(s0)
    80000786:	4601                	li	a2,0
    80000788:	45c1                	li	a1,16
    8000078a:	0007e503          	lwu	a0,0(a5)
    8000078e:	addff0ef          	jal	8000026a <printint>
    80000792:	bdf5                	j	8000068e <printf+0x60>
      printint(va_arg(ap, uint64), 16, 0);
    80000794:	f8843783          	ld	a5,-120(s0)
    80000798:	00878713          	addi	a4,a5,8
    8000079c:	f8e43423          	sd	a4,-120(s0)
    800007a0:	45c1                	li	a1,16
    800007a2:	6388                	ld	a0,0(a5)
    800007a4:	ac7ff0ef          	jal	8000026a <printint>
      i += 1;
    800007a8:	002a049b          	addiw	s1,s4,2
    800007ac:	b5cd                	j	8000068e <printf+0x60>
      printint(va_arg(ap, uint64), 16, 0);
    800007ae:	f8843783          	ld	a5,-120(s0)
    800007b2:	00878713          	addi	a4,a5,8
    800007b6:	f8e43423          	sd	a4,-120(s0)
    800007ba:	4601                	li	a2,0
    800007bc:	45c1                	li	a1,16
    800007be:	6388                	ld	a0,0(a5)
    800007c0:	aabff0ef          	jal	8000026a <printint>
      i += 2;
    800007c4:	003a049b          	addiw	s1,s4,3
    800007c8:	b5d9                	j	8000068e <printf+0x60>
    800007ca:	f466                	sd	s9,40(sp)
      printptr(va_arg(ap, uint64));
    800007cc:	f8843783          	ld	a5,-120(s0)
    800007d0:	00878713          	addi	a4,a5,8
    800007d4:	f8e43423          	sd	a4,-120(s0)
    800007d8:	0007ba83          	ld	s5,0(a5)
  consputc('0');
    800007dc:	03000513          	li	a0,48
    800007e0:	158000ef          	jal	80000938 <consputc>
  consputc('x');
    800007e4:	07800513          	li	a0,120
    800007e8:	150000ef          	jal	80000938 <consputc>
    800007ec:	4a41                	li	s4,16
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    800007ee:	00000c97          	auipc	s9,0x0
    800007f2:	49ac8c93          	addi	s9,s9,1178 # 80000c88 <digits>
    800007f6:	03cad793          	srli	a5,s5,0x3c
    800007fa:	97e6                	add	a5,a5,s9
    800007fc:	0007c503          	lbu	a0,0(a5)
    80000800:	138000ef          	jal	80000938 <consputc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    80000804:	0a92                	slli	s5,s5,0x4
    80000806:	3a7d                	addiw	s4,s4,-1
    80000808:	fe0a17e3          	bnez	s4,800007f6 <printf+0x1c8>
    8000080c:	7ca2                	ld	s9,40(sp)
    8000080e:	b541                	j	8000068e <printf+0x60>
    } else if (c0 == 'c') {
      consputc(va_arg(ap, uint));
    80000810:	f8843783          	ld	a5,-120(s0)
    80000814:	00878713          	addi	a4,a5,8
    80000818:	f8e43423          	sd	a4,-120(s0)
    8000081c:	4388                	lw	a0,0(a5)
    8000081e:	11a000ef          	jal	80000938 <consputc>
    80000822:	b5b5                	j	8000068e <printf+0x60>
    } else if (c0 == 's') {
      if ((s = va_arg(ap, char *)) == 0)
    80000824:	f8843783          	ld	a5,-120(s0)
    80000828:	00878713          	addi	a4,a5,8
    8000082c:	f8e43423          	sd	a4,-120(s0)
    80000830:	0007ba03          	ld	s4,0(a5)
    80000834:	000a0d63          	beqz	s4,8000084e <printf+0x220>
        s = "(null)";
      for (; *s; s++)
    80000838:	000a4503          	lbu	a0,0(s4)
    8000083c:	e40509e3          	beqz	a0,8000068e <printf+0x60>
        consputc(*s);
    80000840:	0f8000ef          	jal	80000938 <consputc>
      for (; *s; s++)
    80000844:	0a05                	addi	s4,s4,1
    80000846:	000a4503          	lbu	a0,0(s4)
    8000084a:	f97d                	bnez	a0,80000840 <printf+0x212>
    8000084c:	b589                	j	8000068e <printf+0x60>
        s = "(null)";
    8000084e:	00000a17          	auipc	s4,0x0
    80000852:	432a0a13          	addi	s4,s4,1074 # 80000c80 <uart_puts+0x2f4>
      for (; *s; s++)
    80000856:	02800513          	li	a0,40
    8000085a:	b7dd                	j	80000840 <printf+0x212>
    } else if (c0 == '%') {
      consputc('%');
    8000085c:	8556                	mv	a0,s5
    8000085e:	0da000ef          	jal	80000938 <consputc>
    80000862:	b535                	j	8000068e <printf+0x60>
    80000864:	74a6                	ld	s1,104(sp)
    80000866:	69e6                	ld	s3,88(sp)
    80000868:	6a46                	ld	s4,80(sp)
    8000086a:	6aa6                	ld	s5,72(sp)
    8000086c:	6b06                	ld	s6,64(sp)
    8000086e:	7be2                	ld	s7,56(sp)
    80000870:	7c42                	ld	s8,48(sp)
    80000872:	7d02                	ld	s10,32(sp)
    80000874:	6de2                	ld	s11,24(sp)
    }
  }
  va_end(ap);

  return 0;
}
    80000876:	4501                	li	a0,0
    80000878:	70e6                	ld	ra,120(sp)
    8000087a:	7446                	ld	s0,112(sp)
    8000087c:	7906                	ld	s2,96(sp)
    8000087e:	6129                	addi	sp,sp,192
    80000880:	8082                	ret
    if (c0 == 'd') {
    80000882:	e77a84e3          	beq	s5,s7,800006ea <printf+0xbc>
    } else if (c0 == 'l' && c1 == 'd') {
    80000886:	f94a8713          	addi	a4,s5,-108
    8000088a:	00173713          	seqz	a4,a4
    8000088e:	8636                	mv	a2,a3
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    80000890:	4781                	li	a5,0
    80000892:	a00d                	j	800008b4 <printf+0x286>
    } else if (c0 == 'l' && c1 == 'd') {
    80000894:	f94a8713          	addi	a4,s5,-108
    80000898:	00173713          	seqz	a4,a4
    c1 = c2 = 0;
    8000089c:	8656                	mv	a2,s5
    8000089e:	86d6                	mv	a3,s5
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    800008a0:	f9460793          	addi	a5,a2,-108
    800008a4:	0017b793          	seqz	a5,a5
    800008a8:	8ff9                	and	a5,a5,a4
    800008aa:	f9c68593          	addi	a1,a3,-100
    800008ae:	e199                	bnez	a1,800008b4 <printf+0x286>
    800008b0:	e4079ee3          	bnez	a5,8000070c <printf+0xde>
    } else if (c0 == 'u') {
    800008b4:	e78a8ae3          	beq	s5,s8,80000728 <printf+0xfa>
    } else if (c0 == 'l' && c1 == 'u') {
    800008b8:	f8b60593          	addi	a1,a2,-117
    800008bc:	e199                	bnez	a1,800008c2 <printf+0x294>
    800008be:	e80712e3          	bnez	a4,80000742 <printf+0x114>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
    800008c2:	f8b68593          	addi	a1,a3,-117
    800008c6:	e199                	bnez	a1,800008cc <printf+0x29e>
    800008c8:	e8079be3          	bnez	a5,8000075e <printf+0x130>
    } else if (c0 == 'x') {
    800008cc:	ebaa87e3          	beq	s5,s10,8000077a <printf+0x14c>
    } else if (c0 == 'l' && c1 == 'x') {
    800008d0:	f8860613          	addi	a2,a2,-120
    800008d4:	e219                	bnez	a2,800008da <printf+0x2ac>
    800008d6:	ea071fe3          	bnez	a4,80000794 <printf+0x166>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
    800008da:	f8868693          	addi	a3,a3,-120
    800008de:	e299                	bnez	a3,800008e4 <printf+0x2b6>
    800008e0:	ec0797e3          	bnez	a5,800007ae <printf+0x180>
    } else if (c0 == 'p') {
    800008e4:	efba83e3          	beq	s5,s11,800007ca <printf+0x19c>
    } else if (c0 == 'c') {
    800008e8:	06300793          	li	a5,99
    800008ec:	f2fa82e3          	beq	s5,a5,80000810 <printf+0x1e2>
    } else if (c0 == 's') {
    800008f0:	07300793          	li	a5,115
    800008f4:	f2fa88e3          	beq	s5,a5,80000824 <printf+0x1f6>
    } else if (c0 == '%') {
    800008f8:	02500793          	li	a5,37
    800008fc:	f6fa80e3          	beq	s5,a5,8000085c <printf+0x22e>
    } else if (c0 == 0) {
    80000900:	000a8a63          	beqz	s5,80000914 <printf+0x2e6>
      consputc('%');
    80000904:	02500513          	li	a0,37
    80000908:	030000ef          	jal	80000938 <consputc>
      consputc(c0);
    8000090c:	8556                	mv	a0,s5
    8000090e:	02a000ef          	jal	80000938 <consputc>
    80000912:	bbb5                	j	8000068e <printf+0x60>
    80000914:	74a6                	ld	s1,104(sp)
    80000916:	69e6                	ld	s3,88(sp)
    80000918:	6a46                	ld	s4,80(sp)
    8000091a:	6aa6                	ld	s5,72(sp)
    8000091c:	6b06                	ld	s6,64(sp)
    8000091e:	7be2                	ld	s7,56(sp)
    80000920:	7c42                	ld	s8,48(sp)
    80000922:	7d02                	ld	s10,32(sp)
    80000924:	6de2                	ld	s11,24(sp)
    80000926:	bf81                	j	80000876 <printf+0x248>

0000000080000928 <consoleputc>:
#include "def.h"
void consoleputc(int) {}
    80000928:	1141                	addi	sp,sp,-16
    8000092a:	e406                	sd	ra,8(sp)
    8000092c:	e022                	sd	s0,0(sp)
    8000092e:	0800                	addi	s0,sp,16
    80000930:	60a2                	ld	ra,8(sp)
    80000932:	6402                	ld	s0,0(sp)
    80000934:	0141                	addi	sp,sp,16
    80000936:	8082                	ret

0000000080000938 <consputc>:

void consputc(int c) { uart_putc(c); }
    80000938:	1141                	addi	sp,sp,-16
    8000093a:	e406                	sd	ra,8(sp)
    8000093c:	e022                	sd	s0,0(sp)
    8000093e:	0800                	addi	s0,sp,16
    80000940:	0ff57513          	zext.b	a0,a0
    80000944:	020000ef          	jal	80000964 <uart_putc>
    80000948:	60a2                	ld	ra,8(sp)
    8000094a:	6402                	ld	s0,0(sp)
    8000094c:	0141                	addi	sp,sp,16
    8000094e:	8082                	ret

0000000080000950 <consputs>:
    80000950:	1141                	addi	sp,sp,-16
    80000952:	e406                	sd	ra,8(sp)
    80000954:	e022                	sd	s0,0(sp)
    80000956:	0800                	addi	s0,sp,16
    80000958:	034000ef          	jal	8000098c <uart_puts>
    8000095c:	60a2                	ld	ra,8(sp)
    8000095e:	6402                	ld	s0,0(sp)
    80000960:	0141                	addi	sp,sp,16
    80000962:	8082                	ret

0000000080000964 <uart_putc>:

static inline volatile unsigned char *reg(unsigned long base, int offset) {
  return (volatile unsigned char *)(base + offset);
}

void uart_putc(char c) {
    80000964:	1141                	addi	sp,sp,-16
    80000966:	e406                	sd	ra,8(sp)
    80000968:	e022                	sd	s0,0(sp)
    8000096a:	0800                	addi	s0,sp,16
  // 等待直到 UART 发送缓冲区空闲
  while ((*reg(UART0, LSR_OFFSET) & LSR_TX_IDLE) == 0)
    8000096c:	10000737          	lui	a4,0x10000
    80000970:	0715                	addi	a4,a4,5 # 10000005 <_entry-0x6ffffffb>
    80000972:	00074783          	lbu	a5,0(a4)
    80000976:	0207f793          	andi	a5,a5,32
    8000097a:	dfe5                	beqz	a5,80000972 <uart_putc+0xe>
    ;
  // 将字符写入 UART 发送缓冲区
  *reg(UART0, THR_OFFSET) = c;
    8000097c:	100007b7          	lui	a5,0x10000
    80000980:	00a78023          	sb	a0,0(a5) # 10000000 <_entry-0x70000000>
}
    80000984:	60a2                	ld	ra,8(sp)
    80000986:	6402                	ld	s0,0(sp)
    80000988:	0141                	addi	sp,sp,16
    8000098a:	8082                	ret

000000008000098c <uart_puts>:

void uart_puts(const char *s) {
    8000098c:	1101                	addi	sp,sp,-32
    8000098e:	ec06                	sd	ra,24(sp)
    80000990:	e822                	sd	s0,16(sp)
    80000992:	e426                	sd	s1,8(sp)
    80000994:	1000                	addi	s0,sp,32
    80000996:	84aa                	mv	s1,a0
  while (*s) {
    80000998:	00054503          	lbu	a0,0(a0)
    8000099c:	c519                	beqz	a0,800009aa <uart_puts+0x1e>
    uart_putc(*s++);
    8000099e:	0485                	addi	s1,s1,1
    800009a0:	fc5ff0ef          	jal	80000964 <uart_putc>
  while (*s) {
    800009a4:	0004c503          	lbu	a0,0(s1)
    800009a8:	f97d                	bnez	a0,8000099e <uart_puts+0x12>
  }
    800009aa:	60e2                	ld	ra,24(sp)
    800009ac:	6442                	ld	s0,16(sp)
    800009ae:	64a2                	ld	s1,8(sp)
    800009b0:	6105                	addi	sp,sp,32
    800009b2:	8082                	ret
