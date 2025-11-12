
kernel/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
.section .text 
.global _entry 
_entry:

# clear bss section
la t0, __bss_start     # t0 = start
    80000000:	00002297          	auipc	t0,0x2
    80000004:	7b028293          	addi	t0,t0,1968 # 800027b0 <panicked>
la t1, __bss_end       # t1 = end
    80000008:	00003317          	auipc	t1,0x3
    8000000c:	7c830313          	addi	t1,t1,1992 # 800037d0 <__bss_end>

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
la sp, stack0 
    8000001c:	00002117          	auipc	sp,0x2
    80000020:	7b410113          	addi	sp,sp,1972 # 800027d0 <stack0>
li a0,1024*4
    80000024:	6505                	lui	a0,0x1
add sp,sp,a0
    80000026:	912a                	add	sp,sp,a0

call start
    80000028:	4f2000ef          	jal	8000051a <start>

000000008000002c <spin>:
spin:
j spin
    8000002c:	a001                	j	8000002c <spin>

000000008000002e <test_printf_basic>:

__attribute__((aligned(16))) char stack0[4096];

void kernel_main();

void test_printf_basic() {
    8000002e:	1141                	addi	sp,sp,-16
    80000030:	e406                	sd	ra,8(sp)
    80000032:	e022                	sd	s0,0(sp)
    80000034:	0800                	addi	s0,sp,16
  printf("Testing integer: %d\n", 42);
    80000036:	02a00593          	li	a1,42
    8000003a:	00002517          	auipc	a0,0x2
    8000003e:	fc650513          	addi	a0,a0,-58 # 80002000 <etext>
    80000042:	0e9000ef          	jal	8000092a <printf>
  printf("Testing negative: %d\n", -123);
    80000046:	f8500593          	li	a1,-123
    8000004a:	00002517          	auipc	a0,0x2
    8000004e:	fce50513          	addi	a0,a0,-50 # 80002018 <etext+0x18>
    80000052:	0d9000ef          	jal	8000092a <printf>
  printf("Testing zero: %d\n", 0);
    80000056:	4581                	li	a1,0
    80000058:	00002517          	auipc	a0,0x2
    8000005c:	fd850513          	addi	a0,a0,-40 # 80002030 <etext+0x30>
    80000060:	0cb000ef          	jal	8000092a <printf>
  printf("Testing hex: 0x%x\n", 0xABC);
    80000064:	6585                	lui	a1,0x1
    80000066:	abc58593          	addi	a1,a1,-1348 # abc <_entry-0x7ffff544>
    8000006a:	00002517          	auipc	a0,0x2
    8000006e:	fde50513          	addi	a0,a0,-34 # 80002048 <etext+0x48>
    80000072:	0b9000ef          	jal	8000092a <printf>
  printf("Testing string: %s\n", "Hello");
    80000076:	00002597          	auipc	a1,0x2
    8000007a:	fea58593          	addi	a1,a1,-22 # 80002060 <etext+0x60>
    8000007e:	00002517          	auipc	a0,0x2
    80000082:	fea50513          	addi	a0,a0,-22 # 80002068 <etext+0x68>
    80000086:	0a5000ef          	jal	8000092a <printf>
  printf("Testing char: %c\n", 'X');
    8000008a:	05800593          	li	a1,88
    8000008e:	00002517          	auipc	a0,0x2
    80000092:	ff250513          	addi	a0,a0,-14 # 80002080 <etext+0x80>
    80000096:	095000ef          	jal	8000092a <printf>
  printf("Testing percent: %%\n");
    8000009a:	00002517          	auipc	a0,0x2
    8000009e:	ffe50513          	addi	a0,a0,-2 # 80002098 <etext+0x98>
    800000a2:	089000ef          	jal	8000092a <printf>
}
    800000a6:	60a2                	ld	ra,8(sp)
    800000a8:	6402                	ld	s0,0(sp)
    800000aa:	0141                	addi	sp,sp,16
    800000ac:	8082                	ret

00000000800000ae <test_printf_edge_cases>:
void test_printf_edge_cases() {
    800000ae:	1141                	addi	sp,sp,-16
    800000b0:	e406                	sd	ra,8(sp)
    800000b2:	e022                	sd	s0,0(sp)
    800000b4:	0800                	addi	s0,sp,16
  printf("INT_MAX: %d\n", 2147483647);
    800000b6:	800005b7          	lui	a1,0x80000
    800000ba:	fff5c593          	not	a1,a1
    800000be:	00002517          	auipc	a0,0x2
    800000c2:	ff250513          	addi	a0,a0,-14 # 800020b0 <etext+0xb0>
    800000c6:	065000ef          	jal	8000092a <printf>
  printf("INT_MIN: %d\n", -2147483648);
    800000ca:	800005b7          	lui	a1,0x80000
    800000ce:	00002517          	auipc	a0,0x2
    800000d2:	ff250513          	addi	a0,a0,-14 # 800020c0 <etext+0xc0>
    800000d6:	055000ef          	jal	8000092a <printf>
  printf("NULL string: %s\n", (char *)0);
    800000da:	4581                	li	a1,0
    800000dc:	00002517          	auipc	a0,0x2
    800000e0:	ff450513          	addi	a0,a0,-12 # 800020d0 <etext+0xd0>
    800000e4:	047000ef          	jal	8000092a <printf>
  printf("Empty string: %s\n", "");
    800000e8:	00002597          	auipc	a1,0x2
    800000ec:	1a058593          	addi	a1,a1,416 # 80002288 <etext+0x288>
    800000f0:	00002517          	auipc	a0,0x2
    800000f4:	ff850513          	addi	a0,a0,-8 # 800020e8 <etext+0xe8>
    800000f8:	033000ef          	jal	8000092a <printf>
}
    800000fc:	60a2                	ld	ra,8(sp)
    800000fe:	6402                	ld	s0,0(sp)
    80000100:	0141                	addi	sp,sp,16
    80000102:	8082                	ret

0000000080000104 <test_clear_line>:
void test_clear_line() {
    80000104:	1141                	addi	sp,sp,-16
    80000106:	e406                	sd	ra,8(sp)
    80000108:	e022                	sd	s0,0(sp)
    8000010a:	0800                	addi	s0,sp,16
  printf("CLEAR_LINE TESTS START:\n");
    8000010c:	00002517          	auipc	a0,0x2
    80000110:	ff450513          	addi	a0,a0,-12 # 80002100 <etext+0x100>
    80000114:	017000ef          	jal	8000092a <printf>
  printf("This line will be cleared.");
    80000118:	00002517          	auipc	a0,0x2
    8000011c:	00850513          	addi	a0,a0,8 # 80002120 <etext+0x120>
    80000120:	00b000ef          	jal	8000092a <printf>
  clear_line();
    80000124:	4d8000ef          	jal	800005fc <clear_line>
  printf("Line cleared!\n");
    80000128:	00002517          	auipc	a0,0x2
    8000012c:	01850513          	addi	a0,a0,24 # 80002140 <etext+0x140>
    80000130:	7fa000ef          	jal	8000092a <printf>
  printf("CLEAR_LINE TESTS END:\n\n");
    80000134:	00002517          	auipc	a0,0x2
    80000138:	01c50513          	addi	a0,a0,28 # 80002150 <etext+0x150>
    8000013c:	7ee000ef          	jal	8000092a <printf>
}
    80000140:	60a2                	ld	ra,8(sp)
    80000142:	6402                	ld	s0,0(sp)
    80000144:	0141                	addi	sp,sp,16
    80000146:	8082                	ret

0000000080000148 <test_printf_color>:
void test_printf_color() {
    80000148:	1141                	addi	sp,sp,-16
    8000014a:	e406                	sd	ra,8(sp)
    8000014c:	e022                	sd	s0,0(sp)
    8000014e:	0800                	addi	s0,sp,16
  printf("PRINTF_COLOR TESTS START:\n");
    80000150:	00002517          	auipc	a0,0x2
    80000154:	01850513          	addi	a0,a0,24 # 80002168 <etext+0x168>
    80000158:	7d2000ef          	jal	8000092a <printf>
  printf_color(RED, "This is red text.\n");
    8000015c:	00002597          	auipc	a1,0x2
    80000160:	02c58593          	addi	a1,a1,44 # 80002188 <etext+0x188>
    80000164:	457d                	li	a0,31
    80000166:	642000ef          	jal	800007a8 <printf_color>
  printf_color(GREEN, "This is green text.\n");
    8000016a:	00002597          	auipc	a1,0x2
    8000016e:	03658593          	addi	a1,a1,54 # 800021a0 <etext+0x1a0>
    80000172:	02000513          	li	a0,32
    80000176:	632000ef          	jal	800007a8 <printf_color>
  printf_color(BLUE, "This is blue text.\n");
    8000017a:	00002597          	auipc	a1,0x2
    8000017e:	03e58593          	addi	a1,a1,62 # 800021b8 <etext+0x1b8>
    80000182:	02200513          	li	a0,34
    80000186:	622000ef          	jal	800007a8 <printf_color>
  printf_color(CYAN, "This is cyan text.\n");
    8000018a:	00002597          	auipc	a1,0x2
    8000018e:	04658593          	addi	a1,a1,70 # 800021d0 <etext+0x1d0>
    80000192:	02400513          	li	a0,36
    80000196:	612000ef          	jal	800007a8 <printf_color>
  printf("PRINTF_COLOR TESTS END\n\n");
    8000019a:	00002517          	auipc	a0,0x2
    8000019e:	04e50513          	addi	a0,a0,78 # 800021e8 <etext+0x1e8>
    800001a2:	788000ef          	jal	8000092a <printf>
}
    800001a6:	60a2                	ld	ra,8(sp)
    800001a8:	6402                	ld	s0,0(sp)
    800001aa:	0141                	addi	sp,sp,16
    800001ac:	8082                	ret

00000000800001ae <test_clear_screen>:
void test_clear_screen() {
    800001ae:	1101                	addi	sp,sp,-32
    800001b0:	ec06                	sd	ra,24(sp)
    800001b2:	e822                	sd	s0,16(sp)
    800001b4:	1000                	addi	s0,sp,32
  printf("CLEAR_SCREEN TESTS START:\n");
    800001b6:	00002517          	auipc	a0,0x2
    800001ba:	05250513          	addi	a0,a0,82 # 80002208 <etext+0x208>
    800001be:	76c000ef          	jal	8000092a <printf>
  printf("This screen will be cleared in seconds...\n");
    800001c2:	00002517          	auipc	a0,0x2
    800001c6:	06650513          	addi	a0,a0,102 # 80002228 <etext+0x228>
    800001ca:	760000ef          	jal	8000092a <printf>
  // Simulate delay
  for (volatile int i = 0; i < 300000000; i++)
    800001ce:	fe042623          	sw	zero,-20(s0)
    800001d2:	fec42703          	lw	a4,-20(s0)
    800001d6:	2701                	sext.w	a4,a4
    800001d8:	11e1a7b7          	lui	a5,0x11e1a
    800001dc:	2ff78793          	addi	a5,a5,767 # 11e1a2ff <_entry-0x6e1e5d01>
    800001e0:	00e7cd63          	blt	a5,a4,800001fa <test_clear_screen+0x4c>
    800001e4:	873e                	mv	a4,a5
    800001e6:	fec42783          	lw	a5,-20(s0)
    800001ea:	2785                	addiw	a5,a5,1
    800001ec:	fef42623          	sw	a5,-20(s0)
    800001f0:	fec42783          	lw	a5,-20(s0)
    800001f4:	2781                	sext.w	a5,a5
    800001f6:	fef758e3          	bge	a4,a5,800001e6 <test_clear_screen+0x38>
    ;
  clear_screen();
    800001fa:	41e000ef          	jal	80000618 <clear_screen>
  printf("Screen cleared!\n");
    800001fe:	00002517          	auipc	a0,0x2
    80000202:	05a50513          	addi	a0,a0,90 # 80002258 <etext+0x258>
    80000206:	724000ef          	jal	8000092a <printf>
  printf("CLEAR_SCREEN TESTS END\n\n");
    8000020a:	00002517          	auipc	a0,0x2
    8000020e:	06650513          	addi	a0,a0,102 # 80002270 <etext+0x270>
    80000212:	718000ef          	jal	8000092a <printf>
}
    80000216:	60e2                	ld	ra,24(sp)
    80000218:	6442                	ld	s0,16(sp)
    8000021a:	6105                	addi	sp,sp,32
    8000021c:	8082                	ret

000000008000021e <test_lab1>:

void test_lab1() { uart_puts("Hello OS from Hypnotised\n"); }
    8000021e:	1141                	addi	sp,sp,-16
    80000220:	e406                	sd	ra,8(sp)
    80000222:	e022                	sd	s0,0(sp)
    80000224:	0800                	addi	s0,sp,16
    80000226:	00002517          	auipc	a0,0x2
    8000022a:	06a50513          	addi	a0,a0,106 # 80002290 <etext+0x290>
    8000022e:	7f1000ef          	jal	8000121e <uart_puts>
    80000232:	60a2                	ld	ra,8(sp)
    80000234:	6402                	ld	s0,0(sp)
    80000236:	0141                	addi	sp,sp,16
    80000238:	8082                	ret

000000008000023a <test_lab2>:

void test_lab2() {
    8000023a:	1141                	addi	sp,sp,-16
    8000023c:	e406                	sd	ra,8(sp)
    8000023e:	e022                	sd	s0,0(sp)
    80000240:	0800                	addi	s0,sp,16
  printf("LAB2 TEST STARTS:\n");
    80000242:	00002517          	auipc	a0,0x2
    80000246:	06e50513          	addi	a0,a0,110 # 800022b0 <etext+0x2b0>
    8000024a:	6e0000ef          	jal	8000092a <printf>
  test_printf_basic();
    8000024e:	de1ff0ef          	jal	8000002e <test_printf_basic>
  test_printf_edge_cases();
    80000252:	e5dff0ef          	jal	800000ae <test_printf_edge_cases>
  test_clear_line();
    80000256:	eafff0ef          	jal	80000104 <test_clear_line>
  test_printf_color();
    8000025a:	eefff0ef          	jal	80000148 <test_printf_color>
  test_clear_screen();
    8000025e:	f51ff0ef          	jal	800001ae <test_clear_screen>
  printf("LAB2 TEST over:\n\n");
    80000262:	00002517          	auipc	a0,0x2
    80000266:	06650513          	addi	a0,a0,102 # 800022c8 <etext+0x2c8>
    8000026a:	6c0000ef          	jal	8000092a <printf>
}
    8000026e:	60a2                	ld	ra,8(sp)
    80000270:	6402                	ld	s0,0(sp)
    80000272:	0141                	addi	sp,sp,16
    80000274:	8082                	ret

0000000080000276 <test_physical_memory>:

void test_physical_memory(void) {
    80000276:	1101                	addi	sp,sp,-32
    80000278:	ec06                	sd	ra,24(sp)
    8000027a:	e822                	sd	s0,16(sp)
    8000027c:	e426                	sd	s1,8(sp)
    8000027e:	e04a                	sd	s2,0(sp)
    80000280:	1000                	addi	s0,sp,32
  printf_color(RED, "test_physical_memory starts:\n");
    80000282:	00002597          	auipc	a1,0x2
    80000286:	05e58593          	addi	a1,a1,94 # 800022e0 <etext+0x2e0>
    8000028a:	457d                	li	a0,31
    8000028c:	51c000ef          	jal	800007a8 <printf_color>
  void *page1 = kalloc();
    80000290:	709000ef          	jal	80001198 <kalloc>
    80000294:	84aa                	mv	s1,a0
  printf("page1 allocated at %p\n", page1);
    80000296:	85aa                	mv	a1,a0
    80000298:	00002517          	auipc	a0,0x2
    8000029c:	06850513          	addi	a0,a0,104 # 80002300 <etext+0x300>
    800002a0:	68a000ef          	jal	8000092a <printf>
  void *page2 = kalloc();
    800002a4:	6f5000ef          	jal	80001198 <kalloc>
    800002a8:	892a                	mv	s2,a0
  printf("page2 allocated at %p\n", page2);
    800002aa:	85aa                	mv	a1,a0
    800002ac:	00002517          	auipc	a0,0x2
    800002b0:	06c50513          	addi	a0,a0,108 # 80002318 <etext+0x318>
    800002b4:	676000ef          	jal	8000092a <printf>
  assert(page1 != page2);
    800002b8:	07248663          	beq	s1,s2,80000324 <test_physical_memory+0xae>
  printf("page1 != page2\n");
    800002bc:	00002517          	auipc	a0,0x2
    800002c0:	09450513          	addi	a0,a0,148 # 80002350 <etext+0x350>
    800002c4:	666000ef          	jal	8000092a <printf>
  assert(((uint64)page1 & 0xFFF) == 0);
    800002c8:	03449793          	slli	a5,s1,0x34
    800002cc:	efad                	bnez	a5,80000346 <test_physical_memory+0xd0>
  printf("page1 is page aligned\n");
    800002ce:	00002517          	auipc	a0,0x2
    800002d2:	0b250513          	addi	a0,a0,178 # 80002380 <etext+0x380>
    800002d6:	654000ef          	jal	8000092a <printf>

  *(int *)page1 = 0x12345678;
    800002da:	123457b7          	lui	a5,0x12345
    800002de:	67878793          	addi	a5,a5,1656 # 12345678 <_entry-0x6dcba988>
    800002e2:	c09c                	sw	a5,0(s1)
  assert(*(int *)page1 == 0x12345678);

  kfree(page1);
    800002e4:	8526                	mv	a0,s1
    800002e6:	55b000ef          	jal	80001040 <kfree>
  void *page3 = kalloc();
    800002ea:	6af000ef          	jal	80001198 <kalloc>
    800002ee:	84aa                	mv	s1,a0
  printf("page3 allocated at %p\n", page3);
    800002f0:	85aa                	mv	a1,a0
    800002f2:	00002517          	auipc	a0,0x2
    800002f6:	0a650513          	addi	a0,a0,166 # 80002398 <etext+0x398>
    800002fa:	630000ef          	jal	8000092a <printf>

  kfree(page2);
    800002fe:	854a                	mv	a0,s2
    80000300:	541000ef          	jal	80001040 <kfree>
  kfree((page3));
    80000304:	8526                	mv	a0,s1
    80000306:	53b000ef          	jal	80001040 <kfree>

  printf_color(RED, "test_physical_memory ends:\n\n");
    8000030a:	00002597          	auipc	a1,0x2
    8000030e:	0a658593          	addi	a1,a1,166 # 800023b0 <etext+0x3b0>
    80000312:	457d                	li	a0,31
    80000314:	494000ef          	jal	800007a8 <printf_color>
}
    80000318:	60e2                	ld	ra,24(sp)
    8000031a:	6442                	ld	s0,16(sp)
    8000031c:	64a2                	ld	s1,8(sp)
    8000031e:	6902                	ld	s2,0(sp)
    80000320:	6105                	addi	sp,sp,32
    80000322:	8082                	ret
  assert(page1 != page2);
    80000324:	00002697          	auipc	a3,0x2
    80000328:	44468693          	addi	a3,a3,1092 # 80002768 <__func__.1>
    8000032c:	04200613          	li	a2,66
    80000330:	00002597          	auipc	a1,0x2
    80000334:	00058593          	mv	a1,a1
    80000338:	00002517          	auipc	a0,0x2
    8000033c:	00850513          	addi	a0,a0,8 # 80002340 <etext+0x340>
    80000340:	68d000ef          	jal	800011cc <__assert_fail>
    80000344:	bfa5                	j	800002bc <test_physical_memory+0x46>
  assert(((uint64)page1 & 0xFFF) == 0);
    80000346:	00002697          	auipc	a3,0x2
    8000034a:	42268693          	addi	a3,a3,1058 # 80002768 <__func__.1>
    8000034e:	04400613          	li	a2,68
    80000352:	00002597          	auipc	a1,0x2
    80000356:	fde58593          	addi	a1,a1,-34 # 80002330 <etext+0x330>
    8000035a:	00002517          	auipc	a0,0x2
    8000035e:	00650513          	addi	a0,a0,6 # 80002360 <etext+0x360>
    80000362:	66b000ef          	jal	800011cc <__assert_fail>
    80000366:	b7a5                	j	800002ce <test_physical_memory+0x58>

0000000080000368 <test_pagetable>:

void test_pagetable(void) {
    80000368:	1101                	addi	sp,sp,-32
    8000036a:	ec06                	sd	ra,24(sp)
    8000036c:	e822                	sd	s0,16(sp)
    8000036e:	1000                	addi	s0,sp,32
  printf_color(RED, "test_pagetable starts:\n");
    80000370:	00002597          	auipc	a1,0x2
    80000374:	06058593          	addi	a1,a1,96 # 800023d0 <etext+0x3d0>
    80000378:	457d                	li	a0,31
    8000037a:	42e000ef          	jal	800007a8 <printf_color>

  pagetable_t pt = uvmcreate();
    8000037e:	49d000ef          	jal	8000101a <uvmcreate>

  if (!pt) {
    80000382:	c551                	beqz	a0,8000040e <test_pagetable+0xa6>
    80000384:	e426                	sd	s1,8(sp)
    80000386:	e04a                	sd	s2,0(sp)
    80000388:	84aa                	mv	s1,a0
    printf("test_pagetable:error to create pagetable\n");
    return;
  }
  uint64 va = 0x1000000;
  uint64 pa = (uint64)kalloc();
    8000038a:	60f000ef          	jal	80001198 <kalloc>
    8000038e:	86aa                	mv	a3,a0
    80000390:	892a                	mv	s2,a0
  assert(mappages(pt, va, PGSIZE, pa, PTE_R | PTE_W) == 0);
    80000392:	4719                	li	a4,6
    80000394:	6605                	lui	a2,0x1
    80000396:	010005b7          	lui	a1,0x1000
    8000039a:	8526                	mv	a0,s1
    8000039c:	1c1000ef          	jal	80000d5c <mappages>
    800003a0:	ed35                	bnez	a0,8000041c <test_pagetable+0xb4>

  pte_t *pte = walk(pt, va, 0);
    800003a2:	4601                	li	a2,0
    800003a4:	010005b7          	lui	a1,0x1000
    800003a8:	8526                	mv	a0,s1
    800003aa:	119000ef          	jal	80000cc2 <walk>
    800003ae:	84aa                	mv	s1,a0
  assert(pte != 0 && (*pte & PTE_V));
    800003b0:	c501                	beqz	a0,800003b8 <test_pagetable+0x50>
    800003b2:	611c                	ld	a5,0(a0)
    800003b4:	8b85                	andi	a5,a5,1
    800003b6:	e38d                	bnez	a5,800003d8 <test_pagetable+0x70>
    800003b8:	00002697          	auipc	a3,0x2
    800003bc:	3c868693          	addi	a3,a3,968 # 80002780 <__func__.0>
    800003c0:	06200613          	li	a2,98
    800003c4:	00002597          	auipc	a1,0x2
    800003c8:	f6c58593          	addi	a1,a1,-148 # 80002330 <etext+0x330>
    800003cc:	00002517          	auipc	a0,0x2
    800003d0:	08450513          	addi	a0,a0,132 # 80002450 <etext+0x450>
    800003d4:	5f9000ef          	jal	800011cc <__assert_fail>
  assert(PTE2PA(*pte) == pa);
    800003d8:	609c                	ld	a5,0(s1)
    800003da:	83a9                	srli	a5,a5,0xa
    800003dc:	07b2                	slli	a5,a5,0xc
    800003de:	07279063          	bne	a5,s2,8000043e <test_pagetable+0xd6>

  assert(*pte & PTE_R);
    800003e2:	609c                	ld	a5,0(s1)
    800003e4:	8b89                	andi	a5,a5,2
    800003e6:	cfad                	beqz	a5,80000460 <test_pagetable+0xf8>
  assert(*pte & PTE_W);
    800003e8:	609c                	ld	a5,0(s1)
    800003ea:	8b91                	andi	a5,a5,4
    800003ec:	cbd9                	beqz	a5,80000482 <test_pagetable+0x11a>
  assert(!(*pte & PTE_X));
    800003ee:	609c                	ld	a5,0(s1)
    800003f0:	8ba1                	andi	a5,a5,8
    800003f2:	ebcd                	bnez	a5,800004a4 <test_pagetable+0x13c>

  printf_color(RED, "test_pagetable ends\n\n");
    800003f4:	00002597          	auipc	a1,0x2
    800003f8:	0c458593          	addi	a1,a1,196 # 800024b8 <etext+0x4b8>
    800003fc:	457d                	li	a0,31
    800003fe:	3aa000ef          	jal	800007a8 <printf_color>
    80000402:	64a2                	ld	s1,8(sp)
    80000404:	6902                	ld	s2,0(sp)
}
    80000406:	60e2                	ld	ra,24(sp)
    80000408:	6442                	ld	s0,16(sp)
    8000040a:	6105                	addi	sp,sp,32
    8000040c:	8082                	ret
    printf("test_pagetable:error to create pagetable\n");
    8000040e:	00002517          	auipc	a0,0x2
    80000412:	fda50513          	addi	a0,a0,-38 # 800023e8 <etext+0x3e8>
    80000416:	514000ef          	jal	8000092a <printf>
    return;
    8000041a:	b7f5                	j	80000406 <test_pagetable+0x9e>
  assert(mappages(pt, va, PGSIZE, pa, PTE_R | PTE_W) == 0);
    8000041c:	00002697          	auipc	a3,0x2
    80000420:	36468693          	addi	a3,a3,868 # 80002780 <__func__.0>
    80000424:	05f00613          	li	a2,95
    80000428:	00002597          	auipc	a1,0x2
    8000042c:	f0858593          	addi	a1,a1,-248 # 80002330 <etext+0x330>
    80000430:	00002517          	auipc	a0,0x2
    80000434:	fe850513          	addi	a0,a0,-24 # 80002418 <etext+0x418>
    80000438:	595000ef          	jal	800011cc <__assert_fail>
    8000043c:	b79d                	j	800003a2 <test_pagetable+0x3a>
  assert(PTE2PA(*pte) == pa);
    8000043e:	00002697          	auipc	a3,0x2
    80000442:	34268693          	addi	a3,a3,834 # 80002780 <__func__.0>
    80000446:	06300613          	li	a2,99
    8000044a:	00002597          	auipc	a1,0x2
    8000044e:	ee658593          	addi	a1,a1,-282 # 80002330 <etext+0x330>
    80000452:	00002517          	auipc	a0,0x2
    80000456:	01e50513          	addi	a0,a0,30 # 80002470 <etext+0x470>
    8000045a:	573000ef          	jal	800011cc <__assert_fail>
    8000045e:	b751                	j	800003e2 <test_pagetable+0x7a>
  assert(*pte & PTE_R);
    80000460:	00002697          	auipc	a3,0x2
    80000464:	32068693          	addi	a3,a3,800 # 80002780 <__func__.0>
    80000468:	06500613          	li	a2,101
    8000046c:	00002597          	auipc	a1,0x2
    80000470:	ec458593          	addi	a1,a1,-316 # 80002330 <etext+0x330>
    80000474:	00002517          	auipc	a0,0x2
    80000478:	01450513          	addi	a0,a0,20 # 80002488 <etext+0x488>
    8000047c:	551000ef          	jal	800011cc <__assert_fail>
    80000480:	b7a5                	j	800003e8 <test_pagetable+0x80>
  assert(*pte & PTE_W);
    80000482:	00002697          	auipc	a3,0x2
    80000486:	2fe68693          	addi	a3,a3,766 # 80002780 <__func__.0>
    8000048a:	06600613          	li	a2,102
    8000048e:	00002597          	auipc	a1,0x2
    80000492:	ea258593          	addi	a1,a1,-350 # 80002330 <etext+0x330>
    80000496:	00002517          	auipc	a0,0x2
    8000049a:	00250513          	addi	a0,a0,2 # 80002498 <etext+0x498>
    8000049e:	52f000ef          	jal	800011cc <__assert_fail>
    800004a2:	b7b1                	j	800003ee <test_pagetable+0x86>
  assert(!(*pte & PTE_X));
    800004a4:	00002697          	auipc	a3,0x2
    800004a8:	2dc68693          	addi	a3,a3,732 # 80002780 <__func__.0>
    800004ac:	06700613          	li	a2,103
    800004b0:	00002597          	auipc	a1,0x2
    800004b4:	e8058593          	addi	a1,a1,-384 # 80002330 <etext+0x330>
    800004b8:	00002517          	auipc	a0,0x2
    800004bc:	ff050513          	addi	a0,a0,-16 # 800024a8 <etext+0x4a8>
    800004c0:	50d000ef          	jal	800011cc <__assert_fail>
    800004c4:	bf05                	j	800003f4 <test_pagetable+0x8c>

00000000800004c6 <test_lab3>:

void test_lab3() {
    800004c6:	1141                	addi	sp,sp,-16
    800004c8:	e406                	sd	ra,8(sp)
    800004ca:	e022                	sd	s0,0(sp)
    800004cc:	0800                	addi	s0,sp,16
  printf("LAB3 TEST STARTS:\n");
    800004ce:	00002517          	auipc	a0,0x2
    800004d2:	00250513          	addi	a0,a0,2 # 800024d0 <etext+0x4d0>
    800004d6:	454000ef          	jal	8000092a <printf>
  kinit();
    800004da:	42f000ef          	jal	80001108 <kinit>
  kvminit();
    800004de:	203000ef          	jal	80000ee0 <kvminit>
  kvminithart();
    800004e2:	301000ef          	jal	80000fe2 <kvminithart>
  dump_kernel_pagetable();
    800004e6:	2d3000ef          	jal	80000fb8 <dump_kernel_pagetable>
  test_physical_memory();
    800004ea:	d8dff0ef          	jal	80000276 <test_physical_memory>
  test_pagetable();
    800004ee:	e7bff0ef          	jal	80000368 <test_pagetable>
  printf("LAB3 TEST over:\n\n");
    800004f2:	00002517          	auipc	a0,0x2
    800004f6:	ff650513          	addi	a0,a0,-10 # 800024e8 <etext+0x4e8>
    800004fa:	430000ef          	jal	8000092a <printf>
}
    800004fe:	60a2                	ld	ra,8(sp)
    80000500:	6402                	ld	s0,0(sp)
    80000502:	0141                	addi	sp,sp,16
    80000504:	8082                	ret

0000000080000506 <kernel_main>:

  // switch to supervisor mode and jump to main().
  asm volatile("mret");
}

    80000506:	1141                	addi	sp,sp,-16
    80000508:	e406                	sd	ra,8(sp)
    8000050a:	e022                	sd	s0,0(sp)
    8000050c:	0800                	addi	s0,sp,16
    8000050e:	fb9ff0ef          	jal	800004c6 <test_lab3>
    80000512:	60a2                	ld	ra,8(sp)
    80000514:	6402                	ld	s0,0(sp)
    80000516:	0141                	addi	sp,sp,16
    80000518:	8082                	ret

000000008000051a <start>:
void start() {
    8000051a:	1141                	addi	sp,sp,-16
    8000051c:	e406                	sd	ra,8(sp)
    8000051e:	e022                	sd	s0,0(sp)
    80000520:	0800                	addi	s0,sp,16

static inline uint64
r_mstatus()
{
  uint64 x;
  asm volatile("csrr %0, mstatus" : "=r" (x) );
    80000522:	300027f3          	csrr	a5,mstatus
  x &= ~MSTATUS_MPP_MASK;
    80000526:	7779                	lui	a4,0xffffe
    80000528:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <__bss_end+0xffffffff7fffb02f>
    8000052c:	8ff9                	and	a5,a5,a4
  x |= MSTATUS_MPP_S;
    8000052e:	6705                	lui	a4,0x1
    80000530:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80000534:	8fd9                	or	a5,a5,a4
}

static inline void 
w_mstatus(uint64 x)
{
  asm volatile("csrw mstatus, %0" : : "r" (x));
    80000536:	30079073          	csrw	mstatus,a5
// instruction address to which a return from
// exception will go.
static inline void 
w_mepc(uint64 x)
{
  asm volatile("csrw mepc, %0" : : "r" (x));
    8000053a:	00000797          	auipc	a5,0x0
    8000053e:	fcc78793          	addi	a5,a5,-52 # 80000506 <kernel_main>
    80000542:	34179073          	csrw	mepc,a5
  asm volatile("csrw satp, %0" : : "r"(satp));
    80000546:	4781                	li	a5,0
    80000548:	18079073          	csrw	satp,a5
  asm volatile("csrw pmpaddr0, %0" : : "r" (x));
    8000054c:	57fd                	li	a5,-1
    8000054e:	83a9                	srli	a5,a5,0xa
    80000550:	3b079073          	csrw	pmpaddr0,a5
  asm volatile("csrw pmpcfg0, %0" : : "r" (x));
    80000554:	47bd                	li	a5,15
    80000556:	3a079073          	csrw	pmpcfg0,a5
  asm volatile("mret");
    8000055a:	30200073          	mret
}
    8000055e:	60a2                	ld	ra,8(sp)
    80000560:	6402                	ld	s0,0(sp)
    80000562:	0141                	addi	sp,sp,16
    80000564:	8082                	ret

0000000080000566 <printint>:
  buf[3] = 'm';
  buf[4] = '\0';
  consputs(buf);
}

static void printint(long long xx, int base, int sign) {
    80000566:	7139                	addi	sp,sp,-64
    80000568:	fc06                	sd	ra,56(sp)
    8000056a:	f822                	sd	s0,48(sp)
    8000056c:	f04a                	sd	s2,32(sp)
    8000056e:	0080                	addi	s0,sp,64
  char buf[20];
  int i;
  unsigned long long x;

  if (sign && (sign = xx < 0))
    80000570:	c219                	beqz	a2,80000576 <printint+0x10>
    80000572:	08054163          	bltz	a0,800005f4 <printint+0x8e>
    x = -xx;
  else
    x = xx;
    80000576:	4301                	li	t1,0

  i = 0;
    80000578:	fc840913          	addi	s2,s0,-56
    x = xx;
    8000057c:	86ca                	mv	a3,s2
  i = 0;
    8000057e:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
    80000580:	00002817          	auipc	a6,0x2
    80000584:	21080813          	addi	a6,a6,528 # 80002790 <digits>
    80000588:	88ba                	mv	a7,a4
    8000058a:	0017061b          	addiw	a2,a4,1
    8000058e:	8732                	mv	a4,a2
    80000590:	02b577b3          	remu	a5,a0,a1
    80000594:	97c2                	add	a5,a5,a6
    80000596:	0007c783          	lbu	a5,0(a5)
    8000059a:	00f68023          	sb	a5,0(a3)
  } while ((x /= base) != 0);
    8000059e:	87aa                	mv	a5,a0
    800005a0:	02b55533          	divu	a0,a0,a1
    800005a4:	0685                	addi	a3,a3,1
    800005a6:	feb7f1e3          	bgeu	a5,a1,80000588 <printint+0x22>

  if (sign)
    800005aa:	00030c63          	beqz	t1,800005c2 <printint+0x5c>
    buf[i++] = '-';
    800005ae:	fe060793          	addi	a5,a2,-32 # fe0 <_entry-0x7ffff020>
    800005b2:	00878633          	add	a2,a5,s0
    800005b6:	02d00793          	li	a5,45
    800005ba:	fef60423          	sb	a5,-24(a2)
    800005be:	0028871b          	addiw	a4,a7,2

  while (--i >= 0)
    800005c2:	02e05463          	blez	a4,800005ea <printint+0x84>
    800005c6:	f426                	sd	s1,40(sp)
    800005c8:	377d                	addiw	a4,a4,-1
    800005ca:	00e904b3          	add	s1,s2,a4
    800005ce:	197d                	addi	s2,s2,-1
    800005d0:	993a                	add	s2,s2,a4
    800005d2:	1702                	slli	a4,a4,0x20
    800005d4:	9301                	srli	a4,a4,0x20
    800005d6:	40e90933          	sub	s2,s2,a4
    consputc(buf[i]);
    800005da:	0004c503          	lbu	a0,0(s1)
    800005de:	692000ef          	jal	80000c70 <consputc>
  while (--i >= 0)
    800005e2:	14fd                	addi	s1,s1,-1
    800005e4:	ff249be3          	bne	s1,s2,800005da <printint+0x74>
    800005e8:	74a2                	ld	s1,40(sp)
}
    800005ea:	70e2                	ld	ra,56(sp)
    800005ec:	7442                	ld	s0,48(sp)
    800005ee:	7902                	ld	s2,32(sp)
    800005f0:	6121                	addi	sp,sp,64
    800005f2:	8082                	ret
    x = -xx;
    800005f4:	40a00533          	neg	a0,a0
  if (sign && (sign = xx < 0))
    800005f8:	4305                	li	t1,1
    x = -xx;
    800005fa:	bfbd                	j	80000578 <printint+0x12>

00000000800005fc <clear_line>:
void clear_line(void) { consputs("\033[K"); }
    800005fc:	1141                	addi	sp,sp,-16
    800005fe:	e406                	sd	ra,8(sp)
    80000600:	e022                	sd	s0,0(sp)
    80000602:	0800                	addi	s0,sp,16
    80000604:	00002517          	auipc	a0,0x2
    80000608:	efc50513          	addi	a0,a0,-260 # 80002500 <etext+0x500>
    8000060c:	67c000ef          	jal	80000c88 <consputs>
    80000610:	60a2                	ld	ra,8(sp)
    80000612:	6402                	ld	s0,0(sp)
    80000614:	0141                	addi	sp,sp,16
    80000616:	8082                	ret

0000000080000618 <clear_screen>:
void clear_screen(void) { consputs("\033[2J"); }
    80000618:	1141                	addi	sp,sp,-16
    8000061a:	e406                	sd	ra,8(sp)
    8000061c:	e022                	sd	s0,0(sp)
    8000061e:	0800                	addi	s0,sp,16
    80000620:	00002517          	auipc	a0,0x2
    80000624:	ee850513          	addi	a0,a0,-280 # 80002508 <etext+0x508>
    80000628:	660000ef          	jal	80000c88 <consputs>
    8000062c:	60a2                	ld	ra,8(sp)
    8000062e:	6402                	ld	s0,0(sp)
    80000630:	0141                	addi	sp,sp,16
    80000632:	8082                	ret

0000000080000634 <cursor_goto_xy>:
void cursor_goto_xy(int x, int y) {
    80000634:	7179                	addi	sp,sp,-48
    80000636:	f406                	sd	ra,40(sp)
    80000638:	f022                	sd	s0,32(sp)
    8000063a:	1800                	addi	s0,sp,48
  buf[i++] = '\033';
    8000063c:	47ed                	li	a5,27
    8000063e:	fef40023          	sb	a5,-32(s0)
  buf[i++] = '[';
    80000642:	05b00793          	li	a5,91
    80000646:	fef400a3          	sb	a5,-31(s0)
  if (y == 0) {
    8000064a:	cda5                	beqz	a1,800006c2 <cursor_goto_xy+0x8e>
    while (ty > 0) {
    8000064c:	fd840693          	addi	a3,s0,-40
    80000650:	8836                	mv	a6,a3
    int j = 0;
    80000652:	4601                	li	a2,0
      tbuf[j++] = (ty % 10) + '0';
    80000654:	66666e37          	lui	t3,0x66666
    80000658:	667e0e13          	addi	t3,t3,1639 # 66666667 <_entry-0x19999999>
    while (ty > 0) {
    8000065c:	4ea5                	li	t4,9
  buf[i++] = '[';
    8000065e:	4309                	li	t1,2
    while (ty > 0) {
    80000660:	06b05663          	blez	a1,800006cc <cursor_goto_xy+0x98>
      tbuf[j++] = (ty % 10) + '0';
    80000664:	8332                	mv	t1,a2
    80000666:	2605                	addiw	a2,a2,1
    80000668:	03c58733          	mul	a4,a1,t3
    8000066c:	9709                	srai	a4,a4,0x22
    8000066e:	41f5d89b          	sraiw	a7,a1,0x1f
    80000672:	4117073b          	subw	a4,a4,a7
    80000676:	0027179b          	slliw	a5,a4,0x2
    8000067a:	9fb9                	addw	a5,a5,a4
    8000067c:	0017979b          	slliw	a5,a5,0x1
    80000680:	40f587bb          	subw	a5,a1,a5
    80000684:	0307879b          	addiw	a5,a5,48
    80000688:	00f80023          	sb	a5,0(a6)
      ty /= 10;
    8000068c:	88ae                	mv	a7,a1
    8000068e:	85ba                	mv	a1,a4
    while (ty > 0) {
    80000690:	0805                	addi	a6,a6,1
    80000692:	fd1ec9e3          	blt	t4,a7,80000664 <cursor_goto_xy+0x30>
    while (--j >= 0) {
    80000696:	0c034763          	bltz	t1,80000764 <cursor_goto_xy+0x130>
    8000069a:	00d30733          	add	a4,t1,a3
    8000069e:	fe040793          	addi	a5,s0,-32
    800006a2:	02031693          	slli	a3,t1,0x20
    800006a6:	9281                	srli	a3,a3,0x20
    800006a8:	fe140613          	addi	a2,s0,-31
    800006ac:	9636                	add	a2,a2,a3
      buf[i++] = tbuf[j];
    800006ae:	00074683          	lbu	a3,0(a4)
    800006b2:	00d78123          	sb	a3,2(a5)
    while (--j >= 0) {
    800006b6:	177d                	addi	a4,a4,-1
    800006b8:	0785                	addi	a5,a5,1
    800006ba:	fec79ae3          	bne	a5,a2,800006ae <cursor_goto_xy+0x7a>
    800006be:	230d                	addiw	t1,t1,3
    800006c0:	a031                	j	800006cc <cursor_goto_xy+0x98>
    buf[i++] = '1';
    800006c2:	03100793          	li	a5,49
    800006c6:	fef40123          	sb	a5,-30(s0)
    800006ca:	430d                	li	t1,3
  buf[i++] = ';';
    800006cc:	00130f1b          	addiw	t5,t1,1
    800006d0:	03b00713          	li	a4,59
    800006d4:	ff030793          	addi	a5,t1,-16
    800006d8:	97a2                	add	a5,a5,s0
    800006da:	fee78823          	sb	a4,-16(a5)
  if (x == 0) {
    800006de:	c549                	beqz	a0,80000768 <cursor_goto_xy+0x134>
    while (tx > 0) {
    800006e0:	fd840693          	addi	a3,s0,-40
    800006e4:	85b6                	mv	a1,a3
    int j = 0;
    800006e6:	4601                	li	a2,0
      tbuf[j++] = (tx % 10) + '0';
    800006e8:	66666e37          	lui	t3,0x66666
    800006ec:	667e0e13          	addi	t3,t3,1639 # 66666667 <_entry-0x19999999>
    while (tx > 0) {
    800006f0:	4ea5                	li	t4,9
  buf[i++] = ';';
    800006f2:	87fa                	mv	a5,t5
    while (tx > 0) {
    800006f4:	08a05463          	blez	a0,8000077c <cursor_goto_xy+0x148>
      tbuf[j++] = (tx % 10) + '0';
    800006f8:	88b2                	mv	a7,a2
    800006fa:	2605                	addiw	a2,a2,1
    800006fc:	03c50733          	mul	a4,a0,t3
    80000700:	9709                	srai	a4,a4,0x22
    80000702:	41f5581b          	sraiw	a6,a0,0x1f
    80000706:	4107073b          	subw	a4,a4,a6
    8000070a:	0027179b          	slliw	a5,a4,0x2
    8000070e:	9fb9                	addw	a5,a5,a4
    80000710:	0017979b          	slliw	a5,a5,0x1
    80000714:	40f507bb          	subw	a5,a0,a5
    80000718:	0307879b          	addiw	a5,a5,48
    8000071c:	00f58023          	sb	a5,0(a1)
      tx /= 10;
    80000720:	882a                	mv	a6,a0
    80000722:	853a                	mv	a0,a4
    while (tx > 0) {
    80000724:	0585                	addi	a1,a1,1
    80000726:	fd0ec9e3          	blt	t4,a6,800006f8 <cursor_goto_xy+0xc4>
    while (--j >= 0) {
    8000072a:	0608cd63          	bltz	a7,800007a4 <cursor_goto_xy+0x170>
    8000072e:	00d88733          	add	a4,a7,a3
    80000732:	0013069b          	addiw	a3,t1,1
    80000736:	fe040793          	addi	a5,s0,-32
    8000073a:	97b6                	add	a5,a5,a3
    8000073c:	fe140613          	addi	a2,s0,-31
    80000740:	9636                	add	a2,a2,a3
    80000742:	02089693          	slli	a3,a7,0x20
    80000746:	9281                	srli	a3,a3,0x20
    80000748:	9636                	add	a2,a2,a3
      buf[i++] = tbuf[j];
    8000074a:	00074683          	lbu	a3,0(a4)
    8000074e:	00d78023          	sb	a3,0(a5)
    while (--j >= 0) {
    80000752:	177d                	addi	a4,a4,-1
    80000754:	0785                	addi	a5,a5,1
    80000756:	fec79ae3          	bne	a5,a2,8000074a <cursor_goto_xy+0x116>
    8000075a:	0023079b          	addiw	a5,t1,2
    8000075e:	011787bb          	addw	a5,a5,a7
    80000762:	a829                	j	8000077c <cursor_goto_xy+0x148>
  buf[i++] = '[';
    80000764:	4309                	li	t1,2
    80000766:	b79d                	j	800006cc <cursor_goto_xy+0x98>
    buf[i++] = '1';
    80000768:	0023079b          	addiw	a5,t1,2
    8000076c:	ff0f0713          	addi	a4,t5,-16
    80000770:	00870f33          	add	t5,a4,s0
    80000774:	03100713          	li	a4,49
    80000778:	feef0823          	sb	a4,-16(t5)
  buf[i++] = 'H';
    8000077c:	ff078713          	addi	a4,a5,-16
    80000780:	9722                	add	a4,a4,s0
    80000782:	04800693          	li	a3,72
    80000786:	fed70823          	sb	a3,-16(a4)
    8000078a:	2785                	addiw	a5,a5,1
  buf[i] = '\0';
    8000078c:	17c1                	addi	a5,a5,-16
    8000078e:	97a2                	add	a5,a5,s0
    80000790:	fe078823          	sb	zero,-16(a5)
  consputs(buf);
    80000794:	fe040513          	addi	a0,s0,-32
    80000798:	4f0000ef          	jal	80000c88 <consputs>
}
    8000079c:	70a2                	ld	ra,40(sp)
    8000079e:	7402                	ld	s0,32(sp)
    800007a0:	6145                	addi	sp,sp,48
    800007a2:	8082                	ret
  buf[i++] = ';';
    800007a4:	87fa                	mv	a5,t5
    800007a6:	bfd9                	j	8000077c <cursor_goto_xy+0x148>

00000000800007a8 <printf_color>:
void printf_color(int color, char *fmt, ...) {
    800007a8:	7135                	addi	sp,sp,-160
    800007aa:	f486                	sd	ra,104(sp)
    800007ac:	f0a2                	sd	s0,96(sp)
    800007ae:	eca6                	sd	s1,88(sp)
    800007b0:	1880                	addi	s0,sp,112
    800007b2:	84ae                	mv	s1,a1
    800007b4:	e010                	sd	a2,0(s0)
    800007b6:	e414                	sd	a3,8(s0)
    800007b8:	e818                	sd	a4,16(s0)
    800007ba:	ec1c                	sd	a5,24(s0)
    800007bc:	03043023          	sd	a6,32(s0)
    800007c0:	03143423          	sd	a7,40(s0)
  buf[i++] = '\033';
    800007c4:	47ed                	li	a5,27
    800007c6:	faf40023          	sb	a5,-96(s0)
  buf[i++] = '[';
    800007ca:	05b00793          	li	a5,91
    800007ce:	faf400a3          	sb	a5,-95(s0)
  while (tc > 0) {
    800007d2:	0aa05a63          	blez	a0,80000886 <printf_color+0xde>
    800007d6:	f9840693          	addi	a3,s0,-104
    800007da:	85b6                	mv	a1,a3
  int j = 0;
    800007dc:	4601                	li	a2,0
    tbuf[j++] = (tc % 10) + '0';
    800007de:	666668b7          	lui	a7,0x66666
    800007e2:	66788893          	addi	a7,a7,1639 # 66666667 <_entry-0x19999999>
  while (tc > 0) {
    800007e6:	4325                	li	t1,9
    tbuf[j++] = (tc % 10) + '0';
    800007e8:	8832                	mv	a6,a2
    800007ea:	2605                	addiw	a2,a2,1
    800007ec:	03150733          	mul	a4,a0,a7
    800007f0:	9709                	srai	a4,a4,0x22
    800007f2:	41f5579b          	sraiw	a5,a0,0x1f
    800007f6:	9f1d                	subw	a4,a4,a5
    800007f8:	0027179b          	slliw	a5,a4,0x2
    800007fc:	9fb9                	addw	a5,a5,a4
    800007fe:	0017979b          	slliw	a5,a5,0x1
    80000802:	40f507bb          	subw	a5,a0,a5
    80000806:	0307879b          	addiw	a5,a5,48
    8000080a:	00f58023          	sb	a5,0(a1)
    tc /= 10;
    8000080e:	87aa                	mv	a5,a0
    80000810:	853a                	mv	a0,a4
  while (tc > 0) {
    80000812:	0585                	addi	a1,a1,1
    80000814:	fcf34ae3          	blt	t1,a5,800007e8 <printf_color+0x40>
  while (--j >= 0) {
    80000818:	06084963          	bltz	a6,8000088a <printf_color+0xe2>
    8000081c:	00d80733          	add	a4,a6,a3
    80000820:	fa040793          	addi	a5,s0,-96
    80000824:	02081693          	slli	a3,a6,0x20
    80000828:	9281                	srli	a3,a3,0x20
    8000082a:	fa140613          	addi	a2,s0,-95
    8000082e:	9636                	add	a2,a2,a3
    buf[i++] = tbuf[j];
    80000830:	00074683          	lbu	a3,0(a4)
    80000834:	00d78123          	sb	a3,2(a5)
  while (--j >= 0) {
    80000838:	177d                	addi	a4,a4,-1
    8000083a:	0785                	addi	a5,a5,1
    8000083c:	fec79ae3          	bne	a5,a2,80000830 <printf_color+0x88>
    80000840:	280d                	addiw	a6,a6,3
  buf[i++] = 'm';
    80000842:	fc080793          	addi	a5,a6,-64
    80000846:	97a2                	add	a5,a5,s0
    80000848:	06d00713          	li	a4,109
    8000084c:	fee78023          	sb	a4,-32(a5)
    80000850:	2805                	addiw	a6,a6,1
  buf[i] = '\0';
    80000852:	fc080793          	addi	a5,a6,-64
    80000856:	00878833          	add	a6,a5,s0
    8000085a:	fe080023          	sb	zero,-32(a6)
  consputs(buf);
    8000085e:	fa040513          	addi	a0,s0,-96
    80000862:	426000ef          	jal	80000c88 <consputs>
  va_start(ap, fmt);
    80000866:	f8843823          	sd	s0,-112(s0)
  for (i = 0; (buf[i] = fmt[i] & 0xff) != 0; i++) {
    8000086a:	0004c503          	lbu	a0,0(s1)
    8000086e:	faa40023          	sb	a0,-96(s0)
    80000872:	c151                	beqz	a0,800008f6 <printf_color+0x14e>
    80000874:	e8ca                	sd	s2,80(sp)
    80000876:	e0d2                	sd	s4,64(sp)
    80000878:	fc56                	sd	s5,56(sp)
    8000087a:	4901                	li	s2,0
    if (buf[i] != '%') {
    8000087c:	02500a13          	li	s4,37
    if (buf[i] == 's') {
    80000880:	07300a93          	li	s5,115
    80000884:	a025                	j	800008ac <printf_color+0x104>
  buf[i++] = '[';
    80000886:	4809                	li	a6,2
    80000888:	bf6d                	j	80000842 <printf_color+0x9a>
    8000088a:	4809                	li	a6,2
    8000088c:	bf5d                	j	80000842 <printf_color+0x9a>
      consputc(buf[i]);
    8000088e:	3e2000ef          	jal	80000c70 <consputc>
  for (i = 0; (buf[i] = fmt[i] & 0xff) != 0; i++) {
    80000892:	0019079b          	addiw	a5,s2,1
    80000896:	893e                	mv	s2,a5
    80000898:	00f48733          	add	a4,s1,a5
    8000089c:	00074503          	lbu	a0,0(a4)
    800008a0:	fc078793          	addi	a5,a5,-64
    800008a4:	97a2                	add	a5,a5,s0
    800008a6:	fea78023          	sb	a0,-32(a5)
    800008aa:	c139                	beqz	a0,800008f0 <printf_color+0x148>
    if (buf[i] != '%') {
    800008ac:	ff4511e3          	bne	a0,s4,8000088e <printf_color+0xe6>
    i++;
    800008b0:	0019079b          	addiw	a5,s2,1
    800008b4:	893e                	mv	s2,a5
    if (buf[i] == 's') {
    800008b6:	fc078793          	addi	a5,a5,-64
    800008ba:	97a2                	add	a5,a5,s0
    800008bc:	fe07c783          	lbu	a5,-32(a5)
    800008c0:	fd5799e3          	bne	a5,s5,80000892 <printf_color+0xea>
    800008c4:	e4ce                	sd	s3,72(sp)
      char *s = va_arg(ap, char *);
    800008c6:	f9043783          	ld	a5,-112(s0)
    800008ca:	00878713          	addi	a4,a5,8
    800008ce:	f8e43823          	sd	a4,-112(s0)
    800008d2:	0007b983          	ld	s3,0(a5)
      for (; *s; s++)
    800008d6:	0009c503          	lbu	a0,0(s3)
    800008da:	c909                	beqz	a0,800008ec <printf_color+0x144>
        consputc(*s);
    800008dc:	394000ef          	jal	80000c70 <consputc>
      for (; *s; s++)
    800008e0:	0985                	addi	s3,s3,1
    800008e2:	0009c503          	lbu	a0,0(s3)
    800008e6:	f97d                	bnez	a0,800008dc <printf_color+0x134>
    800008e8:	69a6                	ld	s3,72(sp)
    800008ea:	b765                	j	80000892 <printf_color+0xea>
    800008ec:	69a6                	ld	s3,72(sp)
    800008ee:	b755                	j	80000892 <printf_color+0xea>
    800008f0:	6946                	ld	s2,80(sp)
    800008f2:	6a06                	ld	s4,64(sp)
    800008f4:	7ae2                	ld	s5,56(sp)
  buf[0] = '\033';
    800008f6:	47ed                	li	a5,27
    800008f8:	faf40023          	sb	a5,-96(s0)
  buf[1] = '[';
    800008fc:	05b00793          	li	a5,91
    80000900:	faf400a3          	sb	a5,-95(s0)
  buf[2] = '0';
    80000904:	03000793          	li	a5,48
    80000908:	faf40123          	sb	a5,-94(s0)
  buf[3] = 'm';
    8000090c:	06d00793          	li	a5,109
    80000910:	faf401a3          	sb	a5,-93(s0)
  buf[4] = '\0';
    80000914:	fa040223          	sb	zero,-92(s0)
  consputs(buf);
    80000918:	fa040513          	addi	a0,s0,-96
    8000091c:	36c000ef          	jal	80000c88 <consputs>
}
    80000920:	70a6                	ld	ra,104(sp)
    80000922:	7406                	ld	s0,96(sp)
    80000924:	64e6                	ld	s1,88(sp)
    80000926:	610d                	addi	sp,sp,160
    80000928:	8082                	ret

000000008000092a <printf>:
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
}

// Print to the console.
int printf(char *fmt, ...) {
    8000092a:	7131                	addi	sp,sp,-192
    8000092c:	fc86                	sd	ra,120(sp)
    8000092e:	f8a2                	sd	s0,112(sp)
    80000930:	f0ca                	sd	s2,96(sp)
    80000932:	0100                	addi	s0,sp,128
    80000934:	892a                	mv	s2,a0
    80000936:	e40c                	sd	a1,8(s0)
    80000938:	e810                	sd	a2,16(s0)
    8000093a:	ec14                	sd	a3,24(s0)
    8000093c:	f018                	sd	a4,32(s0)
    8000093e:	f41c                	sd	a5,40(s0)
    80000940:	03043823          	sd	a6,48(s0)
    80000944:	03143c23          	sd	a7,56(s0)
  va_list ap;
  int i, cx, c0, c1, c2;
  char *s;

  va_start(ap, fmt);
    80000948:	00840793          	addi	a5,s0,8
    8000094c:	f8f43423          	sd	a5,-120(s0)
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    80000950:	00054503          	lbu	a0,0(a0)
    80000954:	20050f63          	beqz	a0,80000b72 <printf+0x248>
    80000958:	f4a6                	sd	s1,104(sp)
    8000095a:	ecce                	sd	s3,88(sp)
    8000095c:	e8d2                	sd	s4,80(sp)
    8000095e:	e4d6                	sd	s5,72(sp)
    80000960:	e0da                	sd	s6,64(sp)
    80000962:	fc5e                	sd	s7,56(sp)
    80000964:	f862                	sd	s8,48(sp)
    80000966:	f06a                	sd	s10,32(sp)
    80000968:	ec6e                	sd	s11,24(sp)
    8000096a:	4a01                	li	s4,0
    if (cx != '%') {
    8000096c:	02500993          	li	s3,37
      printint(va_arg(ap, uint64), 10, 1);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
      printint(va_arg(ap, uint64), 10, 1);
      i += 2;
    } else if (c0 == 'u') {
    80000970:	07500c13          	li	s8,117
      printint(va_arg(ap, uint64), 10, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
      printint(va_arg(ap, uint64), 10, 0);
      i += 2;
    } else if (c0 == 'x') {
    80000974:	07800d13          	li	s10,120
      printint(va_arg(ap, uint64), 16, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
      printint(va_arg(ap, uint64), 16, 0);
      i += 2;
    } else if (c0 == 'p') {
    80000978:	07000d93          	li	s11,112
      printint(va_arg(ap, uint64), 10, 0);
    8000097c:	4b29                	li	s6,10
    if (c0 == 'd') {
    8000097e:	06400b93          	li	s7,100
    80000982:	a819                	j	80000998 <printf+0x6e>
      consputc(cx);
    80000984:	2ec000ef          	jal	80000c70 <consputc>
      continue;
    80000988:	84d2                	mv	s1,s4
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    8000098a:	2485                	addiw	s1,s1,1
    8000098c:	8a26                	mv	s4,s1
    8000098e:	94ca                	add	s1,s1,s2
    80000990:	0004c503          	lbu	a0,0(s1)
    80000994:	1c050663          	beqz	a0,80000b60 <printf+0x236>
    if (cx != '%') {
    80000998:	ff3516e3          	bne	a0,s3,80000984 <printf+0x5a>
    i++;
    8000099c:	001a079b          	addiw	a5,s4,1
    800009a0:	84be                	mv	s1,a5
    c0 = fmt[i + 0] & 0xff;
    800009a2:	00f90733          	add	a4,s2,a5
    800009a6:	00074a83          	lbu	s5,0(a4)
    if (c0)
    800009aa:	1e0a8363          	beqz	s5,80000b90 <printf+0x266>
      c1 = fmt[i + 1] & 0xff;
    800009ae:	00174683          	lbu	a3,1(a4)
    if (c1)
    800009b2:	1c068663          	beqz	a3,80000b7e <printf+0x254>
    if (c0 == 'd') {
    800009b6:	037a8863          	beq	s5,s7,800009e6 <printf+0xbc>
    } else if (c0 == 'l' && c1 == 'd') {
    800009ba:	f94a8713          	addi	a4,s5,-108
    800009be:	00173713          	seqz	a4,a4
    800009c2:	f9c68613          	addi	a2,a3,-100
    800009c6:	ee05                	bnez	a2,800009fe <printf+0xd4>
    800009c8:	cb1d                	beqz	a4,800009fe <printf+0xd4>
      printint(va_arg(ap, uint64), 10, 1);
    800009ca:	f8843783          	ld	a5,-120(s0)
    800009ce:	00878713          	addi	a4,a5,8
    800009d2:	f8e43423          	sd	a4,-120(s0)
    800009d6:	4605                	li	a2,1
    800009d8:	85da                	mv	a1,s6
    800009da:	6388                	ld	a0,0(a5)
    800009dc:	b8bff0ef          	jal	80000566 <printint>
      i += 1;
    800009e0:	002a049b          	addiw	s1,s4,2
    800009e4:	b75d                	j	8000098a <printf+0x60>
      printint(va_arg(ap, int), 10, 1);
    800009e6:	f8843783          	ld	a5,-120(s0)
    800009ea:	00878713          	addi	a4,a5,8
    800009ee:	f8e43423          	sd	a4,-120(s0)
    800009f2:	4605                	li	a2,1
    800009f4:	85da                	mv	a1,s6
    800009f6:	4388                	lw	a0,0(a5)
    800009f8:	b6fff0ef          	jal	80000566 <printint>
    800009fc:	b779                	j	8000098a <printf+0x60>
      c2 = fmt[i + 2] & 0xff;
    800009fe:	97ca                	add	a5,a5,s2
    80000a00:	8636                	mv	a2,a3
    80000a02:	0027c683          	lbu	a3,2(a5)
    80000a06:	aa59                	j	80000b9c <printf+0x272>
      printint(va_arg(ap, uint64), 10, 1);
    80000a08:	f8843783          	ld	a5,-120(s0)
    80000a0c:	00878713          	addi	a4,a5,8
    80000a10:	f8e43423          	sd	a4,-120(s0)
    80000a14:	4605                	li	a2,1
    80000a16:	45a9                	li	a1,10
    80000a18:	6388                	ld	a0,0(a5)
    80000a1a:	b4dff0ef          	jal	80000566 <printint>
      i += 2;
    80000a1e:	003a049b          	addiw	s1,s4,3
    80000a22:	b7a5                	j	8000098a <printf+0x60>
      printint(va_arg(ap, uint32), 10, 0);
    80000a24:	f8843783          	ld	a5,-120(s0)
    80000a28:	00878713          	addi	a4,a5,8
    80000a2c:	f8e43423          	sd	a4,-120(s0)
    80000a30:	4601                	li	a2,0
    80000a32:	85da                	mv	a1,s6
    80000a34:	0007e503          	lwu	a0,0(a5)
    80000a38:	b2fff0ef          	jal	80000566 <printint>
    80000a3c:	b7b9                	j	8000098a <printf+0x60>
      printint(va_arg(ap, uint64), 10, 0);
    80000a3e:	f8843783          	ld	a5,-120(s0)
    80000a42:	00878713          	addi	a4,a5,8
    80000a46:	f8e43423          	sd	a4,-120(s0)
    80000a4a:	4601                	li	a2,0
    80000a4c:	85da                	mv	a1,s6
    80000a4e:	6388                	ld	a0,0(a5)
    80000a50:	b17ff0ef          	jal	80000566 <printint>
      i += 1;
    80000a54:	002a049b          	addiw	s1,s4,2
    80000a58:	bf0d                	j	8000098a <printf+0x60>
      printint(va_arg(ap, uint64), 10, 0);
    80000a5a:	f8843783          	ld	a5,-120(s0)
    80000a5e:	00878713          	addi	a4,a5,8
    80000a62:	f8e43423          	sd	a4,-120(s0)
    80000a66:	4601                	li	a2,0
    80000a68:	45a9                	li	a1,10
    80000a6a:	6388                	ld	a0,0(a5)
    80000a6c:	afbff0ef          	jal	80000566 <printint>
      i += 2;
    80000a70:	003a049b          	addiw	s1,s4,3
    80000a74:	bf19                	j	8000098a <printf+0x60>
      printint(va_arg(ap, uint32), 16, 0);
    80000a76:	f8843783          	ld	a5,-120(s0)
    80000a7a:	00878713          	addi	a4,a5,8
    80000a7e:	f8e43423          	sd	a4,-120(s0)
    80000a82:	4601                	li	a2,0
    80000a84:	45c1                	li	a1,16
    80000a86:	0007e503          	lwu	a0,0(a5)
    80000a8a:	addff0ef          	jal	80000566 <printint>
    80000a8e:	bdf5                	j	8000098a <printf+0x60>
      printint(va_arg(ap, uint64), 16, 0);
    80000a90:	f8843783          	ld	a5,-120(s0)
    80000a94:	00878713          	addi	a4,a5,8
    80000a98:	f8e43423          	sd	a4,-120(s0)
    80000a9c:	45c1                	li	a1,16
    80000a9e:	6388                	ld	a0,0(a5)
    80000aa0:	ac7ff0ef          	jal	80000566 <printint>
      i += 1;
    80000aa4:	002a049b          	addiw	s1,s4,2
    80000aa8:	b5cd                	j	8000098a <printf+0x60>
      printint(va_arg(ap, uint64), 16, 0);
    80000aaa:	f8843783          	ld	a5,-120(s0)
    80000aae:	00878713          	addi	a4,a5,8
    80000ab2:	f8e43423          	sd	a4,-120(s0)
    80000ab6:	4601                	li	a2,0
    80000ab8:	45c1                	li	a1,16
    80000aba:	6388                	ld	a0,0(a5)
    80000abc:	aabff0ef          	jal	80000566 <printint>
      i += 2;
    80000ac0:	003a049b          	addiw	s1,s4,3
    80000ac4:	b5d9                	j	8000098a <printf+0x60>
    80000ac6:	f466                	sd	s9,40(sp)
      printptr(va_arg(ap, uint64));
    80000ac8:	f8843783          	ld	a5,-120(s0)
    80000acc:	00878713          	addi	a4,a5,8
    80000ad0:	f8e43423          	sd	a4,-120(s0)
    80000ad4:	0007ba83          	ld	s5,0(a5)
  consputc('0');
    80000ad8:	03000513          	li	a0,48
    80000adc:	194000ef          	jal	80000c70 <consputc>
  consputc('x');
    80000ae0:	07800513          	li	a0,120
    80000ae4:	18c000ef          	jal	80000c70 <consputc>
    80000ae8:	4a41                	li	s4,16
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    80000aea:	00002c97          	auipc	s9,0x2
    80000aee:	ca6c8c93          	addi	s9,s9,-858 # 80002790 <digits>
    80000af2:	03cad793          	srli	a5,s5,0x3c
    80000af6:	97e6                	add	a5,a5,s9
    80000af8:	0007c503          	lbu	a0,0(a5)
    80000afc:	174000ef          	jal	80000c70 <consputc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    80000b00:	0a92                	slli	s5,s5,0x4
    80000b02:	3a7d                	addiw	s4,s4,-1
    80000b04:	fe0a17e3          	bnez	s4,80000af2 <printf+0x1c8>
    80000b08:	7ca2                	ld	s9,40(sp)
    80000b0a:	b541                	j	8000098a <printf+0x60>
    } else if (c0 == 'c') {
      consputc(va_arg(ap, uint));
    80000b0c:	f8843783          	ld	a5,-120(s0)
    80000b10:	00878713          	addi	a4,a5,8
    80000b14:	f8e43423          	sd	a4,-120(s0)
    80000b18:	4388                	lw	a0,0(a5)
    80000b1a:	156000ef          	jal	80000c70 <consputc>
    80000b1e:	b5b5                	j	8000098a <printf+0x60>
    } else if (c0 == 's') {
      if ((s = va_arg(ap, char *)) == 0)
    80000b20:	f8843783          	ld	a5,-120(s0)
    80000b24:	00878713          	addi	a4,a5,8
    80000b28:	f8e43423          	sd	a4,-120(s0)
    80000b2c:	0007ba03          	ld	s4,0(a5)
    80000b30:	000a0d63          	beqz	s4,80000b4a <printf+0x220>
        s = "(null)";
      for (; *s; s++)
    80000b34:	000a4503          	lbu	a0,0(s4)
    80000b38:	e40509e3          	beqz	a0,8000098a <printf+0x60>
        consputc(*s);
    80000b3c:	134000ef          	jal	80000c70 <consputc>
      for (; *s; s++)
    80000b40:	0a05                	addi	s4,s4,1
    80000b42:	000a4503          	lbu	a0,0(s4)
    80000b46:	f97d                	bnez	a0,80000b3c <printf+0x212>
    80000b48:	b589                	j	8000098a <printf+0x60>
        s = "(null)";
    80000b4a:	00002a17          	auipc	s4,0x2
    80000b4e:	9c6a0a13          	addi	s4,s4,-1594 # 80002510 <etext+0x510>
      for (; *s; s++)
    80000b52:	02800513          	li	a0,40
    80000b56:	b7dd                	j	80000b3c <printf+0x212>
    } else if (c0 == '%') {
      consputc('%');
    80000b58:	8556                	mv	a0,s5
    80000b5a:	116000ef          	jal	80000c70 <consputc>
    80000b5e:	b535                	j	8000098a <printf+0x60>
    80000b60:	74a6                	ld	s1,104(sp)
    80000b62:	69e6                	ld	s3,88(sp)
    80000b64:	6a46                	ld	s4,80(sp)
    80000b66:	6aa6                	ld	s5,72(sp)
    80000b68:	6b06                	ld	s6,64(sp)
    80000b6a:	7be2                	ld	s7,56(sp)
    80000b6c:	7c42                	ld	s8,48(sp)
    80000b6e:	7d02                	ld	s10,32(sp)
    80000b70:	6de2                	ld	s11,24(sp)
    }
  }
  va_end(ap);

  return 0;
}
    80000b72:	4501                	li	a0,0
    80000b74:	70e6                	ld	ra,120(sp)
    80000b76:	7446                	ld	s0,112(sp)
    80000b78:	7906                	ld	s2,96(sp)
    80000b7a:	6129                	addi	sp,sp,192
    80000b7c:	8082                	ret
    if (c0 == 'd') {
    80000b7e:	e77a84e3          	beq	s5,s7,800009e6 <printf+0xbc>
    } else if (c0 == 'l' && c1 == 'd') {
    80000b82:	f94a8713          	addi	a4,s5,-108
    80000b86:	00173713          	seqz	a4,a4
    80000b8a:	8636                	mv	a2,a3
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    80000b8c:	4781                	li	a5,0
    80000b8e:	a00d                	j	80000bb0 <printf+0x286>
    } else if (c0 == 'l' && c1 == 'd') {
    80000b90:	f94a8713          	addi	a4,s5,-108
    80000b94:	00173713          	seqz	a4,a4
    c1 = c2 = 0;
    80000b98:	8656                	mv	a2,s5
    80000b9a:	86d6                	mv	a3,s5
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    80000b9c:	f9460793          	addi	a5,a2,-108
    80000ba0:	0017b793          	seqz	a5,a5
    80000ba4:	8ff9                	and	a5,a5,a4
    80000ba6:	f9c68593          	addi	a1,a3,-100
    80000baa:	e199                	bnez	a1,80000bb0 <printf+0x286>
    80000bac:	e4079ee3          	bnez	a5,80000a08 <printf+0xde>
    } else if (c0 == 'u') {
    80000bb0:	e78a8ae3          	beq	s5,s8,80000a24 <printf+0xfa>
    } else if (c0 == 'l' && c1 == 'u') {
    80000bb4:	f8b60593          	addi	a1,a2,-117
    80000bb8:	e199                	bnez	a1,80000bbe <printf+0x294>
    80000bba:	e80712e3          	bnez	a4,80000a3e <printf+0x114>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
    80000bbe:	f8b68593          	addi	a1,a3,-117
    80000bc2:	e199                	bnez	a1,80000bc8 <printf+0x29e>
    80000bc4:	e8079be3          	bnez	a5,80000a5a <printf+0x130>
    } else if (c0 == 'x') {
    80000bc8:	ebaa87e3          	beq	s5,s10,80000a76 <printf+0x14c>
    } else if (c0 == 'l' && c1 == 'x') {
    80000bcc:	f8860613          	addi	a2,a2,-120
    80000bd0:	e219                	bnez	a2,80000bd6 <printf+0x2ac>
    80000bd2:	ea071fe3          	bnez	a4,80000a90 <printf+0x166>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
    80000bd6:	f8868693          	addi	a3,a3,-120
    80000bda:	e299                	bnez	a3,80000be0 <printf+0x2b6>
    80000bdc:	ec0797e3          	bnez	a5,80000aaa <printf+0x180>
    } else if (c0 == 'p') {
    80000be0:	efba83e3          	beq	s5,s11,80000ac6 <printf+0x19c>
    } else if (c0 == 'c') {
    80000be4:	06300793          	li	a5,99
    80000be8:	f2fa82e3          	beq	s5,a5,80000b0c <printf+0x1e2>
    } else if (c0 == 's') {
    80000bec:	07300793          	li	a5,115
    80000bf0:	f2fa88e3          	beq	s5,a5,80000b20 <printf+0x1f6>
    } else if (c0 == '%') {
    80000bf4:	02500793          	li	a5,37
    80000bf8:	f6fa80e3          	beq	s5,a5,80000b58 <printf+0x22e>
    } else if (c0 == 0) {
    80000bfc:	000a8a63          	beqz	s5,80000c10 <printf+0x2e6>
      consputc('%');
    80000c00:	02500513          	li	a0,37
    80000c04:	06c000ef          	jal	80000c70 <consputc>
      consputc(c0);
    80000c08:	8556                	mv	a0,s5
    80000c0a:	066000ef          	jal	80000c70 <consputc>
    80000c0e:	bbb5                	j	8000098a <printf+0x60>
    80000c10:	74a6                	ld	s1,104(sp)
    80000c12:	69e6                	ld	s3,88(sp)
    80000c14:	6a46                	ld	s4,80(sp)
    80000c16:	6aa6                	ld	s5,72(sp)
    80000c18:	6b06                	ld	s6,64(sp)
    80000c1a:	7be2                	ld	s7,56(sp)
    80000c1c:	7c42                	ld	s8,48(sp)
    80000c1e:	7d02                	ld	s10,32(sp)
    80000c20:	6de2                	ld	s11,24(sp)
    80000c22:	bf81                	j	80000b72 <printf+0x248>

0000000080000c24 <panic>:

void panic(char *s) {
    80000c24:	1101                	addi	sp,sp,-32
    80000c26:	ec06                	sd	ra,24(sp)
    80000c28:	e822                	sd	s0,16(sp)
    80000c2a:	e426                	sd	s1,8(sp)
    80000c2c:	e04a                	sd	s2,0(sp)
    80000c2e:	1000                	addi	s0,sp,32
    80000c30:	892a                	mv	s2,a0
  panicking = 1;
    80000c32:	4485                	li	s1,1
    80000c34:	00002797          	auipc	a5,0x2
    80000c38:	b897a023          	sw	s1,-1152(a5) # 800027b4 <panicking>
  printf("panic: ");
    80000c3c:	00002517          	auipc	a0,0x2
    80000c40:	8dc50513          	addi	a0,a0,-1828 # 80002518 <etext+0x518>
    80000c44:	ce7ff0ef          	jal	8000092a <printf>
  printf("%s\n", s);
    80000c48:	85ca                	mv	a1,s2
    80000c4a:	00001517          	auipc	a0,0x1
    80000c4e:	42e50513          	addi	a0,a0,1070 # 80002078 <etext+0x78>
    80000c52:	cd9ff0ef          	jal	8000092a <printf>
  panicked = 1;
    80000c56:	00002797          	auipc	a5,0x2
    80000c5a:	b497ad23          	sw	s1,-1190(a5) # 800027b0 <panicked>
  for (;;)
    80000c5e:	a001                	j	80000c5e <panic+0x3a>

0000000080000c60 <consoleputc>:
#include "def.h"
void consoleputc(int) {}
    80000c60:	1141                	addi	sp,sp,-16
    80000c62:	e406                	sd	ra,8(sp)
    80000c64:	e022                	sd	s0,0(sp)
    80000c66:	0800                	addi	s0,sp,16
    80000c68:	60a2                	ld	ra,8(sp)
    80000c6a:	6402                	ld	s0,0(sp)
    80000c6c:	0141                	addi	sp,sp,16
    80000c6e:	8082                	ret

0000000080000c70 <consputc>:

void consputc(int c) { uart_putc(c); }
    80000c70:	1141                	addi	sp,sp,-16
    80000c72:	e406                	sd	ra,8(sp)
    80000c74:	e022                	sd	s0,0(sp)
    80000c76:	0800                	addi	s0,sp,16
    80000c78:	0ff57513          	zext.b	a0,a0
    80000c7c:	57a000ef          	jal	800011f6 <uart_putc>
    80000c80:	60a2                	ld	ra,8(sp)
    80000c82:	6402                	ld	s0,0(sp)
    80000c84:	0141                	addi	sp,sp,16
    80000c86:	8082                	ret

0000000080000c88 <consputs>:
    80000c88:	1141                	addi	sp,sp,-16
    80000c8a:	e406                	sd	ra,8(sp)
    80000c8c:	e022                	sd	s0,0(sp)
    80000c8e:	0800                	addi	s0,sp,16
    80000c90:	58e000ef          	jal	8000121e <uart_puts>
    80000c94:	60a2                	ld	ra,8(sp)
    80000c96:	6402                	ld	s0,0(sp)
    80000c98:	0141                	addi	sp,sp,16
    80000c9a:	8082                	ret

0000000080000c9c <memset>:
#include "types.h"

void*
memset(void *dst, int c, uint n)
{
    80000c9c:	1141                	addi	sp,sp,-16
    80000c9e:	e406                	sd	ra,8(sp)
    80000ca0:	e022                	sd	s0,0(sp)
    80000ca2:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
    80000ca4:	ca19                	beqz	a2,80000cba <memset+0x1e>
    80000ca6:	87aa                	mv	a5,a0
    80000ca8:	1602                	slli	a2,a2,0x20
    80000caa:	9201                	srli	a2,a2,0x20
    80000cac:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    80000cb0:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
    80000cb4:	0785                	addi	a5,a5,1
    80000cb6:	fee79de3          	bne	a5,a4,80000cb0 <memset+0x14>
  }
  return dst;
    80000cba:	60a2                	ld	ra,8(sp)
    80000cbc:	6402                	ld	s0,0(sp)
    80000cbe:	0141                	addi	sp,sp,16
    80000cc0:	8082                	ret

0000000080000cc2 <walk>:
void kvmmap(pagetable_t kpgtbl, uint64 va, uint64 pa, uint64 sz, int perm) {
  if (mappages(kpgtbl, va, sz, pa, perm) != 0)
    panic("kvmmap");
}

pte_t *walk(pagetable_t pagetable, uint64 va, int alloc) {
    80000cc2:	7139                	addi	sp,sp,-64
    80000cc4:	fc06                	sd	ra,56(sp)
    80000cc6:	f822                	sd	s0,48(sp)
    80000cc8:	f426                	sd	s1,40(sp)
    80000cca:	f04a                	sd	s2,32(sp)
    80000ccc:	ec4e                	sd	s3,24(sp)
    80000cce:	e852                	sd	s4,16(sp)
    80000cd0:	e456                	sd	s5,8(sp)
    80000cd2:	e05a                	sd	s6,0(sp)
    80000cd4:	0080                	addi	s0,sp,64
    80000cd6:	84aa                	mv	s1,a0
    80000cd8:	89ae                	mv	s3,a1
    80000cda:	8b32                	mv	s6,a2
  if (va >= MAXVA)
    80000cdc:	57fd                	li	a5,-1
    80000cde:	83e9                	srli	a5,a5,0x1a
    80000ce0:	4a79                	li	s4,30
    panic("walk");

  for (int level = 2; level > 0; level--) {
    80000ce2:	4ab1                	li	s5,12
  if (va >= MAXVA)
    80000ce4:	04b7e263          	bltu	a5,a1,80000d28 <walk+0x66>
    pte_t *pte = &pagetable[PX(level, va)];
    80000ce8:	0149d933          	srl	s2,s3,s4
    80000cec:	1ff97913          	andi	s2,s2,511
    80000cf0:	090e                	slli	s2,s2,0x3
    80000cf2:	9926                	add	s2,s2,s1
    if (*pte & PTE_V) {
    80000cf4:	00093483          	ld	s1,0(s2)
    80000cf8:	0014f793          	andi	a5,s1,1
    80000cfc:	cf85                	beqz	a5,80000d34 <walk+0x72>
      pagetable = (pagetable_t)PTE2PA(*pte);
    80000cfe:	80a9                	srli	s1,s1,0xa
    80000d00:	04b2                	slli	s1,s1,0xc
  for (int level = 2; level > 0; level--) {
    80000d02:	3a5d                	addiw	s4,s4,-9
    80000d04:	ff5a12e3          	bne	s4,s5,80000ce8 <walk+0x26>
        return 0;
      memset(pagetable, 0, PGSIZE);
      *pte = PA2PTE(pagetable) | PTE_V;
    }
  }
  return &pagetable[PX(0, va)];
    80000d08:	00c9d513          	srli	a0,s3,0xc
    80000d0c:	1ff57513          	andi	a0,a0,511
    80000d10:	050e                	slli	a0,a0,0x3
    80000d12:	9526                	add	a0,a0,s1
}
    80000d14:	70e2                	ld	ra,56(sp)
    80000d16:	7442                	ld	s0,48(sp)
    80000d18:	74a2                	ld	s1,40(sp)
    80000d1a:	7902                	ld	s2,32(sp)
    80000d1c:	69e2                	ld	s3,24(sp)
    80000d1e:	6a42                	ld	s4,16(sp)
    80000d20:	6aa2                	ld	s5,8(sp)
    80000d22:	6b02                	ld	s6,0(sp)
    80000d24:	6121                	addi	sp,sp,64
    80000d26:	8082                	ret
    panic("walk");
    80000d28:	00001517          	auipc	a0,0x1
    80000d2c:	7f850513          	addi	a0,a0,2040 # 80002520 <etext+0x520>
    80000d30:	ef5ff0ef          	jal	80000c24 <panic>
      if (!alloc || (pagetable = (pde_t *)kalloc()) == 0)
    80000d34:	020b0263          	beqz	s6,80000d58 <walk+0x96>
    80000d38:	460000ef          	jal	80001198 <kalloc>
    80000d3c:	84aa                	mv	s1,a0
    80000d3e:	d979                	beqz	a0,80000d14 <walk+0x52>
      memset(pagetable, 0, PGSIZE);
    80000d40:	6605                	lui	a2,0x1
    80000d42:	4581                	li	a1,0
    80000d44:	f59ff0ef          	jal	80000c9c <memset>
      *pte = PA2PTE(pagetable) | PTE_V;
    80000d48:	00c4d793          	srli	a5,s1,0xc
    80000d4c:	07aa                	slli	a5,a5,0xa
    80000d4e:	0017e793          	ori	a5,a5,1
    80000d52:	00f93023          	sd	a5,0(s2)
    80000d56:	b775                	j	80000d02 <walk+0x40>
        return 0;
    80000d58:	4501                	li	a0,0
    80000d5a:	bf6d                	j	80000d14 <walk+0x52>

0000000080000d5c <mappages>:

int mappages(pagetable_t pagetable, uint64 va, uint64 size, uint64 pa,
             int perm) {
    80000d5c:	715d                	addi	sp,sp,-80
    80000d5e:	e486                	sd	ra,72(sp)
    80000d60:	e0a2                	sd	s0,64(sp)
    80000d62:	fc26                	sd	s1,56(sp)
    80000d64:	f84a                	sd	s2,48(sp)
    80000d66:	f44e                	sd	s3,40(sp)
    80000d68:	f052                	sd	s4,32(sp)
    80000d6a:	ec56                	sd	s5,24(sp)
    80000d6c:	e85a                	sd	s6,16(sp)
    80000d6e:	e45e                	sd	s7,8(sp)
    80000d70:	0880                	addi	s0,sp,80
  uint64 a, last;
  pte_t *pte;

  if ((va % PGSIZE) != 0)
    80000d72:	03459793          	slli	a5,a1,0x34
    80000d76:	eba1                	bnez	a5,80000dc6 <mappages+0x6a>
    80000d78:	8a2a                	mv	s4,a0
    80000d7a:	8aba                	mv	s5,a4
    panic("mappages: va not aligned");

  if ((size % PGSIZE) != 0)
    80000d7c:	03461793          	slli	a5,a2,0x34
    80000d80:	eba9                	bnez	a5,80000dd2 <mappages+0x76>
    panic("mappages: size not aligned");

  if (size == 0)
    80000d82:	ce31                	beqz	a2,80000dde <mappages+0x82>
    panic("mappages: size shouldn't be zero");

  a = va;
  last = va + size - PGSIZE;
    80000d84:	80060613          	addi	a2,a2,-2048 # 800 <_entry-0x7ffff800>
    80000d88:	80060613          	addi	a2,a2,-2048
    80000d8c:	00b60933          	add	s2,a2,a1
  a = va;
    80000d90:	84ae                	mv	s1,a1
  for (;;) {
    if ((pte = walk(pagetable, a, 1)) == 0)
    80000d92:	4b05                	li	s6,1
    80000d94:	40b689b3          	sub	s3,a3,a1
    if (*pte & PTE_V)
      panic("mappages: remap");
    *pte = PA2PTE(pa) | perm | PTE_V;
    if (a == last)
      break;
    a += PGSIZE;
    80000d98:	6b85                	lui	s7,0x1
    if ((pte = walk(pagetable, a, 1)) == 0)
    80000d9a:	865a                	mv	a2,s6
    80000d9c:	85a6                	mv	a1,s1
    80000d9e:	8552                	mv	a0,s4
    80000da0:	f23ff0ef          	jal	80000cc2 <walk>
    80000da4:	c929                	beqz	a0,80000df6 <mappages+0x9a>
    if (*pte & PTE_V)
    80000da6:	611c                	ld	a5,0(a0)
    80000da8:	8b85                	andi	a5,a5,1
    80000daa:	e3a1                	bnez	a5,80000dea <mappages+0x8e>
    *pte = PA2PTE(pa) | perm | PTE_V;
    80000dac:	013487b3          	add	a5,s1,s3
    80000db0:	83b1                	srli	a5,a5,0xc
    80000db2:	07aa                	slli	a5,a5,0xa
    80000db4:	0157e7b3          	or	a5,a5,s5
    80000db8:	0017e793          	ori	a5,a5,1
    80000dbc:	e11c                	sd	a5,0(a0)
    if (a == last)
    80000dbe:	05248863          	beq	s1,s2,80000e0e <mappages+0xb2>
    a += PGSIZE;
    80000dc2:	94de                	add	s1,s1,s7
    if ((pte = walk(pagetable, a, 1)) == 0)
    80000dc4:	bfd9                	j	80000d9a <mappages+0x3e>
    panic("mappages: va not aligned");
    80000dc6:	00001517          	auipc	a0,0x1
    80000dca:	76250513          	addi	a0,a0,1890 # 80002528 <etext+0x528>
    80000dce:	e57ff0ef          	jal	80000c24 <panic>
    panic("mappages: size not aligned");
    80000dd2:	00001517          	auipc	a0,0x1
    80000dd6:	77650513          	addi	a0,a0,1910 # 80002548 <etext+0x548>
    80000dda:	e4bff0ef          	jal	80000c24 <panic>
    panic("mappages: size shouldn't be zero");
    80000dde:	00001517          	auipc	a0,0x1
    80000de2:	78a50513          	addi	a0,a0,1930 # 80002568 <etext+0x568>
    80000de6:	e3fff0ef          	jal	80000c24 <panic>
      panic("mappages: remap");
    80000dea:	00001517          	auipc	a0,0x1
    80000dee:	7a650513          	addi	a0,a0,1958 # 80002590 <etext+0x590>
    80000df2:	e33ff0ef          	jal	80000c24 <panic>
      return -1;
    80000df6:	557d                	li	a0,-1
    pa += PGSIZE;
  }
  return 0;
}
    80000df8:	60a6                	ld	ra,72(sp)
    80000dfa:	6406                	ld	s0,64(sp)
    80000dfc:	74e2                	ld	s1,56(sp)
    80000dfe:	7942                	ld	s2,48(sp)
    80000e00:	79a2                	ld	s3,40(sp)
    80000e02:	7a02                	ld	s4,32(sp)
    80000e04:	6ae2                	ld	s5,24(sp)
    80000e06:	6b42                	ld	s6,16(sp)
    80000e08:	6ba2                	ld	s7,8(sp)
    80000e0a:	6161                	addi	sp,sp,80
    80000e0c:	8082                	ret
  return 0;
    80000e0e:	4501                	li	a0,0
    80000e10:	b7e5                	j	80000df8 <mappages+0x9c>

0000000080000e12 <kvmmap>:
void kvmmap(pagetable_t kpgtbl, uint64 va, uint64 pa, uint64 sz, int perm) {
    80000e12:	1141                	addi	sp,sp,-16
    80000e14:	e406                	sd	ra,8(sp)
    80000e16:	e022                	sd	s0,0(sp)
    80000e18:	0800                	addi	s0,sp,16
    80000e1a:	87b6                	mv	a5,a3
  if (mappages(kpgtbl, va, sz, pa, perm) != 0)
    80000e1c:	86b2                	mv	a3,a2
    80000e1e:	863e                	mv	a2,a5
    80000e20:	f3dff0ef          	jal	80000d5c <mappages>
    80000e24:	e509                	bnez	a0,80000e2e <kvmmap+0x1c>
}
    80000e26:	60a2                	ld	ra,8(sp)
    80000e28:	6402                	ld	s0,0(sp)
    80000e2a:	0141                	addi	sp,sp,16
    80000e2c:	8082                	ret
    panic("kvmmap");
    80000e2e:	00001517          	auipc	a0,0x1
    80000e32:	77250513          	addi	a0,a0,1906 # 800025a0 <etext+0x5a0>
    80000e36:	defff0ef          	jal	80000c24 <panic>

0000000080000e3a <kvmake>:
pagetable_t kvmake(void) {
    80000e3a:	1101                	addi	sp,sp,-32
    80000e3c:	ec06                	sd	ra,24(sp)
    80000e3e:	e822                	sd	s0,16(sp)
    80000e40:	e426                	sd	s1,8(sp)
    80000e42:	1000                	addi	s0,sp,32
  printf("kvmake called\n");
    80000e44:	00001517          	auipc	a0,0x1
    80000e48:	76450513          	addi	a0,a0,1892 # 800025a8 <etext+0x5a8>
    80000e4c:	adfff0ef          	jal	8000092a <printf>
  kpgtbl = (pagetable_t)kalloc();
    80000e50:	348000ef          	jal	80001198 <kalloc>
    80000e54:	84aa                	mv	s1,a0
  memset(kpgtbl, 0, PGSIZE);
    80000e56:	6605                	lui	a2,0x1
    80000e58:	4581                	li	a1,0
    80000e5a:	e43ff0ef          	jal	80000c9c <memset>
  kvmmap(kpgtbl, UART0, UART0, PGSIZE, PTE_R | PTE_W);
    80000e5e:	4719                	li	a4,6
    80000e60:	6685                	lui	a3,0x1
    80000e62:	10000637          	lui	a2,0x10000
    80000e66:	85b2                	mv	a1,a2
    80000e68:	8526                	mv	a0,s1
    80000e6a:	fa9ff0ef          	jal	80000e12 <kvmmap>
  kvmmap(kpgtbl, VIRTIO0, VIRTIO0, PGSIZE, PTE_R | PTE_W);
    80000e6e:	4719                	li	a4,6
    80000e70:	6685                	lui	a3,0x1
    80000e72:	10001637          	lui	a2,0x10001
    80000e76:	85b2                	mv	a1,a2
    80000e78:	8526                	mv	a0,s1
    80000e7a:	f99ff0ef          	jal	80000e12 <kvmmap>
  kvmmap(kpgtbl, PLIC, PLIC, 0x4000000, PTE_R | PTE_W);
    80000e7e:	4719                	li	a4,6
    80000e80:	040006b7          	lui	a3,0x4000
    80000e84:	0c000637          	lui	a2,0xc000
    80000e88:	85b2                	mv	a1,a2
    80000e8a:	8526                	mv	a0,s1
    80000e8c:	f87ff0ef          	jal	80000e12 <kvmmap>
  kvmmap(kpgtbl, KERNBASE, KERNBASE, (uint64)etext - KERNBASE, PTE_R | PTE_X);
    80000e90:	4729                	li	a4,10
    80000e92:	80001697          	auipc	a3,0x80001
    80000e96:	16e68693          	addi	a3,a3,366 # 2000 <_entry-0x7fffe000>
    80000e9a:	4605                	li	a2,1
    80000e9c:	067e                	slli	a2,a2,0x1f
    80000e9e:	85b2                	mv	a1,a2
    80000ea0:	8526                	mv	a0,s1
    80000ea2:	f71ff0ef          	jal	80000e12 <kvmmap>
  kvmmap(kpgtbl, (uint64)etext, (uint64)etext, PHYSTOP - (uint64)etext,
    80000ea6:	4719                	li	a4,6
    80000ea8:	00001697          	auipc	a3,0x1
    80000eac:	15868693          	addi	a3,a3,344 # 80002000 <etext>
    80000eb0:	47c5                	li	a5,17
    80000eb2:	07ee                	slli	a5,a5,0x1b
    80000eb4:	40d786b3          	sub	a3,a5,a3
    80000eb8:	00001617          	auipc	a2,0x1
    80000ebc:	14860613          	addi	a2,a2,328 # 80002000 <etext>
    80000ec0:	85b2                	mv	a1,a2
    80000ec2:	8526                	mv	a0,s1
    80000ec4:	f4fff0ef          	jal	80000e12 <kvmmap>
           printf("kvmake return\n");
    80000ec8:	00001517          	auipc	a0,0x1
    80000ecc:	6f050513          	addi	a0,a0,1776 # 800025b8 <etext+0x5b8>
    80000ed0:	a5bff0ef          	jal	8000092a <printf>
}
    80000ed4:	8526                	mv	a0,s1
    80000ed6:	60e2                	ld	ra,24(sp)
    80000ed8:	6442                	ld	s0,16(sp)
    80000eda:	64a2                	ld	s1,8(sp)
    80000edc:	6105                	addi	sp,sp,32
    80000ede:	8082                	ret

0000000080000ee0 <kvminit>:

void kvminit(void) {
    80000ee0:	1141                	addi	sp,sp,-16
    80000ee2:	e406                	sd	ra,8(sp)
    80000ee4:	e022                	sd	s0,0(sp)
    80000ee6:	0800                	addi	s0,sp,16
    printf("kvminit called\n");
    80000ee8:	00001517          	auipc	a0,0x1
    80000eec:	6e050513          	addi	a0,a0,1760 # 800025c8 <etext+0x5c8>
    80000ef0:	a3bff0ef          	jal	8000092a <printf>
  kernel_pagetable = kvmake();
    80000ef4:	f47ff0ef          	jal	80000e3a <kvmake>
    80000ef8:	00002797          	auipc	a5,0x2
    80000efc:	8ca7b023          	sd	a0,-1856(a5) # 800027b8 <kernel_pagetable>
}
    80000f00:	60a2                	ld	ra,8(sp)
    80000f02:	6402                	ld	s0,0(sp)
    80000f04:	0141                	addi	sp,sp,16
    80000f06:	8082                	ret

0000000080000f08 <dump_pagetable>:

void dump_pagetable(pagetable_t pagetable,int level)
{
    80000f08:	7159                	addi	sp,sp,-112
    80000f0a:	f486                	sd	ra,104(sp)
    80000f0c:	f0a2                	sd	s0,96(sp)
    80000f0e:	eca6                	sd	s1,88(sp)
    80000f10:	e8ca                	sd	s2,80(sp)
    80000f12:	e4ce                	sd	s3,72(sp)
    80000f14:	e0d2                	sd	s4,64(sp)
    80000f16:	fc56                	sd	s5,56(sp)
    80000f18:	f85a                	sd	s6,48(sp)
    80000f1a:	f45e                	sd	s7,40(sp)
    80000f1c:	f062                	sd	s8,32(sp)
    80000f1e:	ec66                	sd	s9,24(sp)
    80000f20:	e86a                	sd	s10,16(sp)
    80000f22:	e46e                	sd	s11,8(sp)
    80000f24:	1880                	addi	s0,sp,112
    80000f26:	8c2e                	mv	s8,a1
    for(int i=0;i<512;i++)
    80000f28:	89aa                	mv	s3,a0
    80000f2a:	4901                	li	s2,0
    {
        pte_t pte=pagetable[i];
        if(pte & PTE_V)
        {
        for(int j=level;j<2;j++)
    80000f2c:	4c85                	li	s9,1
            printf("  ");
        printf("%d: pte %p pa %p\n",i,(void*)pte,(void*)PTE2PA(pte));
    80000f2e:	00001d17          	auipc	s10,0x1
    80000f32:	6b2d0d13          	addi	s10,s10,1714 # 800025e0 <etext+0x5e0>
            printf("  ");
    80000f36:	00001b17          	auipc	s6,0x1
    80000f3a:	6a2b0b13          	addi	s6,s6,1698 # 800025d8 <etext+0x5d8>
        for(int j=level;j<2;j++)
    80000f3e:	4a89                	li	s5,2
        if(level<2)
        {
            pagetable_t next=(pagetable_t)PTE2PA(pte);
            dump_pagetable(next,level-1);
    80000f40:	fff58d9b          	addiw	s11,a1,-1
    for(int i=0;i<512;i++)
    80000f44:	20000b93          	li	s7,512
    80000f48:	a829                	j	80000f62 <dump_pagetable+0x5a>
        printf("%d: pte %p pa %p\n",i,(void*)pte,(void*)PTE2PA(pte));
    80000f4a:	00aa5693          	srli	a3,s4,0xa
    80000f4e:	06b2                	slli	a3,a3,0xc
    80000f50:	8652                	mv	a2,s4
    80000f52:	85ca                	mv	a1,s2
    80000f54:	856a                	mv	a0,s10
    80000f56:	9d5ff0ef          	jal	8000092a <printf>
    for(int i=0;i<512;i++)
    80000f5a:	2905                	addiw	s2,s2,1
    80000f5c:	09a1                	addi	s3,s3,8
    80000f5e:	03790e63          	beq	s2,s7,80000f9a <dump_pagetable+0x92>
        pte_t pte=pagetable[i];
    80000f62:	0009ba03          	ld	s4,0(s3)
        if(pte & PTE_V)
    80000f66:	001a7793          	andi	a5,s4,1
    80000f6a:	dbe5                	beqz	a5,80000f5a <dump_pagetable+0x52>
        for(int j=level;j<2;j++)
    80000f6c:	fd8ccfe3          	blt	s9,s8,80000f4a <dump_pagetable+0x42>
    80000f70:	84e2                	mv	s1,s8
            printf("  ");
    80000f72:	855a                	mv	a0,s6
    80000f74:	9b7ff0ef          	jal	8000092a <printf>
        for(int j=level;j<2;j++)
    80000f78:	2485                	addiw	s1,s1,1
    80000f7a:	ff549ce3          	bne	s1,s5,80000f72 <dump_pagetable+0x6a>
        printf("%d: pte %p pa %p\n",i,(void*)pte,(void*)PTE2PA(pte));
    80000f7e:	00aa5493          	srli	s1,s4,0xa
    80000f82:	04b2                	slli	s1,s1,0xc
    80000f84:	86a6                	mv	a3,s1
    80000f86:	8652                	mv	a2,s4
    80000f88:	85ca                	mv	a1,s2
    80000f8a:	856a                	mv	a0,s10
    80000f8c:	99fff0ef          	jal	8000092a <printf>
            dump_pagetable(next,level-1);
    80000f90:	85ee                	mv	a1,s11
    80000f92:	8526                	mv	a0,s1
    80000f94:	f75ff0ef          	jal	80000f08 <dump_pagetable>
    80000f98:	b7c9                	j	80000f5a <dump_pagetable+0x52>
        }
        }
    }
}
    80000f9a:	70a6                	ld	ra,104(sp)
    80000f9c:	7406                	ld	s0,96(sp)
    80000f9e:	64e6                	ld	s1,88(sp)
    80000fa0:	6946                	ld	s2,80(sp)
    80000fa2:	69a6                	ld	s3,72(sp)
    80000fa4:	6a06                	ld	s4,64(sp)
    80000fa6:	7ae2                	ld	s5,56(sp)
    80000fa8:	7b42                	ld	s6,48(sp)
    80000faa:	7ba2                	ld	s7,40(sp)
    80000fac:	7c02                	ld	s8,32(sp)
    80000fae:	6ce2                	ld	s9,24(sp)
    80000fb0:	6d42                	ld	s10,16(sp)
    80000fb2:	6da2                	ld	s11,8(sp)
    80000fb4:	6165                	addi	sp,sp,112
    80000fb6:	8082                	ret

0000000080000fb8 <dump_kernel_pagetable>:

void dump_kernel_pagetable()
{
    80000fb8:	1141                	addi	sp,sp,-16
    80000fba:	e406                	sd	ra,8(sp)
    80000fbc:	e022                	sd	s0,0(sp)
    80000fbe:	0800                	addi	s0,sp,16
    printf("kernel pagetable:\n");
    80000fc0:	00001517          	auipc	a0,0x1
    80000fc4:	63850513          	addi	a0,a0,1592 # 800025f8 <etext+0x5f8>
    80000fc8:	963ff0ef          	jal	8000092a <printf>
    dump_pagetable(kernel_pagetable,2);
    80000fcc:	4589                	li	a1,2
    80000fce:	00001517          	auipc	a0,0x1
    80000fd2:	7ea53503          	ld	a0,2026(a0) # 800027b8 <kernel_pagetable>
    80000fd6:	f33ff0ef          	jal	80000f08 <dump_pagetable>
}
    80000fda:	60a2                	ld	ra,8(sp)
    80000fdc:	6402                	ld	s0,0(sp)
    80000fde:	0141                	addi	sp,sp,16
    80000fe0:	8082                	ret

0000000080000fe2 <kvminithart>:

void
kvminithart()
{
    80000fe2:	1141                	addi	sp,sp,-16
    80000fe4:	e406                	sd	ra,8(sp)
    80000fe6:	e022                	sd	s0,0(sp)
    80000fe8:	0800                	addi	s0,sp,16
  printf("kvminithart called\n");
    80000fea:	00001517          	auipc	a0,0x1
    80000fee:	62650513          	addi	a0,a0,1574 # 80002610 <etext+0x610>
    80000ff2:	939ff0ef          	jal	8000092a <printf>
  asm volatile("sfence.vma zero, zero");
    80000ff6:	12000073          	sfence.vma
  // wait for any previous writes to the page table memory to finish.
  sfence_vma();

  w_satp(MAKE_SATP(kernel_pagetable));
    80000ffa:	00001797          	auipc	a5,0x1
    80000ffe:	7be7b783          	ld	a5,1982(a5) # 800027b8 <kernel_pagetable>
    80001002:	83b1                	srli	a5,a5,0xc
    80001004:	577d                	li	a4,-1
    80001006:	177e                	slli	a4,a4,0x3f
    80001008:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r"(satp));
    8000100a:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma zero, zero");
    8000100e:	12000073          	sfence.vma

  // flush stale entries from the TLB.
  sfence_vma();
}
    80001012:	60a2                	ld	ra,8(sp)
    80001014:	6402                	ld	s0,0(sp)
    80001016:	0141                	addi	sp,sp,16
    80001018:	8082                	ret

000000008000101a <uvmcreate>:

pagetable_t uvmcreate()
{
    8000101a:	1101                	addi	sp,sp,-32
    8000101c:	ec06                	sd	ra,24(sp)
    8000101e:	e822                	sd	s0,16(sp)
    80001020:	e426                	sd	s1,8(sp)
    80001022:	1000                	addi	s0,sp,32
  pagetable_t pagetable;
  pagetable=(pagetable_t)kalloc();
    80001024:	174000ef          	jal	80001198 <kalloc>
    80001028:	84aa                	mv	s1,a0
  if(pagetable==0)
    8000102a:	c509                	beqz	a0,80001034 <uvmcreate+0x1a>
  {
    return 0;
  }
  memset(pagetable,0,PGSIZE);
    8000102c:	6605                	lui	a2,0x1
    8000102e:	4581                	li	a1,0
    80001030:	c6dff0ef          	jal	80000c9c <memset>
  return pagetable;
    80001034:	8526                	mv	a0,s1
    80001036:	60e2                	ld	ra,24(sp)
    80001038:	6442                	ld	s0,16(sp)
    8000103a:	64a2                	ld	s1,8(sp)
    8000103c:	6105                	addi	sp,sp,32
    8000103e:	8082                	ret

0000000080001040 <kfree>:
  printf("PHYSTOP = %p\n", (void *)PHYSTOP);
  freerange(end, (void *)PHYSTOP);
  printf("kinit completed\n");
}

void kfree(void *pa) {
    80001040:	1101                	addi	sp,sp,-32
    80001042:	ec06                	sd	ra,24(sp)
    80001044:	e822                	sd	s0,16(sp)
    80001046:	e426                	sd	s1,8(sp)
    80001048:	1000                	addi	s0,sp,32
  struct run *r;

  if (((uint64)pa % PGSIZE) != 0 || (char *)pa < end || (uint64)pa >= PHYSTOP)
    8000104a:	00002797          	auipc	a5,0x2
    8000104e:	78678793          	addi	a5,a5,1926 # 800037d0 <__bss_end>
    80001052:	00f53733          	sltu	a4,a0,a5
    80001056:	47c5                	li	a5,17
    80001058:	07ee                	slli	a5,a5,0x1b
    8000105a:	17fd                	addi	a5,a5,-1
    8000105c:	00a7b7b3          	sltu	a5,a5,a0
    80001060:	8fd9                	or	a5,a5,a4
    80001062:	e78d                	bnez	a5,8000108c <kfree+0x4c>
    80001064:	84aa                	mv	s1,a0
    80001066:	03451793          	slli	a5,a0,0x34
    8000106a:	e38d                	bnez	a5,8000108c <kfree+0x4c>
    panic("kfree:wrong address to free\n");

  // Fill with junk to catch dangling refs.
  memset(pa, 1, PGSIZE);
    8000106c:	6605                	lui	a2,0x1
    8000106e:	4585                	li	a1,1
    80001070:	c2dff0ef          	jal	80000c9c <memset>

  r = (struct run *)pa;

  r->next = kmem.freelist;
    80001074:	00001797          	auipc	a5,0x1
    80001078:	74c78793          	addi	a5,a5,1868 # 800027c0 <kmem>
    8000107c:	6398                	ld	a4,0(a5)
    8000107e:	e098                	sd	a4,0(s1)
  kmem.freelist = r;
    80001080:	e384                	sd	s1,0(a5)
}
    80001082:	60e2                	ld	ra,24(sp)
    80001084:	6442                	ld	s0,16(sp)
    80001086:	64a2                	ld	s1,8(sp)
    80001088:	6105                	addi	sp,sp,32
    8000108a:	8082                	ret
    panic("kfree:wrong address to free\n");
    8000108c:	00001517          	auipc	a0,0x1
    80001090:	59c50513          	addi	a0,a0,1436 # 80002628 <etext+0x628>
    80001094:	b91ff0ef          	jal	80000c24 <panic>

0000000080001098 <freerange>:

void freerange(void *pa_start, void *pa_end) {
    80001098:	7179                	addi	sp,sp,-48
    8000109a:	f406                	sd	ra,40(sp)
    8000109c:	f022                	sd	s0,32(sp)
    8000109e:	ec26                	sd	s1,24(sp)
    800010a0:	e84a                	sd	s2,16(sp)
    800010a2:	1800                	addi	s0,sp,48
    800010a4:	84aa                	mv	s1,a0
    800010a6:	892e                	mv	s2,a1
  printf("freerange:pa_start: %p \n", pa_start);
    800010a8:	85aa                	mv	a1,a0
    800010aa:	00001517          	auipc	a0,0x1
    800010ae:	59e50513          	addi	a0,a0,1438 # 80002648 <etext+0x648>
    800010b2:	879ff0ef          	jal	8000092a <printf>
  printf("freerange:pa_end: %p \n", pa_end);
    800010b6:	85ca                	mv	a1,s2
    800010b8:	00001517          	auipc	a0,0x1
    800010bc:	5b050513          	addi	a0,a0,1456 # 80002668 <etext+0x668>
    800010c0:	86bff0ef          	jal	8000092a <printf>
  char *p;
  p = (char *)PGROUNDUP((uint64)pa_start);
    800010c4:	6785                	lui	a5,0x1
    800010c6:	fff78713          	addi	a4,a5,-1 # fff <_entry-0x7ffff001>
    800010ca:	94ba                	add	s1,s1,a4
    800010cc:	777d                	lui	a4,0xfffff
    800010ce:	8cf9                	and	s1,s1,a4
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    800010d0:	94be                	add	s1,s1,a5
    800010d2:	00996f63          	bltu	s2,s1,800010f0 <freerange+0x58>
    800010d6:	e44e                	sd	s3,8(sp)
    800010d8:	e052                	sd	s4,0(sp)
    kfree(p);
    800010da:	8a3a                	mv	s4,a4
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    800010dc:	89be                	mv	s3,a5
    kfree(p);
    800010de:	01448533          	add	a0,s1,s4
    800010e2:	f5fff0ef          	jal	80001040 <kfree>
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    800010e6:	94ce                	add	s1,s1,s3
    800010e8:	fe997be3          	bgeu	s2,s1,800010de <freerange+0x46>
    800010ec:	69a2                	ld	s3,8(sp)
    800010ee:	6a02                	ld	s4,0(sp)
  }
  printf("freerange completed\n");
    800010f0:	00001517          	auipc	a0,0x1
    800010f4:	59050513          	addi	a0,a0,1424 # 80002680 <etext+0x680>
    800010f8:	833ff0ef          	jal	8000092a <printf>
}
    800010fc:	70a2                	ld	ra,40(sp)
    800010fe:	7402                	ld	s0,32(sp)
    80001100:	64e2                	ld	s1,24(sp)
    80001102:	6942                	ld	s2,16(sp)
    80001104:	6145                	addi	sp,sp,48
    80001106:	8082                	ret

0000000080001108 <kinit>:
void kinit() {
    80001108:	1141                	addi	sp,sp,-16
    8000110a:	e406                	sd	ra,8(sp)
    8000110c:	e022                	sd	s0,0(sp)
    8000110e:	0800                	addi	s0,sp,16
  printf("end is %p\n", end);
    80001110:	00002597          	auipc	a1,0x2
    80001114:	6c058593          	addi	a1,a1,1728 # 800037d0 <__bss_end>
    80001118:	00001517          	auipc	a0,0x1
    8000111c:	58050513          	addi	a0,a0,1408 # 80002698 <etext+0x698>
    80001120:	80bff0ef          	jal	8000092a <printf>
  printf("PHYSTOP is %p\n", (void *)PHYSTOP);
    80001124:	45c5                	li	a1,17
    80001126:	05ee                	slli	a1,a1,0x1b
    80001128:	00001517          	auipc	a0,0x1
    8000112c:	58050513          	addi	a0,a0,1408 # 800026a8 <etext+0x6a8>
    80001130:	ffaff0ef          	jal	8000092a <printf>
  printf("kinit called\n");
    80001134:	00001517          	auipc	a0,0x1
    80001138:	58450513          	addi	a0,a0,1412 # 800026b8 <etext+0x6b8>
    8000113c:	feeff0ef          	jal	8000092a <printf>

static inline uint64
r_satp()
{
  uint64 x;
  asm volatile("csrr %0, satp" : "=r" (x) );
    80001140:	180025f3          	csrr	a1,satp
  printf("satp = 0x%lx\n", r_satp());
    80001144:	00001517          	auipc	a0,0x1
    80001148:	58450513          	addi	a0,a0,1412 # 800026c8 <etext+0x6c8>
    8000114c:	fdeff0ef          	jal	8000092a <printf>
  printf("kernel_pagetable = %p\n", kernel_pagetable);
    80001150:	00001597          	auipc	a1,0x1
    80001154:	6685b583          	ld	a1,1640(a1) # 800027b8 <kernel_pagetable>
    80001158:	00001517          	auipc	a0,0x1
    8000115c:	58050513          	addi	a0,a0,1408 # 800026d8 <etext+0x6d8>
    80001160:	fcaff0ef          	jal	8000092a <printf>
  printf("PHYSTOP = %p\n", (void *)PHYSTOP);
    80001164:	45c5                	li	a1,17
    80001166:	05ee                	slli	a1,a1,0x1b
    80001168:	00001517          	auipc	a0,0x1
    8000116c:	58850513          	addi	a0,a0,1416 # 800026f0 <etext+0x6f0>
    80001170:	fbaff0ef          	jal	8000092a <printf>
  freerange(end, (void *)PHYSTOP);
    80001174:	45c5                	li	a1,17
    80001176:	05ee                	slli	a1,a1,0x1b
    80001178:	00002517          	auipc	a0,0x2
    8000117c:	65850513          	addi	a0,a0,1624 # 800037d0 <__bss_end>
    80001180:	f19ff0ef          	jal	80001098 <freerange>
  printf("kinit completed\n");
    80001184:	00001517          	auipc	a0,0x1
    80001188:	57c50513          	addi	a0,a0,1404 # 80002700 <etext+0x700>
    8000118c:	f9eff0ef          	jal	8000092a <printf>
}
    80001190:	60a2                	ld	ra,8(sp)
    80001192:	6402                	ld	s0,0(sp)
    80001194:	0141                	addi	sp,sp,16
    80001196:	8082                	ret

0000000080001198 <kalloc>:

// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
void *kalloc(void) {
    80001198:	1101                	addi	sp,sp,-32
    8000119a:	ec06                	sd	ra,24(sp)
    8000119c:	e822                	sd	s0,16(sp)
    8000119e:	e426                	sd	s1,8(sp)
    800011a0:	1000                	addi	s0,sp,32
  struct run *r;

  r = kmem.freelist;
    800011a2:	00001497          	auipc	s1,0x1
    800011a6:	61e4b483          	ld	s1,1566(s1) # 800027c0 <kmem>
  if (r)
    800011aa:	c899                	beqz	s1,800011c0 <kalloc+0x28>
    kmem.freelist = r->next;
    800011ac:	609c                	ld	a5,0(s1)
    800011ae:	00001717          	auipc	a4,0x1
    800011b2:	60f73923          	sd	a5,1554(a4) # 800027c0 <kmem>

  if (r)
    memset((char *)r, 5, PGSIZE); // fill with junk
    800011b6:	6605                	lui	a2,0x1
    800011b8:	4595                	li	a1,5
    800011ba:	8526                	mv	a0,s1
    800011bc:	ae1ff0ef          	jal	80000c9c <memset>
  return (void *)r;
}
    800011c0:	8526                	mv	a0,s1
    800011c2:	60e2                	ld	ra,24(sp)
    800011c4:	6442                	ld	s0,16(sp)
    800011c6:	64a2                	ld	s1,8(sp)
    800011c8:	6105                	addi	sp,sp,32
    800011ca:	8082                	ret

00000000800011cc <__assert_fail>:
#pragma once
#include "def.h"

void __assert_fail(const char *expr, const char *file, int line,
                   const char *func) {
    800011cc:	1141                	addi	sp,sp,-16
    800011ce:	e406                	sd	ra,8(sp)
    800011d0:	e022                	sd	s0,0(sp)
    800011d2:	0800                	addi	s0,sp,16
    800011d4:	872e                	mv	a4,a1
    800011d6:	87b2                	mv	a5,a2
  printf_color(BLUE, "Assertion failed: (%s), function %s, file %s, line %d.\n",
    800011d8:	862a                	mv	a2,a0
    800011da:	00001597          	auipc	a1,0x1
    800011de:	53e58593          	addi	a1,a1,1342 # 80002718 <etext+0x718>
    800011e2:	02200513          	li	a0,34
    800011e6:	dc2ff0ef          	jal	800007a8 <printf_color>
               expr, func, file, line);
  panic("assertion failed");
    800011ea:	00001517          	auipc	a0,0x1
    800011ee:	56650513          	addi	a0,a0,1382 # 80002750 <etext+0x750>
    800011f2:	a33ff0ef          	jal	80000c24 <panic>

00000000800011f6 <uart_putc>:

static inline volatile unsigned char *reg(unsigned long base, int offset) {
  return (volatile unsigned char *)(base + offset);
}

void uart_putc(char c) {
    800011f6:	1141                	addi	sp,sp,-16
    800011f8:	e406                	sd	ra,8(sp)
    800011fa:	e022                	sd	s0,0(sp)
    800011fc:	0800                	addi	s0,sp,16
  // 等待直到 UART 发送缓冲区空闲
  while ((*reg(UART0, LSR_OFFSET) & LSR_TX_IDLE) == 0)
    800011fe:	10000737          	lui	a4,0x10000
    80001202:	0715                	addi	a4,a4,5 # 10000005 <_entry-0x6ffffffb>
    80001204:	00074783          	lbu	a5,0(a4)
    80001208:	0207f793          	andi	a5,a5,32
    8000120c:	dfe5                	beqz	a5,80001204 <uart_putc+0xe>
    ;
  // 将字符写入 UART 发送缓冲区
  *reg(UART0, THR_OFFSET) = c;
    8000120e:	100007b7          	lui	a5,0x10000
    80001212:	00a78023          	sb	a0,0(a5) # 10000000 <_entry-0x70000000>
}
    80001216:	60a2                	ld	ra,8(sp)
    80001218:	6402                	ld	s0,0(sp)
    8000121a:	0141                	addi	sp,sp,16
    8000121c:	8082                	ret

000000008000121e <uart_puts>:

void uart_puts(const char *s) {
    8000121e:	1101                	addi	sp,sp,-32
    80001220:	ec06                	sd	ra,24(sp)
    80001222:	e822                	sd	s0,16(sp)
    80001224:	e426                	sd	s1,8(sp)
    80001226:	1000                	addi	s0,sp,32
    80001228:	84aa                	mv	s1,a0
  while (*s) {
    8000122a:	00054503          	lbu	a0,0(a0)
    8000122e:	c519                	beqz	a0,8000123c <uart_puts+0x1e>
    uart_putc(*s++);
    80001230:	0485                	addi	s1,s1,1
    80001232:	fc5ff0ef          	jal	800011f6 <uart_putc>
  while (*s) {
    80001236:	0004c503          	lbu	a0,0(s1)
    8000123a:	f97d                	bnez	a0,80001230 <uart_puts+0x12>
  }
    8000123c:	60e2                	ld	ra,24(sp)
    8000123e:	6442                	ld	s0,16(sp)
    80001240:	64a2                	ld	s1,8(sp)
    80001242:	6105                	addi	sp,sp,32
    80001244:	8082                	ret
	...
