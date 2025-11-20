
kernel/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:




# set sp
la sp, stack0 
    80000000:	00003117          	auipc	sp,0x3
    80000004:	e5010113          	addi	sp,sp,-432 # 80002e50 <stack0>
li a0,1024*4
    80000008:	6505                	lui	a0,0x1
add sp,sp,a0
    8000000a:	912a                	add	sp,sp,a0

call start
    8000000c:	23e000ef          	jal	8000024a <start>

0000000080000010 <spin>:
spin:
j spin
    80000010:	a001                	j	80000010 <spin>

0000000080000012 <check_sstc_status>:
__attribute__((aligned(16))) char stack0[4096];

void main();

void check_sstc_status()
{
    80000012:	1141                	addi	sp,sp,-16
    80000014:	e406                	sd	ra,8(sp)
    80000016:	e022                	sd	s0,0(sp)
    80000018:	0800                	addi	s0,sp,16
    printf("=== SSTC Status Check ===\n");
    8000001a:	00002517          	auipc	a0,0x2
    8000001e:	ff650513          	addi	a0,a0,-10 # 80002010 <etext+0x10>
    80000022:	698000ef          	jal	800006ba <printf>
static inline uint64
r_menvcfg()
{
  uint64 x;
  // asm volatile("csrr %0, menvcfg" : "=r" (x) );
  asm volatile("csrr %0, 0x30a" : "=r" (x) );
    80000026:	30a027f3          	csrr	a5,0x30a
    //
    // 1. 检查 CPU 是否支持 SSTC
    //
    uint64 menvcfg = r_menvcfg();
    int support_sstc = (menvcfg >> 63) & 1;
    printf("SSTC supported by hardware? : %s\n",
    8000002a:	0e07cf63          	bltz	a5,80000128 <check_sstc_status+0x116>
    8000002e:	00002597          	auipc	a1,0x2
    80000032:	fd258593          	addi	a1,a1,-46 # 80002000 <etext>
    80000036:	00002517          	auipc	a0,0x2
    8000003a:	12250513          	addi	a0,a0,290 # 80002158 <etext+0x158>
    8000003e:	67c000ef          	jal	800006ba <printf>


    //
    // 2. menvcfg.STCE 是否开启（必须由 M-mode 开启）
    //
    printf("menvcfg.STCE enabled?      : %s\n",
    80000042:	00002597          	auipc	a1,0x2
    80000046:	fbe58593          	addi	a1,a1,-66 # 80002000 <etext>
    8000004a:	00002517          	auipc	a0,0x2
    8000004e:	fe650513          	addi	a0,a0,-26 # 80002030 <etext+0x30>
    80000052:	668000ef          	jal	800006ba <printf>

static inline uint64
r_mcounteren()
{
  uint64 x;
  asm volatile("csrr %0, mcounteren" : "=r" (x) );
    80000056:	306027f3          	csrr	a5,mcounteren
    // 3. mcounteren 是否允许 S-mode 访问 time 寄存器
    //    bit1 = 1 → S 模式可读 time CSR
    //
    uint64 mcounteren = r_mcounteren();
    printf("mcounteren.time enabled?   : %s\n",
        (mcounteren & (1 << 1)) ? "YES" : "NO");
    8000005a:	8b89                	andi	a5,a5,2
    printf("mcounteren.time enabled?   : %s\n",
    8000005c:	00002597          	auipc	a1,0x2
    80000060:	fa458593          	addi	a1,a1,-92 # 80002000 <etext>
    80000064:	c789                	beqz	a5,8000006e <check_sstc_status+0x5c>
    80000066:	00002597          	auipc	a1,0x2
    8000006a:	fa258593          	addi	a1,a1,-94 # 80002008 <etext+0x8>
    8000006e:	00002517          	auipc	a0,0x2
    80000072:	fea50513          	addi	a0,a0,-22 # 80002058 <etext+0x58>
    80000076:	644000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, sie" : "=r" (x) );
    8000007a:	104027f3          	csrr	a5,sie
    // 4. sie.STIE 是否开启（S-mode Timer Interrupt）
    //    bit 5 = STIE
    //
    uint64 sie = r_sie();
    printf("sie.STIE enabled?          : %s\n",
        (sie & (1 << 5)) ? "YES" : "NO");
    8000007e:	0207f793          	andi	a5,a5,32
    printf("sie.STIE enabled?          : %s\n",
    80000082:	00002597          	auipc	a1,0x2
    80000086:	f7e58593          	addi	a1,a1,-130 # 80002000 <etext>
    8000008a:	c789                	beqz	a5,80000094 <check_sstc_status+0x82>
    8000008c:	00002597          	auipc	a1,0x2
    80000090:	f7c58593          	addi	a1,a1,-132 # 80002008 <etext+0x8>
    80000094:	00002517          	auipc	a0,0x2
    80000098:	fec50513          	addi	a0,a0,-20 # 80002080 <etext+0x80>
    8000009c:	61e000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, mideleg" : "=r" (x) );
    800000a0:	303027f3          	csrr	a5,mideleg
    // 5. mideleg 是否把 timer interrupt 委托给 S-mode？
    //    bit 5 = STIP
    //
    uint64 mideleg = r_mideleg();
    printf("mideleg.STIP delegated?    : %s\n",
        (mideleg & (1 << 5)) ? "YES" : "NO");
    800000a4:	0207f793          	andi	a5,a5,32
    printf("mideleg.STIP delegated?    : %s\n",
    800000a8:	00002597          	auipc	a1,0x2
    800000ac:	f5858593          	addi	a1,a1,-168 # 80002000 <etext>
    800000b0:	c789                	beqz	a5,800000ba <check_sstc_status+0xa8>
    800000b2:	00002597          	auipc	a1,0x2
    800000b6:	f5658593          	addi	a1,a1,-170 # 80002008 <etext+0x8>
    800000ba:	00002517          	auipc	a0,0x2
    800000be:	fee50513          	addi	a0,a0,-18 # 800020a8 <etext+0xa8>
    800000c2:	5f8000ef          	jal	800006ba <printf>
// machine-mode cycle counter
static inline uint64
r_time()
{
  uint64 x;
  asm volatile("csrr %0, time" : "=r" (x) );
    800000c6:	c01026f3          	rdtime	a3
  asm volatile("csrr %0, 0x14d" : "=r" (x) );
    800000ca:	14d02673          	csrr	a2,stimecmp
    //
    // 6. stimecmp 设置是否正确（必须 > time）
    //
    uint64 t = r_time();
    uint64 cmp = r_stimecmp();
    printf("stimecmp > time?           : %s (stimecmp=%lld, time=%lld)\n",
    800000ce:	00002597          	auipc	a1,0x2
    800000d2:	f3258593          	addi	a1,a1,-206 # 80002000 <etext>
    800000d6:	00c6f663          	bgeu	a3,a2,800000e2 <check_sstc_status+0xd0>
    800000da:	00002597          	auipc	a1,0x2
    800000de:	f2e58593          	addi	a1,a1,-210 # 80002008 <etext+0x8>
    800000e2:	00002517          	auipc	a0,0x2
    800000e6:	fee50513          	addi	a0,a0,-18 # 800020d0 <etext+0xd0>
    800000ea:	5d0000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, sip" : "=r" (x) );
    800000ee:	144027f3          	csrr	a5,sip
    //
    // 7. sip.STIP 是否置位（是否已经产生 pending timer interrupt）
    //
    uint64 sip = r_sip();
    printf("sip.STIP pending?          : %s\n",
        (sip & (1 << 5)) ? "YES" : "NO");
    800000f2:	0207f793          	andi	a5,a5,32
    printf("sip.STIP pending?          : %s\n",
    800000f6:	00002597          	auipc	a1,0x2
    800000fa:	f0a58593          	addi	a1,a1,-246 # 80002000 <etext>
    800000fe:	c789                	beqz	a5,80000108 <check_sstc_status+0xf6>
    80000100:	00002597          	auipc	a1,0x2
    80000104:	f0858593          	addi	a1,a1,-248 # 80002008 <etext+0x8>
    80000108:	00002517          	auipc	a0,0x2
    8000010c:	00850513          	addi	a0,a0,8 # 80002110 <etext+0x110>
    80000110:	5aa000ef          	jal	800006ba <printf>

    printf("==========================\n\n");
    80000114:	00002517          	auipc	a0,0x2
    80000118:	02450513          	addi	a0,a0,36 # 80002138 <etext+0x138>
    8000011c:	59e000ef          	jal	800006ba <printf>
}
    80000120:	60a2                	ld	ra,8(sp)
    80000122:	6402                	ld	s0,0(sp)
    80000124:	0141                	addi	sp,sp,16
    80000126:	8082                	ret
    printf("SSTC supported by hardware? : %s\n",
    80000128:	00002597          	auipc	a1,0x2
    8000012c:	ee058593          	addi	a1,a1,-288 # 80002008 <etext+0x8>
    80000130:	00002517          	auipc	a0,0x2
    80000134:	02850513          	addi	a0,a0,40 # 80002158 <etext+0x158>
    80000138:	582000ef          	jal	800006ba <printf>
    printf("menvcfg.STCE enabled?      : %s\n",
    8000013c:	00002597          	auipc	a1,0x2
    80000140:	ecc58593          	addi	a1,a1,-308 # 80002008 <etext+0x8>
    80000144:	b719                	j	8000004a <check_sstc_status+0x38>

0000000080000146 <dump_timer_reg>:

void dump_timer_reg()
{
    80000146:	1141                	addi	sp,sp,-16
    80000148:	e406                	sd	ra,8(sp)
    8000014a:	e022                	sd	s0,0(sp)
    8000014c:	0800                	addi	s0,sp,16
  asm volatile("csrr %0, stvec" : "=r" (x) );
    8000014e:	105025f3          	csrr	a1,stvec
  printf("stvec: %p\n", r_stvec());
    80000152:	00002517          	auipc	a0,0x2
    80000156:	02e50513          	addi	a0,a0,46 # 80002180 <etext+0x180>
    8000015a:	560000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, mie" : "=r" (x) );
    8000015e:	304025f3          	csrr	a1,mie
  printf("mie: %p\n", r_mie());
    80000162:	00002517          	auipc	a0,0x2
    80000166:	02e50513          	addi	a0,a0,46 # 80002190 <etext+0x190>
    8000016a:	550000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, 0x30a" : "=r" (x) );
    8000016e:	30a025f3          	csrr	a1,0x30a
  printf("menvcfg: %p\n", r_menvcfg());
    80000172:	00002517          	auipc	a0,0x2
    80000176:	02e50513          	addi	a0,a0,46 # 800021a0 <etext+0x1a0>
    8000017a:	540000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, mcounteren" : "=r" (x) );
    8000017e:	306025f3          	csrr	a1,mcounteren
  printf("mcounteren: %p\n", r_mcounteren());
    80000182:	00002517          	auipc	a0,0x2
    80000186:	02e50513          	addi	a0,a0,46 # 800021b0 <etext+0x1b0>
    8000018a:	530000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, 0x14d" : "=r" (x) );
    8000018e:	14d025f3          	csrr	a1,stimecmp
  printf("stimecmp: %p\n", r_stimecmp());
    80000192:	00002517          	auipc	a0,0x2
    80000196:	02e50513          	addi	a0,a0,46 # 800021c0 <etext+0x1c0>
    8000019a:	520000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, medeleg" : "=r" (x) );
    8000019e:	302025f3          	csrr	a1,medeleg
  printf("medeleg: %p\n", r_medeleg());
    800001a2:	00002517          	auipc	a0,0x2
    800001a6:	02e50513          	addi	a0,a0,46 # 800021d0 <etext+0x1d0>
    800001aa:	510000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, mideleg" : "=r" (x) );
    800001ae:	303025f3          	csrr	a1,mideleg
  printf("mideleg: %p\n", r_mideleg());
    800001b2:	00002517          	auipc	a0,0x2
    800001b6:	02e50513          	addi	a0,a0,46 # 800021e0 <etext+0x1e0>
    800001ba:	500000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, sie" : "=r" (x) );
    800001be:	104025f3          	csrr	a1,sie
  printf("sie: %p\n", r_sie());
    800001c2:	00002517          	auipc	a0,0x2
    800001c6:	02e50513          	addi	a0,a0,46 # 800021f0 <etext+0x1f0>
    800001ca:	4f0000ef          	jal	800006ba <printf>
}
    800001ce:	60a2                	ld	ra,8(sp)
    800001d0:	6402                	ld	s0,0(sp)
    800001d2:	0141                	addi	sp,sp,16
    800001d4:	8082                	ret

00000000800001d6 <timerinit>:

void timerinit() {
    800001d6:	1141                	addi	sp,sp,-16
    800001d8:	e406                	sd	ra,8(sp)
    800001da:	e022                	sd	s0,0(sp)
    800001dc:	0800                	addi	s0,sp,16
  printf("timerinit called\n");
    800001de:	00002517          	auipc	a0,0x2
    800001e2:	02250513          	addi	a0,a0,34 # 80002200 <etext+0x200>
    800001e6:	4d4000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, mie" : "=r" (x) );
    800001ea:	304027f3          	csrr	a5,mie
  // enable supervisor-mode timer interrupts.
  w_mie(r_mie() | MIE_STIE);
    800001ee:	0207e793          	ori	a5,a5,32
  asm volatile("csrw mie, %0" : : "r" (x));
    800001f2:	30479073          	csrw	mie,a5
  asm volatile("csrr %0, 0x30a" : "=r" (x) );
    800001f6:	30a027f3          	csrr	a5,0x30a

  // enable the sstc extension (i.e. stimecmp).
  w_menvcfg(r_menvcfg() | (1L << 63));
    800001fa:	577d                	li	a4,-1
    800001fc:	177e                	slli	a4,a4,0x3f
    800001fe:	8fd9                	or	a5,a5,a4
  asm volatile("csrw 0x30a, %0" : : "r" (x));
    80000200:	30a79073          	csrw	0x30a,a5
  asm volatile("csrr %0, mcounteren" : "=r" (x) );
    80000204:	306027f3          	csrr	a5,mcounteren

  // allow supervisor to use stimecmp and time.
  w_mcounteren(r_mcounteren() | 2);
    80000208:	0027e793          	ori	a5,a5,2
  asm volatile("csrw mcounteren, %0" : : "r" (x));
    8000020c:	30679073          	csrw	mcounteren,a5
  asm volatile("csrr %0, time" : "=r" (x) );
    80000210:	c01027f3          	rdtime	a5

  // ask for the very first timer interrupt.
  w_stimecmp(r_time() + 1000000);
    80000214:	000f4737          	lui	a4,0xf4
    80000218:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x7ff0bdc0>
    8000021c:	97ba                	add	a5,a5,a4
  asm volatile("csrw 0x14d, %0" : : "r" (x));
    8000021e:	14d79073          	csrw	stimecmp,a5
  asm volatile("csrr %0, time" : "=r" (x) );
    80000222:	c01025f3          	rdtime	a1
  printf("now time is %d\n", r_time());
    80000226:	00002517          	auipc	a0,0x2
    8000022a:	ff250513          	addi	a0,a0,-14 # 80002218 <etext+0x218>
    8000022e:	48c000ef          	jal	800006ba <printf>
  asm volatile("csrr %0, 0x14d" : "=r" (x) );
    80000232:	14d025f3          	csrr	a1,stimecmp
  printf("set stimecmp to %d\n", r_stimecmp());
    80000236:	00002517          	auipc	a0,0x2
    8000023a:	ff250513          	addi	a0,a0,-14 # 80002228 <etext+0x228>
    8000023e:	47c000ef          	jal	800006ba <printf>

}
    80000242:	60a2                	ld	ra,8(sp)
    80000244:	6402                	ld	s0,0(sp)
    80000246:	0141                	addi	sp,sp,16
    80000248:	8082                	ret

000000008000024a <start>:

void start() {
    8000024a:	1141                	addi	sp,sp,-16
    8000024c:	e406                	sd	ra,8(sp)
    8000024e:	e022                	sd	s0,0(sp)
    80000250:	0800                	addi	s0,sp,16
  asm volatile("csrr %0, mstatus" : "=r" (x) );
    80000252:	300027f3          	csrr	a5,mstatus
  // set M Previous Privilege mode to Supervisor, for mret.
  unsigned long x = r_mstatus();
  x &= ~MSTATUS_MPP_MASK;
    80000256:	7779                	lui	a4,0xffffe
    80000258:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <__bss_end+0xffffffff7fffa9af>
    8000025c:	8ff9                	and	a5,a5,a4
  x |= MSTATUS_MPP_S;
    8000025e:	6705                	lui	a4,0x1
    80000260:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80000264:	8fd9                	or	a5,a5,a4
  asm volatile("csrw mstatus, %0" : : "r" (x));
    80000266:	30079073          	csrw	mstatus,a5
  asm volatile("csrw mepc, %0" : : "r" (x));
    8000026a:	00001797          	auipc	a5,0x1
    8000026e:	02a78793          	addi	a5,a5,42 # 80001294 <main>
    80000272:	34179073          	csrw	mepc,a5
  asm volatile("csrw satp, %0" : : "r" (x));
    80000276:	4781                	li	a5,0
    80000278:	18079073          	csrw	satp,a5
  asm volatile("csrw medeleg, %0" : : "r" (x));
    8000027c:	67c1                	lui	a5,0x10
    8000027e:	17fd                	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80000280:	30279073          	csrw	medeleg,a5
  asm volatile("csrw mideleg, %0" : : "r" (x));
    80000284:	30379073          	csrw	mideleg,a5
  asm volatile("csrr %0, sie" : "=r" (x) );
    80000288:	104027f3          	csrr	a5,sie
  w_satp(0);

  // delegate all interrupts and exceptions to supervisor mode.
  w_medeleg(0xffff);
  w_mideleg(0xffff);
  w_sie(r_sie() | SIE_SEIE | SIE_STIE);
    8000028c:	2207e793          	ori	a5,a5,544
  asm volatile("csrw sie, %0" : : "r" (x));
    80000290:	10479073          	csrw	sie,a5
  asm volatile("csrw pmpaddr0, %0" : : "r" (x));
    80000294:	57fd                	li	a5,-1
    80000296:	83a9                	srli	a5,a5,0xa
    80000298:	3b079073          	csrw	pmpaddr0,a5
  asm volatile("csrw pmpcfg0, %0" : : "r" (x));
    8000029c:	47bd                	li	a5,15
    8000029e:	3a079073          	csrw	pmpcfg0,a5
  // access to all of physical memory.
  w_pmpaddr0(0x3fffffffffffffull);
  w_pmpcfg0(0xf);

  // clock interrupts
  timerinit();
    800002a2:	f35ff0ef          	jal	800001d6 <timerinit>
  asm volatile("csrr %0, mhartid" : "=r" (x) );
    800002a6:	f14027f3          	csrr	a5,mhartid

    // keep each CPU's hartid in its tp register, for cpuid().
  int id = r_mhartid();
  w_tp(id);
    800002aa:	2781                	sext.w	a5,a5
}

static inline void 
w_tp(uint64 x)
{
  asm volatile("mv tp, %0" : : "r" (x));
    800002ac:	823e                	mv	tp,a5

  // switch to supervisor mode and jump to main().
  asm volatile("mret");
    800002ae:	30200073          	mret
}
    800002b2:	60a2                	ld	ra,8(sp)
    800002b4:	6402                	ld	s0,0(sp)
    800002b6:	0141                	addi	sp,sp,16
    800002b8:	8082                	ret

00000000800002ba <consoleputc>:
#include "def.h"
void consoleputc(int) {}
    800002ba:	1141                	addi	sp,sp,-16
    800002bc:	e406                	sd	ra,8(sp)
    800002be:	e022                	sd	s0,0(sp)
    800002c0:	0800                	addi	s0,sp,16
    800002c2:	60a2                	ld	ra,8(sp)
    800002c4:	6402                	ld	s0,0(sp)
    800002c6:	0141                	addi	sp,sp,16
    800002c8:	8082                	ret

00000000800002ca <consputc>:

void consputc(int c) { uart_putc(c); }
    800002ca:	1141                	addi	sp,sp,-16
    800002cc:	e406                	sd	ra,8(sp)
    800002ce:	e022                	sd	s0,0(sp)
    800002d0:	0800                	addi	s0,sp,16
    800002d2:	0ff57513          	zext.b	a0,a0
    800002d6:	71a000ef          	jal	800009f0 <uart_putc>
    800002da:	60a2                	ld	ra,8(sp)
    800002dc:	6402                	ld	s0,0(sp)
    800002de:	0141                	addi	sp,sp,16
    800002e0:	8082                	ret

00000000800002e2 <consputs>:
    800002e2:	1141                	addi	sp,sp,-16
    800002e4:	e406                	sd	ra,8(sp)
    800002e6:	e022                	sd	s0,0(sp)
    800002e8:	0800                	addi	s0,sp,16
    800002ea:	72e000ef          	jal	80000a18 <uart_puts>
    800002ee:	60a2                	ld	ra,8(sp)
    800002f0:	6402                	ld	s0,0(sp)
    800002f2:	0141                	addi	sp,sp,16
    800002f4:	8082                	ret

00000000800002f6 <printint>:
  buf[3] = 'm';
  buf[4] = '\0';
  consputs(buf);
}

static void printint(long long xx, int base, int sign) {
    800002f6:	7139                	addi	sp,sp,-64
    800002f8:	fc06                	sd	ra,56(sp)
    800002fa:	f822                	sd	s0,48(sp)
    800002fc:	f04a                	sd	s2,32(sp)
    800002fe:	0080                	addi	s0,sp,64
  char buf[20];
  int i;
  unsigned long long x;

  if (sign && (sign = xx < 0))
    80000300:	c219                	beqz	a2,80000306 <printint+0x10>
    80000302:	08054163          	bltz	a0,80000384 <printint+0x8e>
    x = -xx;
  else
    x = xx;
    80000306:	4301                	li	t1,0

  i = 0;
    80000308:	fc840913          	addi	s2,s0,-56
    x = xx;
    8000030c:	86ca                	mv	a3,s2
  i = 0;
    8000030e:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
    80000310:	00003817          	auipc	a6,0x3
    80000314:	ab080813          	addi	a6,a6,-1360 # 80002dc0 <digits>
    80000318:	88ba                	mv	a7,a4
    8000031a:	0017061b          	addiw	a2,a4,1
    8000031e:	8732                	mv	a4,a2
    80000320:	02b577b3          	remu	a5,a0,a1
    80000324:	97c2                	add	a5,a5,a6
    80000326:	0007c783          	lbu	a5,0(a5)
    8000032a:	00f68023          	sb	a5,0(a3)
  } while ((x /= base) != 0);
    8000032e:	87aa                	mv	a5,a0
    80000330:	02b55533          	divu	a0,a0,a1
    80000334:	0685                	addi	a3,a3,1
    80000336:	feb7f1e3          	bgeu	a5,a1,80000318 <printint+0x22>

  if (sign)
    8000033a:	00030c63          	beqz	t1,80000352 <printint+0x5c>
    buf[i++] = '-';
    8000033e:	fe060793          	addi	a5,a2,-32
    80000342:	00878633          	add	a2,a5,s0
    80000346:	02d00793          	li	a5,45
    8000034a:	fef60423          	sb	a5,-24(a2)
    8000034e:	0028871b          	addiw	a4,a7,2

  while (--i >= 0)
    80000352:	02e05463          	blez	a4,8000037a <printint+0x84>
    80000356:	f426                	sd	s1,40(sp)
    80000358:	377d                	addiw	a4,a4,-1
    8000035a:	00e904b3          	add	s1,s2,a4
    8000035e:	197d                	addi	s2,s2,-1
    80000360:	993a                	add	s2,s2,a4
    80000362:	1702                	slli	a4,a4,0x20
    80000364:	9301                	srli	a4,a4,0x20
    80000366:	40e90933          	sub	s2,s2,a4
    consputc(buf[i]);
    8000036a:	0004c503          	lbu	a0,0(s1)
    8000036e:	f5dff0ef          	jal	800002ca <consputc>
  while (--i >= 0)
    80000372:	14fd                	addi	s1,s1,-1
    80000374:	ff249be3          	bne	s1,s2,8000036a <printint+0x74>
    80000378:	74a2                	ld	s1,40(sp)
}
    8000037a:	70e2                	ld	ra,56(sp)
    8000037c:	7442                	ld	s0,48(sp)
    8000037e:	7902                	ld	s2,32(sp)
    80000380:	6121                	addi	sp,sp,64
    80000382:	8082                	ret
    x = -xx;
    80000384:	40a00533          	neg	a0,a0
  if (sign && (sign = xx < 0))
    80000388:	4305                	li	t1,1
    x = -xx;
    8000038a:	bfbd                	j	80000308 <printint+0x12>

000000008000038c <clear_line>:
void clear_line(void) { consputs("\033[K"); }
    8000038c:	1141                	addi	sp,sp,-16
    8000038e:	e406                	sd	ra,8(sp)
    80000390:	e022                	sd	s0,0(sp)
    80000392:	0800                	addi	s0,sp,16
    80000394:	00002517          	auipc	a0,0x2
    80000398:	eac50513          	addi	a0,a0,-340 # 80002240 <etext+0x240>
    8000039c:	f47ff0ef          	jal	800002e2 <consputs>
    800003a0:	60a2                	ld	ra,8(sp)
    800003a2:	6402                	ld	s0,0(sp)
    800003a4:	0141                	addi	sp,sp,16
    800003a6:	8082                	ret

00000000800003a8 <clear_screen>:
void clear_screen(void) { consputs("\033[2J"); }
    800003a8:	1141                	addi	sp,sp,-16
    800003aa:	e406                	sd	ra,8(sp)
    800003ac:	e022                	sd	s0,0(sp)
    800003ae:	0800                	addi	s0,sp,16
    800003b0:	00002517          	auipc	a0,0x2
    800003b4:	e9850513          	addi	a0,a0,-360 # 80002248 <etext+0x248>
    800003b8:	f2bff0ef          	jal	800002e2 <consputs>
    800003bc:	60a2                	ld	ra,8(sp)
    800003be:	6402                	ld	s0,0(sp)
    800003c0:	0141                	addi	sp,sp,16
    800003c2:	8082                	ret

00000000800003c4 <cursor_goto_xy>:
void cursor_goto_xy(int x, int y) {
    800003c4:	7179                	addi	sp,sp,-48
    800003c6:	f406                	sd	ra,40(sp)
    800003c8:	f022                	sd	s0,32(sp)
    800003ca:	1800                	addi	s0,sp,48
  buf[i++] = '\033';
    800003cc:	47ed                	li	a5,27
    800003ce:	fef40023          	sb	a5,-32(s0)
  buf[i++] = '[';
    800003d2:	05b00793          	li	a5,91
    800003d6:	fef400a3          	sb	a5,-31(s0)
  if (y == 0) {
    800003da:	cda5                	beqz	a1,80000452 <cursor_goto_xy+0x8e>
    while (ty > 0) {
    800003dc:	fd840693          	addi	a3,s0,-40
    800003e0:	8836                	mv	a6,a3
    int j = 0;
    800003e2:	4601                	li	a2,0
      tbuf[j++] = (ty % 10) + '0';
    800003e4:	66666e37          	lui	t3,0x66666
    800003e8:	667e0e13          	addi	t3,t3,1639 # 66666667 <_entry-0x19999999>
    while (ty > 0) {
    800003ec:	4ea5                	li	t4,9
  buf[i++] = '[';
    800003ee:	4309                	li	t1,2
    while (ty > 0) {
    800003f0:	06b05663          	blez	a1,8000045c <cursor_goto_xy+0x98>
      tbuf[j++] = (ty % 10) + '0';
    800003f4:	8332                	mv	t1,a2
    800003f6:	2605                	addiw	a2,a2,1
    800003f8:	03c58733          	mul	a4,a1,t3
    800003fc:	9709                	srai	a4,a4,0x22
    800003fe:	41f5d89b          	sraiw	a7,a1,0x1f
    80000402:	4117073b          	subw	a4,a4,a7
    80000406:	0027179b          	slliw	a5,a4,0x2
    8000040a:	9fb9                	addw	a5,a5,a4
    8000040c:	0017979b          	slliw	a5,a5,0x1
    80000410:	40f587bb          	subw	a5,a1,a5
    80000414:	0307879b          	addiw	a5,a5,48
    80000418:	00f80023          	sb	a5,0(a6)
      ty /= 10;
    8000041c:	88ae                	mv	a7,a1
    8000041e:	85ba                	mv	a1,a4
    while (ty > 0) {
    80000420:	0805                	addi	a6,a6,1
    80000422:	fd1ec9e3          	blt	t4,a7,800003f4 <cursor_goto_xy+0x30>
    while (--j >= 0) {
    80000426:	0c034763          	bltz	t1,800004f4 <cursor_goto_xy+0x130>
    8000042a:	00d30733          	add	a4,t1,a3
    8000042e:	fe040793          	addi	a5,s0,-32
    80000432:	02031693          	slli	a3,t1,0x20
    80000436:	9281                	srli	a3,a3,0x20
    80000438:	fe140613          	addi	a2,s0,-31
    8000043c:	9636                	add	a2,a2,a3
      buf[i++] = tbuf[j];
    8000043e:	00074683          	lbu	a3,0(a4)
    80000442:	00d78123          	sb	a3,2(a5)
    while (--j >= 0) {
    80000446:	177d                	addi	a4,a4,-1
    80000448:	0785                	addi	a5,a5,1
    8000044a:	fec79ae3          	bne	a5,a2,8000043e <cursor_goto_xy+0x7a>
    8000044e:	230d                	addiw	t1,t1,3
    80000450:	a031                	j	8000045c <cursor_goto_xy+0x98>
    buf[i++] = '1';
    80000452:	03100793          	li	a5,49
    80000456:	fef40123          	sb	a5,-30(s0)
    8000045a:	430d                	li	t1,3
  buf[i++] = ';';
    8000045c:	00130f1b          	addiw	t5,t1,1
    80000460:	03b00713          	li	a4,59
    80000464:	ff030793          	addi	a5,t1,-16
    80000468:	97a2                	add	a5,a5,s0
    8000046a:	fee78823          	sb	a4,-16(a5)
  if (x == 0) {
    8000046e:	c549                	beqz	a0,800004f8 <cursor_goto_xy+0x134>
    while (tx > 0) {
    80000470:	fd840693          	addi	a3,s0,-40
    80000474:	85b6                	mv	a1,a3
    int j = 0;
    80000476:	4601                	li	a2,0
      tbuf[j++] = (tx % 10) + '0';
    80000478:	66666e37          	lui	t3,0x66666
    8000047c:	667e0e13          	addi	t3,t3,1639 # 66666667 <_entry-0x19999999>
    while (tx > 0) {
    80000480:	4ea5                	li	t4,9
  buf[i++] = ';';
    80000482:	87fa                	mv	a5,t5
    while (tx > 0) {
    80000484:	08a05463          	blez	a0,8000050c <cursor_goto_xy+0x148>
      tbuf[j++] = (tx % 10) + '0';
    80000488:	88b2                	mv	a7,a2
    8000048a:	2605                	addiw	a2,a2,1
    8000048c:	03c50733          	mul	a4,a0,t3
    80000490:	9709                	srai	a4,a4,0x22
    80000492:	41f5581b          	sraiw	a6,a0,0x1f
    80000496:	4107073b          	subw	a4,a4,a6
    8000049a:	0027179b          	slliw	a5,a4,0x2
    8000049e:	9fb9                	addw	a5,a5,a4
    800004a0:	0017979b          	slliw	a5,a5,0x1
    800004a4:	40f507bb          	subw	a5,a0,a5
    800004a8:	0307879b          	addiw	a5,a5,48
    800004ac:	00f58023          	sb	a5,0(a1)
      tx /= 10;
    800004b0:	882a                	mv	a6,a0
    800004b2:	853a                	mv	a0,a4
    while (tx > 0) {
    800004b4:	0585                	addi	a1,a1,1
    800004b6:	fd0ec9e3          	blt	t4,a6,80000488 <cursor_goto_xy+0xc4>
    while (--j >= 0) {
    800004ba:	0608cd63          	bltz	a7,80000534 <cursor_goto_xy+0x170>
    800004be:	00d88733          	add	a4,a7,a3
    800004c2:	0013069b          	addiw	a3,t1,1
    800004c6:	fe040793          	addi	a5,s0,-32
    800004ca:	97b6                	add	a5,a5,a3
    800004cc:	fe140613          	addi	a2,s0,-31
    800004d0:	9636                	add	a2,a2,a3
    800004d2:	02089693          	slli	a3,a7,0x20
    800004d6:	9281                	srli	a3,a3,0x20
    800004d8:	9636                	add	a2,a2,a3
      buf[i++] = tbuf[j];
    800004da:	00074683          	lbu	a3,0(a4)
    800004de:	00d78023          	sb	a3,0(a5)
    while (--j >= 0) {
    800004e2:	177d                	addi	a4,a4,-1
    800004e4:	0785                	addi	a5,a5,1
    800004e6:	fec79ae3          	bne	a5,a2,800004da <cursor_goto_xy+0x116>
    800004ea:	0023079b          	addiw	a5,t1,2
    800004ee:	011787bb          	addw	a5,a5,a7
    800004f2:	a829                	j	8000050c <cursor_goto_xy+0x148>
  buf[i++] = '[';
    800004f4:	4309                	li	t1,2
    800004f6:	b79d                	j	8000045c <cursor_goto_xy+0x98>
    buf[i++] = '1';
    800004f8:	0023079b          	addiw	a5,t1,2
    800004fc:	ff0f0713          	addi	a4,t5,-16
    80000500:	00870f33          	add	t5,a4,s0
    80000504:	03100713          	li	a4,49
    80000508:	feef0823          	sb	a4,-16(t5)
  buf[i++] = 'H';
    8000050c:	ff078713          	addi	a4,a5,-16
    80000510:	9722                	add	a4,a4,s0
    80000512:	04800693          	li	a3,72
    80000516:	fed70823          	sb	a3,-16(a4)
    8000051a:	2785                	addiw	a5,a5,1
  buf[i] = '\0';
    8000051c:	17c1                	addi	a5,a5,-16
    8000051e:	97a2                	add	a5,a5,s0
    80000520:	fe078823          	sb	zero,-16(a5)
  consputs(buf);
    80000524:	fe040513          	addi	a0,s0,-32
    80000528:	dbbff0ef          	jal	800002e2 <consputs>
}
    8000052c:	70a2                	ld	ra,40(sp)
    8000052e:	7402                	ld	s0,32(sp)
    80000530:	6145                	addi	sp,sp,48
    80000532:	8082                	ret
  buf[i++] = ';';
    80000534:	87fa                	mv	a5,t5
    80000536:	bfd9                	j	8000050c <cursor_goto_xy+0x148>

0000000080000538 <printf_color>:
void printf_color(int color, char *fmt, ...) {
    80000538:	7135                	addi	sp,sp,-160
    8000053a:	f486                	sd	ra,104(sp)
    8000053c:	f0a2                	sd	s0,96(sp)
    8000053e:	eca6                	sd	s1,88(sp)
    80000540:	1880                	addi	s0,sp,112
    80000542:	84ae                	mv	s1,a1
    80000544:	e010                	sd	a2,0(s0)
    80000546:	e414                	sd	a3,8(s0)
    80000548:	e818                	sd	a4,16(s0)
    8000054a:	ec1c                	sd	a5,24(s0)
    8000054c:	03043023          	sd	a6,32(s0)
    80000550:	03143423          	sd	a7,40(s0)
  buf[i++] = '\033';
    80000554:	47ed                	li	a5,27
    80000556:	faf40023          	sb	a5,-96(s0)
  buf[i++] = '[';
    8000055a:	05b00793          	li	a5,91
    8000055e:	faf400a3          	sb	a5,-95(s0)
  while (tc > 0) {
    80000562:	0aa05a63          	blez	a0,80000616 <printf_color+0xde>
    80000566:	f9840693          	addi	a3,s0,-104
    8000056a:	85b6                	mv	a1,a3
  int j = 0;
    8000056c:	4601                	li	a2,0
    tbuf[j++] = (tc % 10) + '0';
    8000056e:	666668b7          	lui	a7,0x66666
    80000572:	66788893          	addi	a7,a7,1639 # 66666667 <_entry-0x19999999>
  while (tc > 0) {
    80000576:	4325                	li	t1,9
    tbuf[j++] = (tc % 10) + '0';
    80000578:	8832                	mv	a6,a2
    8000057a:	2605                	addiw	a2,a2,1
    8000057c:	03150733          	mul	a4,a0,a7
    80000580:	9709                	srai	a4,a4,0x22
    80000582:	41f5579b          	sraiw	a5,a0,0x1f
    80000586:	9f1d                	subw	a4,a4,a5
    80000588:	0027179b          	slliw	a5,a4,0x2
    8000058c:	9fb9                	addw	a5,a5,a4
    8000058e:	0017979b          	slliw	a5,a5,0x1
    80000592:	40f507bb          	subw	a5,a0,a5
    80000596:	0307879b          	addiw	a5,a5,48
    8000059a:	00f58023          	sb	a5,0(a1)
    tc /= 10;
    8000059e:	87aa                	mv	a5,a0
    800005a0:	853a                	mv	a0,a4
  while (tc > 0) {
    800005a2:	0585                	addi	a1,a1,1
    800005a4:	fcf34ae3          	blt	t1,a5,80000578 <printf_color+0x40>
  while (--j >= 0) {
    800005a8:	06084963          	bltz	a6,8000061a <printf_color+0xe2>
    800005ac:	00d80733          	add	a4,a6,a3
    800005b0:	fa040793          	addi	a5,s0,-96
    800005b4:	02081693          	slli	a3,a6,0x20
    800005b8:	9281                	srli	a3,a3,0x20
    800005ba:	fa140613          	addi	a2,s0,-95
    800005be:	9636                	add	a2,a2,a3
    buf[i++] = tbuf[j];
    800005c0:	00074683          	lbu	a3,0(a4)
    800005c4:	00d78123          	sb	a3,2(a5)
  while (--j >= 0) {
    800005c8:	177d                	addi	a4,a4,-1
    800005ca:	0785                	addi	a5,a5,1
    800005cc:	fec79ae3          	bne	a5,a2,800005c0 <printf_color+0x88>
    800005d0:	280d                	addiw	a6,a6,3
  buf[i++] = 'm';
    800005d2:	fc080793          	addi	a5,a6,-64
    800005d6:	97a2                	add	a5,a5,s0
    800005d8:	06d00713          	li	a4,109
    800005dc:	fee78023          	sb	a4,-32(a5)
    800005e0:	2805                	addiw	a6,a6,1
  buf[i] = '\0';
    800005e2:	fc080793          	addi	a5,a6,-64
    800005e6:	00878833          	add	a6,a5,s0
    800005ea:	fe080023          	sb	zero,-32(a6)
  consputs(buf);
    800005ee:	fa040513          	addi	a0,s0,-96
    800005f2:	cf1ff0ef          	jal	800002e2 <consputs>
  va_start(ap, fmt);
    800005f6:	f8843823          	sd	s0,-112(s0)
  for (i = 0; (buf[i] = fmt[i] & 0xff) != 0; i++) {
    800005fa:	0004c503          	lbu	a0,0(s1)
    800005fe:	faa40023          	sb	a0,-96(s0)
    80000602:	c151                	beqz	a0,80000686 <printf_color+0x14e>
    80000604:	e8ca                	sd	s2,80(sp)
    80000606:	e0d2                	sd	s4,64(sp)
    80000608:	fc56                	sd	s5,56(sp)
    8000060a:	4901                	li	s2,0
    if (buf[i] != '%') {
    8000060c:	02500a13          	li	s4,37
    if (buf[i] == 's') {
    80000610:	07300a93          	li	s5,115
    80000614:	a025                	j	8000063c <printf_color+0x104>
  buf[i++] = '[';
    80000616:	4809                	li	a6,2
    80000618:	bf6d                	j	800005d2 <printf_color+0x9a>
    8000061a:	4809                	li	a6,2
    8000061c:	bf5d                	j	800005d2 <printf_color+0x9a>
      consputc(buf[i]);
    8000061e:	cadff0ef          	jal	800002ca <consputc>
  for (i = 0; (buf[i] = fmt[i] & 0xff) != 0; i++) {
    80000622:	0019079b          	addiw	a5,s2,1
    80000626:	893e                	mv	s2,a5
    80000628:	00f48733          	add	a4,s1,a5
    8000062c:	00074503          	lbu	a0,0(a4)
    80000630:	fc078793          	addi	a5,a5,-64
    80000634:	97a2                	add	a5,a5,s0
    80000636:	fea78023          	sb	a0,-32(a5)
    8000063a:	c139                	beqz	a0,80000680 <printf_color+0x148>
    if (buf[i] != '%') {
    8000063c:	ff4511e3          	bne	a0,s4,8000061e <printf_color+0xe6>
    i++;
    80000640:	0019079b          	addiw	a5,s2,1
    80000644:	893e                	mv	s2,a5
    if (buf[i] == 's') {
    80000646:	fc078793          	addi	a5,a5,-64
    8000064a:	97a2                	add	a5,a5,s0
    8000064c:	fe07c783          	lbu	a5,-32(a5)
    80000650:	fd5799e3          	bne	a5,s5,80000622 <printf_color+0xea>
    80000654:	e4ce                	sd	s3,72(sp)
      char *s = va_arg(ap, char *);
    80000656:	f9043783          	ld	a5,-112(s0)
    8000065a:	00878713          	addi	a4,a5,8
    8000065e:	f8e43823          	sd	a4,-112(s0)
    80000662:	0007b983          	ld	s3,0(a5)
      for (; *s; s++)
    80000666:	0009c503          	lbu	a0,0(s3)
    8000066a:	c909                	beqz	a0,8000067c <printf_color+0x144>
        consputc(*s);
    8000066c:	c5fff0ef          	jal	800002ca <consputc>
      for (; *s; s++)
    80000670:	0985                	addi	s3,s3,1
    80000672:	0009c503          	lbu	a0,0(s3)
    80000676:	f97d                	bnez	a0,8000066c <printf_color+0x134>
    80000678:	69a6                	ld	s3,72(sp)
    8000067a:	b765                	j	80000622 <printf_color+0xea>
    8000067c:	69a6                	ld	s3,72(sp)
    8000067e:	b755                	j	80000622 <printf_color+0xea>
    80000680:	6946                	ld	s2,80(sp)
    80000682:	6a06                	ld	s4,64(sp)
    80000684:	7ae2                	ld	s5,56(sp)
  buf[0] = '\033';
    80000686:	47ed                	li	a5,27
    80000688:	faf40023          	sb	a5,-96(s0)
  buf[1] = '[';
    8000068c:	05b00793          	li	a5,91
    80000690:	faf400a3          	sb	a5,-95(s0)
  buf[2] = '0';
    80000694:	03000793          	li	a5,48
    80000698:	faf40123          	sb	a5,-94(s0)
  buf[3] = 'm';
    8000069c:	06d00793          	li	a5,109
    800006a0:	faf401a3          	sb	a5,-93(s0)
  buf[4] = '\0';
    800006a4:	fa040223          	sb	zero,-92(s0)
  consputs(buf);
    800006a8:	fa040513          	addi	a0,s0,-96
    800006ac:	c37ff0ef          	jal	800002e2 <consputs>
}
    800006b0:	70a6                	ld	ra,104(sp)
    800006b2:	7406                	ld	s0,96(sp)
    800006b4:	64e6                	ld	s1,88(sp)
    800006b6:	610d                	addi	sp,sp,160
    800006b8:	8082                	ret

00000000800006ba <printf>:
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
}

// Print to the console.
int printf(char *fmt, ...) {
    800006ba:	7131                	addi	sp,sp,-192
    800006bc:	fc86                	sd	ra,120(sp)
    800006be:	f8a2                	sd	s0,112(sp)
    800006c0:	f0ca                	sd	s2,96(sp)
    800006c2:	0100                	addi	s0,sp,128
    800006c4:	892a                	mv	s2,a0
    800006c6:	e40c                	sd	a1,8(s0)
    800006c8:	e810                	sd	a2,16(s0)
    800006ca:	ec14                	sd	a3,24(s0)
    800006cc:	f018                	sd	a4,32(s0)
    800006ce:	f41c                	sd	a5,40(s0)
    800006d0:	03043823          	sd	a6,48(s0)
    800006d4:	03143c23          	sd	a7,56(s0)
  va_list ap;
  int i, cx, c0, c1, c2;
  char *s;

  va_start(ap, fmt);
    800006d8:	00840793          	addi	a5,s0,8
    800006dc:	f8f43423          	sd	a5,-120(s0)
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    800006e0:	00054503          	lbu	a0,0(a0)
    800006e4:	20050f63          	beqz	a0,80000902 <printf+0x248>
    800006e8:	f4a6                	sd	s1,104(sp)
    800006ea:	ecce                	sd	s3,88(sp)
    800006ec:	e8d2                	sd	s4,80(sp)
    800006ee:	e4d6                	sd	s5,72(sp)
    800006f0:	e0da                	sd	s6,64(sp)
    800006f2:	fc5e                	sd	s7,56(sp)
    800006f4:	f862                	sd	s8,48(sp)
    800006f6:	f06a                	sd	s10,32(sp)
    800006f8:	ec6e                	sd	s11,24(sp)
    800006fa:	4a01                	li	s4,0
    if (cx != '%') {
    800006fc:	02500993          	li	s3,37
      printint(va_arg(ap, uint64), 10, 1);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
      printint(va_arg(ap, uint64), 10, 1);
      i += 2;
    } else if (c0 == 'u') {
    80000700:	07500c13          	li	s8,117
      printint(va_arg(ap, uint64), 10, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
      printint(va_arg(ap, uint64), 10, 0);
      i += 2;
    } else if (c0 == 'x') {
    80000704:	07800d13          	li	s10,120
      printint(va_arg(ap, uint64), 16, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
      printint(va_arg(ap, uint64), 16, 0);
      i += 2;
    } else if (c0 == 'p') {
    80000708:	07000d93          	li	s11,112
      printint(va_arg(ap, uint64), 10, 0);
    8000070c:	4b29                	li	s6,10
    if (c0 == 'd') {
    8000070e:	06400b93          	li	s7,100
    80000712:	a819                	j	80000728 <printf+0x6e>
      consputc(cx);
    80000714:	bb7ff0ef          	jal	800002ca <consputc>
      continue;
    80000718:	84d2                	mv	s1,s4
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    8000071a:	2485                	addiw	s1,s1,1
    8000071c:	8a26                	mv	s4,s1
    8000071e:	94ca                	add	s1,s1,s2
    80000720:	0004c503          	lbu	a0,0(s1)
    80000724:	1c050663          	beqz	a0,800008f0 <printf+0x236>
    if (cx != '%') {
    80000728:	ff3516e3          	bne	a0,s3,80000714 <printf+0x5a>
    i++;
    8000072c:	001a079b          	addiw	a5,s4,1
    80000730:	84be                	mv	s1,a5
    c0 = fmt[i + 0] & 0xff;
    80000732:	00f90733          	add	a4,s2,a5
    80000736:	00074a83          	lbu	s5,0(a4)
    if (c0)
    8000073a:	1e0a8363          	beqz	s5,80000920 <printf+0x266>
      c1 = fmt[i + 1] & 0xff;
    8000073e:	00174683          	lbu	a3,1(a4)
    if (c1)
    80000742:	1c068663          	beqz	a3,8000090e <printf+0x254>
    if (c0 == 'd') {
    80000746:	037a8863          	beq	s5,s7,80000776 <printf+0xbc>
    } else if (c0 == 'l' && c1 == 'd') {
    8000074a:	f94a8713          	addi	a4,s5,-108
    8000074e:	00173713          	seqz	a4,a4
    80000752:	f9c68613          	addi	a2,a3,-100
    80000756:	ee05                	bnez	a2,8000078e <printf+0xd4>
    80000758:	cb1d                	beqz	a4,8000078e <printf+0xd4>
      printint(va_arg(ap, uint64), 10, 1);
    8000075a:	f8843783          	ld	a5,-120(s0)
    8000075e:	00878713          	addi	a4,a5,8
    80000762:	f8e43423          	sd	a4,-120(s0)
    80000766:	4605                	li	a2,1
    80000768:	85da                	mv	a1,s6
    8000076a:	6388                	ld	a0,0(a5)
    8000076c:	b8bff0ef          	jal	800002f6 <printint>
      i += 1;
    80000770:	002a049b          	addiw	s1,s4,2
    80000774:	b75d                	j	8000071a <printf+0x60>
      printint(va_arg(ap, int), 10, 1);
    80000776:	f8843783          	ld	a5,-120(s0)
    8000077a:	00878713          	addi	a4,a5,8
    8000077e:	f8e43423          	sd	a4,-120(s0)
    80000782:	4605                	li	a2,1
    80000784:	85da                	mv	a1,s6
    80000786:	4388                	lw	a0,0(a5)
    80000788:	b6fff0ef          	jal	800002f6 <printint>
    8000078c:	b779                	j	8000071a <printf+0x60>
      c2 = fmt[i + 2] & 0xff;
    8000078e:	97ca                	add	a5,a5,s2
    80000790:	8636                	mv	a2,a3
    80000792:	0027c683          	lbu	a3,2(a5)
    80000796:	aa59                	j	8000092c <printf+0x272>
      printint(va_arg(ap, uint64), 10, 1);
    80000798:	f8843783          	ld	a5,-120(s0)
    8000079c:	00878713          	addi	a4,a5,8
    800007a0:	f8e43423          	sd	a4,-120(s0)
    800007a4:	4605                	li	a2,1
    800007a6:	45a9                	li	a1,10
    800007a8:	6388                	ld	a0,0(a5)
    800007aa:	b4dff0ef          	jal	800002f6 <printint>
      i += 2;
    800007ae:	003a049b          	addiw	s1,s4,3
    800007b2:	b7a5                	j	8000071a <printf+0x60>
      printint(va_arg(ap, uint32), 10, 0);
    800007b4:	f8843783          	ld	a5,-120(s0)
    800007b8:	00878713          	addi	a4,a5,8
    800007bc:	f8e43423          	sd	a4,-120(s0)
    800007c0:	4601                	li	a2,0
    800007c2:	85da                	mv	a1,s6
    800007c4:	0007e503          	lwu	a0,0(a5)
    800007c8:	b2fff0ef          	jal	800002f6 <printint>
    800007cc:	b7b9                	j	8000071a <printf+0x60>
      printint(va_arg(ap, uint64), 10, 0);
    800007ce:	f8843783          	ld	a5,-120(s0)
    800007d2:	00878713          	addi	a4,a5,8
    800007d6:	f8e43423          	sd	a4,-120(s0)
    800007da:	4601                	li	a2,0
    800007dc:	85da                	mv	a1,s6
    800007de:	6388                	ld	a0,0(a5)
    800007e0:	b17ff0ef          	jal	800002f6 <printint>
      i += 1;
    800007e4:	002a049b          	addiw	s1,s4,2
    800007e8:	bf0d                	j	8000071a <printf+0x60>
      printint(va_arg(ap, uint64), 10, 0);
    800007ea:	f8843783          	ld	a5,-120(s0)
    800007ee:	00878713          	addi	a4,a5,8
    800007f2:	f8e43423          	sd	a4,-120(s0)
    800007f6:	4601                	li	a2,0
    800007f8:	45a9                	li	a1,10
    800007fa:	6388                	ld	a0,0(a5)
    800007fc:	afbff0ef          	jal	800002f6 <printint>
      i += 2;
    80000800:	003a049b          	addiw	s1,s4,3
    80000804:	bf19                	j	8000071a <printf+0x60>
      printint(va_arg(ap, uint32), 16, 0);
    80000806:	f8843783          	ld	a5,-120(s0)
    8000080a:	00878713          	addi	a4,a5,8
    8000080e:	f8e43423          	sd	a4,-120(s0)
    80000812:	4601                	li	a2,0
    80000814:	45c1                	li	a1,16
    80000816:	0007e503          	lwu	a0,0(a5)
    8000081a:	addff0ef          	jal	800002f6 <printint>
    8000081e:	bdf5                	j	8000071a <printf+0x60>
      printint(va_arg(ap, uint64), 16, 0);
    80000820:	f8843783          	ld	a5,-120(s0)
    80000824:	00878713          	addi	a4,a5,8
    80000828:	f8e43423          	sd	a4,-120(s0)
    8000082c:	45c1                	li	a1,16
    8000082e:	6388                	ld	a0,0(a5)
    80000830:	ac7ff0ef          	jal	800002f6 <printint>
      i += 1;
    80000834:	002a049b          	addiw	s1,s4,2
    80000838:	b5cd                	j	8000071a <printf+0x60>
      printint(va_arg(ap, uint64), 16, 0);
    8000083a:	f8843783          	ld	a5,-120(s0)
    8000083e:	00878713          	addi	a4,a5,8
    80000842:	f8e43423          	sd	a4,-120(s0)
    80000846:	4601                	li	a2,0
    80000848:	45c1                	li	a1,16
    8000084a:	6388                	ld	a0,0(a5)
    8000084c:	aabff0ef          	jal	800002f6 <printint>
      i += 2;
    80000850:	003a049b          	addiw	s1,s4,3
    80000854:	b5d9                	j	8000071a <printf+0x60>
    80000856:	f466                	sd	s9,40(sp)
      printptr(va_arg(ap, uint64));
    80000858:	f8843783          	ld	a5,-120(s0)
    8000085c:	00878713          	addi	a4,a5,8
    80000860:	f8e43423          	sd	a4,-120(s0)
    80000864:	0007ba83          	ld	s5,0(a5)
  consputc('0');
    80000868:	03000513          	li	a0,48
    8000086c:	a5fff0ef          	jal	800002ca <consputc>
  consputc('x');
    80000870:	07800513          	li	a0,120
    80000874:	a57ff0ef          	jal	800002ca <consputc>
    80000878:	4a41                	li	s4,16
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    8000087a:	00002c97          	auipc	s9,0x2
    8000087e:	546c8c93          	addi	s9,s9,1350 # 80002dc0 <digits>
    80000882:	03cad793          	srli	a5,s5,0x3c
    80000886:	97e6                	add	a5,a5,s9
    80000888:	0007c503          	lbu	a0,0(a5)
    8000088c:	a3fff0ef          	jal	800002ca <consputc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    80000890:	0a92                	slli	s5,s5,0x4
    80000892:	3a7d                	addiw	s4,s4,-1
    80000894:	fe0a17e3          	bnez	s4,80000882 <printf+0x1c8>
    80000898:	7ca2                	ld	s9,40(sp)
    8000089a:	b541                	j	8000071a <printf+0x60>
    } else if (c0 == 'c') {
      consputc(va_arg(ap, uint));
    8000089c:	f8843783          	ld	a5,-120(s0)
    800008a0:	00878713          	addi	a4,a5,8
    800008a4:	f8e43423          	sd	a4,-120(s0)
    800008a8:	4388                	lw	a0,0(a5)
    800008aa:	a21ff0ef          	jal	800002ca <consputc>
    800008ae:	b5b5                	j	8000071a <printf+0x60>
    } else if (c0 == 's') {
      if ((s = va_arg(ap, char *)) == 0)
    800008b0:	f8843783          	ld	a5,-120(s0)
    800008b4:	00878713          	addi	a4,a5,8
    800008b8:	f8e43423          	sd	a4,-120(s0)
    800008bc:	0007ba03          	ld	s4,0(a5)
    800008c0:	000a0d63          	beqz	s4,800008da <printf+0x220>
        s = "(null)";
      for (; *s; s++)
    800008c4:	000a4503          	lbu	a0,0(s4)
    800008c8:	e40509e3          	beqz	a0,8000071a <printf+0x60>
        consputc(*s);
    800008cc:	9ffff0ef          	jal	800002ca <consputc>
      for (; *s; s++)
    800008d0:	0a05                	addi	s4,s4,1
    800008d2:	000a4503          	lbu	a0,0(s4)
    800008d6:	f97d                	bnez	a0,800008cc <printf+0x212>
    800008d8:	b589                	j	8000071a <printf+0x60>
        s = "(null)";
    800008da:	00002a17          	auipc	s4,0x2
    800008de:	976a0a13          	addi	s4,s4,-1674 # 80002250 <etext+0x250>
      for (; *s; s++)
    800008e2:	02800513          	li	a0,40
    800008e6:	b7dd                	j	800008cc <printf+0x212>
    } else if (c0 == '%') {
      consputc('%');
    800008e8:	8556                	mv	a0,s5
    800008ea:	9e1ff0ef          	jal	800002ca <consputc>
    800008ee:	b535                	j	8000071a <printf+0x60>
    800008f0:	74a6                	ld	s1,104(sp)
    800008f2:	69e6                	ld	s3,88(sp)
    800008f4:	6a46                	ld	s4,80(sp)
    800008f6:	6aa6                	ld	s5,72(sp)
    800008f8:	6b06                	ld	s6,64(sp)
    800008fa:	7be2                	ld	s7,56(sp)
    800008fc:	7c42                	ld	s8,48(sp)
    800008fe:	7d02                	ld	s10,32(sp)
    80000900:	6de2                	ld	s11,24(sp)
    }
  }
  va_end(ap);

  return 0;
}
    80000902:	4501                	li	a0,0
    80000904:	70e6                	ld	ra,120(sp)
    80000906:	7446                	ld	s0,112(sp)
    80000908:	7906                	ld	s2,96(sp)
    8000090a:	6129                	addi	sp,sp,192
    8000090c:	8082                	ret
    if (c0 == 'd') {
    8000090e:	e77a84e3          	beq	s5,s7,80000776 <printf+0xbc>
    } else if (c0 == 'l' && c1 == 'd') {
    80000912:	f94a8713          	addi	a4,s5,-108
    80000916:	00173713          	seqz	a4,a4
    8000091a:	8636                	mv	a2,a3
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    8000091c:	4781                	li	a5,0
    8000091e:	a00d                	j	80000940 <printf+0x286>
    } else if (c0 == 'l' && c1 == 'd') {
    80000920:	f94a8713          	addi	a4,s5,-108
    80000924:	00173713          	seqz	a4,a4
    c1 = c2 = 0;
    80000928:	8656                	mv	a2,s5
    8000092a:	86d6                	mv	a3,s5
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    8000092c:	f9460793          	addi	a5,a2,-108
    80000930:	0017b793          	seqz	a5,a5
    80000934:	8ff9                	and	a5,a5,a4
    80000936:	f9c68593          	addi	a1,a3,-100
    8000093a:	e199                	bnez	a1,80000940 <printf+0x286>
    8000093c:	e4079ee3          	bnez	a5,80000798 <printf+0xde>
    } else if (c0 == 'u') {
    80000940:	e78a8ae3          	beq	s5,s8,800007b4 <printf+0xfa>
    } else if (c0 == 'l' && c1 == 'u') {
    80000944:	f8b60593          	addi	a1,a2,-117
    80000948:	e199                	bnez	a1,8000094e <printf+0x294>
    8000094a:	e80712e3          	bnez	a4,800007ce <printf+0x114>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
    8000094e:	f8b68593          	addi	a1,a3,-117
    80000952:	e199                	bnez	a1,80000958 <printf+0x29e>
    80000954:	e8079be3          	bnez	a5,800007ea <printf+0x130>
    } else if (c0 == 'x') {
    80000958:	ebaa87e3          	beq	s5,s10,80000806 <printf+0x14c>
    } else if (c0 == 'l' && c1 == 'x') {
    8000095c:	f8860613          	addi	a2,a2,-120
    80000960:	e219                	bnez	a2,80000966 <printf+0x2ac>
    80000962:	ea071fe3          	bnez	a4,80000820 <printf+0x166>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
    80000966:	f8868693          	addi	a3,a3,-120
    8000096a:	e299                	bnez	a3,80000970 <printf+0x2b6>
    8000096c:	ec0797e3          	bnez	a5,8000083a <printf+0x180>
    } else if (c0 == 'p') {
    80000970:	efba83e3          	beq	s5,s11,80000856 <printf+0x19c>
    } else if (c0 == 'c') {
    80000974:	06300793          	li	a5,99
    80000978:	f2fa82e3          	beq	s5,a5,8000089c <printf+0x1e2>
    } else if (c0 == 's') {
    8000097c:	07300793          	li	a5,115
    80000980:	f2fa88e3          	beq	s5,a5,800008b0 <printf+0x1f6>
    } else if (c0 == '%') {
    80000984:	02500793          	li	a5,37
    80000988:	f6fa80e3          	beq	s5,a5,800008e8 <printf+0x22e>
    } else if (c0 == 0) {
    8000098c:	000a8a63          	beqz	s5,800009a0 <printf+0x2e6>
      consputc('%');
    80000990:	02500513          	li	a0,37
    80000994:	937ff0ef          	jal	800002ca <consputc>
      consputc(c0);
    80000998:	8556                	mv	a0,s5
    8000099a:	931ff0ef          	jal	800002ca <consputc>
    8000099e:	bbb5                	j	8000071a <printf+0x60>
    800009a0:	74a6                	ld	s1,104(sp)
    800009a2:	69e6                	ld	s3,88(sp)
    800009a4:	6a46                	ld	s4,80(sp)
    800009a6:	6aa6                	ld	s5,72(sp)
    800009a8:	6b06                	ld	s6,64(sp)
    800009aa:	7be2                	ld	s7,56(sp)
    800009ac:	7c42                	ld	s8,48(sp)
    800009ae:	7d02                	ld	s10,32(sp)
    800009b0:	6de2                	ld	s11,24(sp)
    800009b2:	bf81                	j	80000902 <printf+0x248>

00000000800009b4 <panic>:

void panic(char *s) {
    800009b4:	1101                	addi	sp,sp,-32
    800009b6:	ec06                	sd	ra,24(sp)
    800009b8:	e822                	sd	s0,16(sp)
    800009ba:	e426                	sd	s1,8(sp)
    800009bc:	e04a                	sd	s2,0(sp)
    800009be:	1000                	addi	s0,sp,32
    800009c0:	892a                	mv	s2,a0
  panicking = 1;
    800009c2:	4485                	li	s1,1
    800009c4:	00002797          	auipc	a5,0x2
    800009c8:	4497a023          	sw	s1,1088(a5) # 80002e04 <panicking>
  printf("panic: ");
    800009cc:	00002517          	auipc	a0,0x2
    800009d0:	88c50513          	addi	a0,a0,-1908 # 80002258 <etext+0x258>
    800009d4:	ce7ff0ef          	jal	800006ba <printf>
  printf("%s\n", s);
    800009d8:	85ca                	mv	a1,s2
    800009da:	00002517          	auipc	a0,0x2
    800009de:	9ee50513          	addi	a0,a0,-1554 # 800023c8 <etext+0x3c8>
    800009e2:	cd9ff0ef          	jal	800006ba <printf>
  panicked = 1;
    800009e6:	00002797          	auipc	a5,0x2
    800009ea:	4097ad23          	sw	s1,1050(a5) # 80002e00 <panicked>
  for (;;)
    800009ee:	a001                	j	800009ee <panic+0x3a>

00000000800009f0 <uart_putc>:

static inline volatile unsigned char *reg(unsigned long base, int offset) {
  return (volatile unsigned char *)(base + offset);
}

void uart_putc(char c) {
    800009f0:	1141                	addi	sp,sp,-16
    800009f2:	e406                	sd	ra,8(sp)
    800009f4:	e022                	sd	s0,0(sp)
    800009f6:	0800                	addi	s0,sp,16
  // 等待直到 UART 发送缓冲区空闲
  while ((*reg(UART0, LSR_OFFSET) & LSR_TX_IDLE) == 0)
    800009f8:	10000737          	lui	a4,0x10000
    800009fc:	0715                	addi	a4,a4,5 # 10000005 <_entry-0x6ffffffb>
    800009fe:	00074783          	lbu	a5,0(a4)
    80000a02:	0207f793          	andi	a5,a5,32
    80000a06:	dfe5                	beqz	a5,800009fe <uart_putc+0xe>
    ;
  // 将字符写入 UART 发送缓冲区
  *reg(UART0, THR_OFFSET) = c;
    80000a08:	100007b7          	lui	a5,0x10000
    80000a0c:	00a78023          	sb	a0,0(a5) # 10000000 <_entry-0x70000000>
}
    80000a10:	60a2                	ld	ra,8(sp)
    80000a12:	6402                	ld	s0,0(sp)
    80000a14:	0141                	addi	sp,sp,16
    80000a16:	8082                	ret

0000000080000a18 <uart_puts>:

void uart_puts(const char *s) {
    80000a18:	1101                	addi	sp,sp,-32
    80000a1a:	ec06                	sd	ra,24(sp)
    80000a1c:	e822                	sd	s0,16(sp)
    80000a1e:	e426                	sd	s1,8(sp)
    80000a20:	1000                	addi	s0,sp,32
    80000a22:	84aa                	mv	s1,a0
  while (*s) {
    80000a24:	00054503          	lbu	a0,0(a0)
    80000a28:	c519                	beqz	a0,80000a36 <uart_puts+0x1e>
    uart_putc(*s++);
    80000a2a:	0485                	addi	s1,s1,1
    80000a2c:	fc5ff0ef          	jal	800009f0 <uart_putc>
  while (*s) {
    80000a30:	0004c503          	lbu	a0,0(s1)
    80000a34:	f97d                	bnez	a0,80000a2a <uart_puts+0x12>
  }
    80000a36:	60e2                	ld	ra,24(sp)
    80000a38:	6442                	ld	s0,16(sp)
    80000a3a:	64a2                	ld	s1,8(sp)
    80000a3c:	6105                	addi	sp,sp,32
    80000a3e:	8082                	ret

0000000080000a40 <kfree>:
  printf("PHYSTOP = %p\n", (void *)PHYSTOP);
  freerange(end, (void *)PHYSTOP);
  printf("kinit completed\n");
}

void kfree(void *pa) {
    80000a40:	1101                	addi	sp,sp,-32
    80000a42:	ec06                	sd	ra,24(sp)
    80000a44:	e822                	sd	s0,16(sp)
    80000a46:	e426                	sd	s1,8(sp)
    80000a48:	1000                	addi	s0,sp,32
  struct run *r;

  if (((uint64)pa % PGSIZE) != 0 || (char *)pa < end || (uint64)pa >= PHYSTOP)
    80000a4a:	00003797          	auipc	a5,0x3
    80000a4e:	40678793          	addi	a5,a5,1030 # 80003e50 <__bss_end>
    80000a52:	00f53733          	sltu	a4,a0,a5
    80000a56:	47c5                	li	a5,17
    80000a58:	07ee                	slli	a5,a5,0x1b
    80000a5a:	17fd                	addi	a5,a5,-1
    80000a5c:	00a7b7b3          	sltu	a5,a5,a0
    80000a60:	8fd9                	or	a5,a5,a4
    80000a62:	e78d                	bnez	a5,80000a8c <kfree+0x4c>
    80000a64:	84aa                	mv	s1,a0
    80000a66:	03451793          	slli	a5,a0,0x34
    80000a6a:	e38d                	bnez	a5,80000a8c <kfree+0x4c>
    panic("kfree:wrong address to free\n");

  // Fill with junk to catch dangling refs.
  memset(pa, 1, PGSIZE);
    80000a6c:	6605                	lui	a2,0x1
    80000a6e:	4585                	li	a1,1
    80000a70:	15c000ef          	jal	80000bcc <memset>

  r = (struct run *)pa;

  r->next = kmem.freelist;
    80000a74:	00002797          	auipc	a5,0x2
    80000a78:	39478793          	addi	a5,a5,916 # 80002e08 <kmem>
    80000a7c:	6398                	ld	a4,0(a5)
    80000a7e:	e098                	sd	a4,0(s1)
  kmem.freelist = r;
    80000a80:	e384                	sd	s1,0(a5)
}
    80000a82:	60e2                	ld	ra,24(sp)
    80000a84:	6442                	ld	s0,16(sp)
    80000a86:	64a2                	ld	s1,8(sp)
    80000a88:	6105                	addi	sp,sp,32
    80000a8a:	8082                	ret
    panic("kfree:wrong address to free\n");
    80000a8c:	00001517          	auipc	a0,0x1
    80000a90:	7d450513          	addi	a0,a0,2004 # 80002260 <etext+0x260>
    80000a94:	f21ff0ef          	jal	800009b4 <panic>

0000000080000a98 <freerange>:

void freerange(void *pa_start, void *pa_end) {
    80000a98:	7179                	addi	sp,sp,-48
    80000a9a:	f406                	sd	ra,40(sp)
    80000a9c:	f022                	sd	s0,32(sp)
    80000a9e:	ec26                	sd	s1,24(sp)
    80000aa0:	e84a                	sd	s2,16(sp)
    80000aa2:	1800                	addi	s0,sp,48
    80000aa4:	84aa                	mv	s1,a0
    80000aa6:	892e                	mv	s2,a1
  printf("freerange:pa_start: %p \n", pa_start);
    80000aa8:	85aa                	mv	a1,a0
    80000aaa:	00001517          	auipc	a0,0x1
    80000aae:	7d650513          	addi	a0,a0,2006 # 80002280 <etext+0x280>
    80000ab2:	c09ff0ef          	jal	800006ba <printf>
  printf("freerange:pa_end: %p \n", pa_end);
    80000ab6:	85ca                	mv	a1,s2
    80000ab8:	00001517          	auipc	a0,0x1
    80000abc:	7e850513          	addi	a0,a0,2024 # 800022a0 <etext+0x2a0>
    80000ac0:	bfbff0ef          	jal	800006ba <printf>
  char *p;
  p = (char *)PGROUNDUP((uint64)pa_start);
    80000ac4:	6785                	lui	a5,0x1
    80000ac6:	fff78713          	addi	a4,a5,-1 # fff <_entry-0x7ffff001>
    80000aca:	94ba                	add	s1,s1,a4
    80000acc:	777d                	lui	a4,0xfffff
    80000ace:	8cf9                	and	s1,s1,a4
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    80000ad0:	94be                	add	s1,s1,a5
    80000ad2:	00996f63          	bltu	s2,s1,80000af0 <freerange+0x58>
    80000ad6:	e44e                	sd	s3,8(sp)
    80000ad8:	e052                	sd	s4,0(sp)
    kfree(p);
    80000ada:	8a3a                	mv	s4,a4
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    80000adc:	89be                	mv	s3,a5
    kfree(p);
    80000ade:	01448533          	add	a0,s1,s4
    80000ae2:	f5fff0ef          	jal	80000a40 <kfree>
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    80000ae6:	94ce                	add	s1,s1,s3
    80000ae8:	fe997be3          	bgeu	s2,s1,80000ade <freerange+0x46>
    80000aec:	69a2                	ld	s3,8(sp)
    80000aee:	6a02                	ld	s4,0(sp)
  }
  printf("freerange completed\n");
    80000af0:	00001517          	auipc	a0,0x1
    80000af4:	7c850513          	addi	a0,a0,1992 # 800022b8 <etext+0x2b8>
    80000af8:	bc3ff0ef          	jal	800006ba <printf>
}
    80000afc:	70a2                	ld	ra,40(sp)
    80000afe:	7402                	ld	s0,32(sp)
    80000b00:	64e2                	ld	s1,24(sp)
    80000b02:	6942                	ld	s2,16(sp)
    80000b04:	6145                	addi	sp,sp,48
    80000b06:	8082                	ret

0000000080000b08 <kinit>:
void kinit() {
    80000b08:	1141                	addi	sp,sp,-16
    80000b0a:	e406                	sd	ra,8(sp)
    80000b0c:	e022                	sd	s0,0(sp)
    80000b0e:	0800                	addi	s0,sp,16
  printf("end is %p\n", end);
    80000b10:	00003597          	auipc	a1,0x3
    80000b14:	34058593          	addi	a1,a1,832 # 80003e50 <__bss_end>
    80000b18:	00001517          	auipc	a0,0x1
    80000b1c:	7b850513          	addi	a0,a0,1976 # 800022d0 <etext+0x2d0>
    80000b20:	b9bff0ef          	jal	800006ba <printf>
  printf("PHYSTOP is %p\n", (void *)PHYSTOP);
    80000b24:	45c5                	li	a1,17
    80000b26:	05ee                	slli	a1,a1,0x1b
    80000b28:	00001517          	auipc	a0,0x1
    80000b2c:	7b850513          	addi	a0,a0,1976 # 800022e0 <etext+0x2e0>
    80000b30:	b8bff0ef          	jal	800006ba <printf>
  printf("kinit called\n");
    80000b34:	00001517          	auipc	a0,0x1
    80000b38:	7bc50513          	addi	a0,a0,1980 # 800022f0 <etext+0x2f0>
    80000b3c:	b7fff0ef          	jal	800006ba <printf>
  asm volatile("csrr %0, satp" : "=r" (x) );
    80000b40:	180025f3          	csrr	a1,satp
  printf("satp = 0x%lx\n", r_satp());
    80000b44:	00001517          	auipc	a0,0x1
    80000b48:	7bc50513          	addi	a0,a0,1980 # 80002300 <etext+0x300>
    80000b4c:	b6fff0ef          	jal	800006ba <printf>
  printf("kernel_pagetable = %p\n", kernel_pagetable);
    80000b50:	00002597          	auipc	a1,0x2
    80000b54:	2f05b583          	ld	a1,752(a1) # 80002e40 <kernel_pagetable>
    80000b58:	00001517          	auipc	a0,0x1
    80000b5c:	7b850513          	addi	a0,a0,1976 # 80002310 <etext+0x310>
    80000b60:	b5bff0ef          	jal	800006ba <printf>
  printf("PHYSTOP = %p\n", (void *)PHYSTOP);
    80000b64:	45c5                	li	a1,17
    80000b66:	05ee                	slli	a1,a1,0x1b
    80000b68:	00001517          	auipc	a0,0x1
    80000b6c:	7c050513          	addi	a0,a0,1984 # 80002328 <etext+0x328>
    80000b70:	b4bff0ef          	jal	800006ba <printf>
  freerange(end, (void *)PHYSTOP);
    80000b74:	45c5                	li	a1,17
    80000b76:	05ee                	slli	a1,a1,0x1b
    80000b78:	00003517          	auipc	a0,0x3
    80000b7c:	2d850513          	addi	a0,a0,728 # 80003e50 <__bss_end>
    80000b80:	f19ff0ef          	jal	80000a98 <freerange>
  printf("kinit completed\n");
    80000b84:	00001517          	auipc	a0,0x1
    80000b88:	7b450513          	addi	a0,a0,1972 # 80002338 <etext+0x338>
    80000b8c:	b2fff0ef          	jal	800006ba <printf>
}
    80000b90:	60a2                	ld	ra,8(sp)
    80000b92:	6402                	ld	s0,0(sp)
    80000b94:	0141                	addi	sp,sp,16
    80000b96:	8082                	ret

0000000080000b98 <kalloc>:

// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
void *kalloc(void) {
    80000b98:	1101                	addi	sp,sp,-32
    80000b9a:	ec06                	sd	ra,24(sp)
    80000b9c:	e822                	sd	s0,16(sp)
    80000b9e:	e426                	sd	s1,8(sp)
    80000ba0:	1000                	addi	s0,sp,32
  struct run *r;

  r = kmem.freelist;
    80000ba2:	00002497          	auipc	s1,0x2
    80000ba6:	2664b483          	ld	s1,614(s1) # 80002e08 <kmem>
  if (r)
    80000baa:	c899                	beqz	s1,80000bc0 <kalloc+0x28>
    kmem.freelist = r->next;
    80000bac:	609c                	ld	a5,0(s1)
    80000bae:	00002717          	auipc	a4,0x2
    80000bb2:	24f73d23          	sd	a5,602(a4) # 80002e08 <kmem>

  if (r)
    memset((char *)r, 5, PGSIZE); // fill with junk
    80000bb6:	6605                	lui	a2,0x1
    80000bb8:	4595                	li	a1,5
    80000bba:	8526                	mv	a0,s1
    80000bbc:	010000ef          	jal	80000bcc <memset>
  return (void *)r;
}
    80000bc0:	8526                	mv	a0,s1
    80000bc2:	60e2                	ld	ra,24(sp)
    80000bc4:	6442                	ld	s0,16(sp)
    80000bc6:	64a2                	ld	s1,8(sp)
    80000bc8:	6105                	addi	sp,sp,32
    80000bca:	8082                	ret

0000000080000bcc <memset>:
#include "types.h"

void*
memset(void *dst, int c, uint n)
{
    80000bcc:	1141                	addi	sp,sp,-16
    80000bce:	e406                	sd	ra,8(sp)
    80000bd0:	e022                	sd	s0,0(sp)
    80000bd2:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
    80000bd4:	ca19                	beqz	a2,80000bea <memset+0x1e>
    80000bd6:	87aa                	mv	a5,a0
    80000bd8:	1602                	slli	a2,a2,0x20
    80000bda:	9201                	srli	a2,a2,0x20
    80000bdc:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    80000be0:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
    80000be4:	0785                	addi	a5,a5,1
    80000be6:	fee79de3          	bne	a5,a4,80000be0 <memset+0x14>
  }
  return dst;
    80000bea:	60a2                	ld	ra,8(sp)
    80000bec:	6402                	ld	s0,0(sp)
    80000bee:	0141                	addi	sp,sp,16
    80000bf0:	8082                	ret

0000000080000bf2 <test_printf_basic>:
uint64 save_context_start_time=0;
uint64 save_context_end_time=0;
uint64 load_context_start_time=0;
uint64 load_context_end_time=0;

void test_printf_basic() {
    80000bf2:	1141                	addi	sp,sp,-16
    80000bf4:	e406                	sd	ra,8(sp)
    80000bf6:	e022                	sd	s0,0(sp)
    80000bf8:	0800                	addi	s0,sp,16
  printf("Testing integer: %d\n", 42);
    80000bfa:	02a00593          	li	a1,42
    80000bfe:	00001517          	auipc	a0,0x1
    80000c02:	75250513          	addi	a0,a0,1874 # 80002350 <etext+0x350>
    80000c06:	ab5ff0ef          	jal	800006ba <printf>
  printf("Testing negative: %d\n", -123);
    80000c0a:	f8500593          	li	a1,-123
    80000c0e:	00001517          	auipc	a0,0x1
    80000c12:	75a50513          	addi	a0,a0,1882 # 80002368 <etext+0x368>
    80000c16:	aa5ff0ef          	jal	800006ba <printf>
  printf("Testing zero: %d\n", 0);
    80000c1a:	4581                	li	a1,0
    80000c1c:	00001517          	auipc	a0,0x1
    80000c20:	76450513          	addi	a0,a0,1892 # 80002380 <etext+0x380>
    80000c24:	a97ff0ef          	jal	800006ba <printf>
  printf("Testing hex: 0x%x\n", 0xABC);
    80000c28:	6585                	lui	a1,0x1
    80000c2a:	abc58593          	addi	a1,a1,-1348 # abc <_entry-0x7ffff544>
    80000c2e:	00001517          	auipc	a0,0x1
    80000c32:	76a50513          	addi	a0,a0,1898 # 80002398 <etext+0x398>
    80000c36:	a85ff0ef          	jal	800006ba <printf>
  printf("Testing string: %s\n", "Hello");
    80000c3a:	00001597          	auipc	a1,0x1
    80000c3e:	77658593          	addi	a1,a1,1910 # 800023b0 <etext+0x3b0>
    80000c42:	00001517          	auipc	a0,0x1
    80000c46:	77650513          	addi	a0,a0,1910 # 800023b8 <etext+0x3b8>
    80000c4a:	a71ff0ef          	jal	800006ba <printf>
  printf("Testing char: %c\n", 'X');
    80000c4e:	05800593          	li	a1,88
    80000c52:	00001517          	auipc	a0,0x1
    80000c56:	77e50513          	addi	a0,a0,1918 # 800023d0 <etext+0x3d0>
    80000c5a:	a61ff0ef          	jal	800006ba <printf>
  printf("Testing percent: %%\n");
    80000c5e:	00001517          	auipc	a0,0x1
    80000c62:	78a50513          	addi	a0,a0,1930 # 800023e8 <etext+0x3e8>
    80000c66:	a55ff0ef          	jal	800006ba <printf>
}
    80000c6a:	60a2                	ld	ra,8(sp)
    80000c6c:	6402                	ld	s0,0(sp)
    80000c6e:	0141                	addi	sp,sp,16
    80000c70:	8082                	ret

0000000080000c72 <test_printf_edge_cases>:
void test_printf_edge_cases() {
    80000c72:	1141                	addi	sp,sp,-16
    80000c74:	e406                	sd	ra,8(sp)
    80000c76:	e022                	sd	s0,0(sp)
    80000c78:	0800                	addi	s0,sp,16
  printf("INT_MAX: %d\n", 2147483647);
    80000c7a:	800005b7          	lui	a1,0x80000
    80000c7e:	fff5c593          	not	a1,a1
    80000c82:	00001517          	auipc	a0,0x1
    80000c86:	77e50513          	addi	a0,a0,1918 # 80002400 <etext+0x400>
    80000c8a:	a31ff0ef          	jal	800006ba <printf>
  printf("INT_MIN: %d\n", -2147483648);
    80000c8e:	800005b7          	lui	a1,0x80000
    80000c92:	00001517          	auipc	a0,0x1
    80000c96:	77e50513          	addi	a0,a0,1918 # 80002410 <etext+0x410>
    80000c9a:	a21ff0ef          	jal	800006ba <printf>
  printf("NULL string: %s\n", (char *)0);
    80000c9e:	4581                	li	a1,0
    80000ca0:	00001517          	auipc	a0,0x1
    80000ca4:	78050513          	addi	a0,a0,1920 # 80002420 <etext+0x420>
    80000ca8:	a13ff0ef          	jal	800006ba <printf>
  printf("Empty string: %s\n", "");
    80000cac:	00002597          	auipc	a1,0x2
    80000cb0:	92c58593          	addi	a1,a1,-1748 # 800025d8 <etext+0x5d8>
    80000cb4:	00001517          	auipc	a0,0x1
    80000cb8:	78450513          	addi	a0,a0,1924 # 80002438 <etext+0x438>
    80000cbc:	9ffff0ef          	jal	800006ba <printf>
}
    80000cc0:	60a2                	ld	ra,8(sp)
    80000cc2:	6402                	ld	s0,0(sp)
    80000cc4:	0141                	addi	sp,sp,16
    80000cc6:	8082                	ret

0000000080000cc8 <test_clear_line>:
void test_clear_line() {
    80000cc8:	1141                	addi	sp,sp,-16
    80000cca:	e406                	sd	ra,8(sp)
    80000ccc:	e022                	sd	s0,0(sp)
    80000cce:	0800                	addi	s0,sp,16
  printf("CLEAR_LINE TESTS START:\n");
    80000cd0:	00001517          	auipc	a0,0x1
    80000cd4:	78050513          	addi	a0,a0,1920 # 80002450 <etext+0x450>
    80000cd8:	9e3ff0ef          	jal	800006ba <printf>
  printf("This line will be cleared.");
    80000cdc:	00001517          	auipc	a0,0x1
    80000ce0:	79450513          	addi	a0,a0,1940 # 80002470 <etext+0x470>
    80000ce4:	9d7ff0ef          	jal	800006ba <printf>
  clear_line();
    80000ce8:	ea4ff0ef          	jal	8000038c <clear_line>
  printf("Line cleared!\n");
    80000cec:	00001517          	auipc	a0,0x1
    80000cf0:	7a450513          	addi	a0,a0,1956 # 80002490 <etext+0x490>
    80000cf4:	9c7ff0ef          	jal	800006ba <printf>
  printf("CLEAR_LINE TESTS END:\n\n");
    80000cf8:	00001517          	auipc	a0,0x1
    80000cfc:	7a850513          	addi	a0,a0,1960 # 800024a0 <etext+0x4a0>
    80000d00:	9bbff0ef          	jal	800006ba <printf>
}
    80000d04:	60a2                	ld	ra,8(sp)
    80000d06:	6402                	ld	s0,0(sp)
    80000d08:	0141                	addi	sp,sp,16
    80000d0a:	8082                	ret

0000000080000d0c <test_printf_color>:
void test_printf_color() {
    80000d0c:	1141                	addi	sp,sp,-16
    80000d0e:	e406                	sd	ra,8(sp)
    80000d10:	e022                	sd	s0,0(sp)
    80000d12:	0800                	addi	s0,sp,16
  printf("PRINTF_COLOR TESTS START:\n");
    80000d14:	00001517          	auipc	a0,0x1
    80000d18:	7a450513          	addi	a0,a0,1956 # 800024b8 <etext+0x4b8>
    80000d1c:	99fff0ef          	jal	800006ba <printf>
  printf_color(RED, "This is red text.\n");
    80000d20:	00001597          	auipc	a1,0x1
    80000d24:	7b858593          	addi	a1,a1,1976 # 800024d8 <etext+0x4d8>
    80000d28:	457d                	li	a0,31
    80000d2a:	80fff0ef          	jal	80000538 <printf_color>
  printf_color(GREEN, "This is green text.\n");
    80000d2e:	00001597          	auipc	a1,0x1
    80000d32:	7c258593          	addi	a1,a1,1986 # 800024f0 <etext+0x4f0>
    80000d36:	02000513          	li	a0,32
    80000d3a:	ffeff0ef          	jal	80000538 <printf_color>
  printf_color(BLUE, "This is blue text.\n");
    80000d3e:	00001597          	auipc	a1,0x1
    80000d42:	7ca58593          	addi	a1,a1,1994 # 80002508 <etext+0x508>
    80000d46:	02200513          	li	a0,34
    80000d4a:	feeff0ef          	jal	80000538 <printf_color>
  printf_color(CYAN, "This is cyan text.\n");
    80000d4e:	00001597          	auipc	a1,0x1
    80000d52:	7d258593          	addi	a1,a1,2002 # 80002520 <etext+0x520>
    80000d56:	02400513          	li	a0,36
    80000d5a:	fdeff0ef          	jal	80000538 <printf_color>
  printf("PRINTF_COLOR TESTS END\n\n");
    80000d5e:	00001517          	auipc	a0,0x1
    80000d62:	7da50513          	addi	a0,a0,2010 # 80002538 <etext+0x538>
    80000d66:	955ff0ef          	jal	800006ba <printf>
}
    80000d6a:	60a2                	ld	ra,8(sp)
    80000d6c:	6402                	ld	s0,0(sp)
    80000d6e:	0141                	addi	sp,sp,16
    80000d70:	8082                	ret

0000000080000d72 <test_clear_screen>:
void test_clear_screen() {
    80000d72:	1101                	addi	sp,sp,-32
    80000d74:	ec06                	sd	ra,24(sp)
    80000d76:	e822                	sd	s0,16(sp)
    80000d78:	1000                	addi	s0,sp,32
  printf("CLEAR_SCREEN TESTS START:\n");
    80000d7a:	00001517          	auipc	a0,0x1
    80000d7e:	7de50513          	addi	a0,a0,2014 # 80002558 <etext+0x558>
    80000d82:	939ff0ef          	jal	800006ba <printf>
  printf("This screen will be cleared in seconds...\n");
    80000d86:	00001517          	auipc	a0,0x1
    80000d8a:	7f250513          	addi	a0,a0,2034 # 80002578 <etext+0x578>
    80000d8e:	92dff0ef          	jal	800006ba <printf>
  // Simulate delay
  for (volatile int i = 0; i < 300000000; i++)
    80000d92:	fe042623          	sw	zero,-20(s0)
    80000d96:	fec42703          	lw	a4,-20(s0)
    80000d9a:	2701                	sext.w	a4,a4
    80000d9c:	11e1a7b7          	lui	a5,0x11e1a
    80000da0:	2ff78793          	addi	a5,a5,767 # 11e1a2ff <_entry-0x6e1e5d01>
    80000da4:	00e7cd63          	blt	a5,a4,80000dbe <test_clear_screen+0x4c>
    80000da8:	873e                	mv	a4,a5
    80000daa:	fec42783          	lw	a5,-20(s0)
    80000dae:	2785                	addiw	a5,a5,1
    80000db0:	fef42623          	sw	a5,-20(s0)
    80000db4:	fec42783          	lw	a5,-20(s0)
    80000db8:	2781                	sext.w	a5,a5
    80000dba:	fef758e3          	bge	a4,a5,80000daa <test_clear_screen+0x38>
    ;
  clear_screen();
    80000dbe:	deaff0ef          	jal	800003a8 <clear_screen>
  printf("Screen cleared!\n");
    80000dc2:	00001517          	auipc	a0,0x1
    80000dc6:	7e650513          	addi	a0,a0,2022 # 800025a8 <etext+0x5a8>
    80000dca:	8f1ff0ef          	jal	800006ba <printf>
  printf("CLEAR_SCREEN TESTS END\n\n");
    80000dce:	00001517          	auipc	a0,0x1
    80000dd2:	7f250513          	addi	a0,a0,2034 # 800025c0 <etext+0x5c0>
    80000dd6:	8e5ff0ef          	jal	800006ba <printf>
}
    80000dda:	60e2                	ld	ra,24(sp)
    80000ddc:	6442                	ld	s0,16(sp)
    80000dde:	6105                	addi	sp,sp,32
    80000de0:	8082                	ret

0000000080000de2 <test_lab1>:

void test_lab1() { uart_puts("Hello OS from Hypnotised\n"); }
    80000de2:	1141                	addi	sp,sp,-16
    80000de4:	e406                	sd	ra,8(sp)
    80000de6:	e022                	sd	s0,0(sp)
    80000de8:	0800                	addi	s0,sp,16
    80000dea:	00001517          	auipc	a0,0x1
    80000dee:	7f650513          	addi	a0,a0,2038 # 800025e0 <etext+0x5e0>
    80000df2:	c27ff0ef          	jal	80000a18 <uart_puts>
    80000df6:	60a2                	ld	ra,8(sp)
    80000df8:	6402                	ld	s0,0(sp)
    80000dfa:	0141                	addi	sp,sp,16
    80000dfc:	8082                	ret

0000000080000dfe <test_lab2>:

void test_lab2() {
    80000dfe:	1141                	addi	sp,sp,-16
    80000e00:	e406                	sd	ra,8(sp)
    80000e02:	e022                	sd	s0,0(sp)
    80000e04:	0800                	addi	s0,sp,16
  printf("LAB2 TEST STARTS:\n");
    80000e06:	00001517          	auipc	a0,0x1
    80000e0a:	7fa50513          	addi	a0,a0,2042 # 80002600 <etext+0x600>
    80000e0e:	8adff0ef          	jal	800006ba <printf>
  test_printf_basic();
    80000e12:	de1ff0ef          	jal	80000bf2 <test_printf_basic>
  test_printf_edge_cases();
    80000e16:	e5dff0ef          	jal	80000c72 <test_printf_edge_cases>
  test_clear_line();
    80000e1a:	eafff0ef          	jal	80000cc8 <test_clear_line>
  test_printf_color();
    80000e1e:	eefff0ef          	jal	80000d0c <test_printf_color>
  test_clear_screen();
    80000e22:	f51ff0ef          	jal	80000d72 <test_clear_screen>
  printf("LAB2 TEST over:\n\n");
    80000e26:	00001517          	auipc	a0,0x1
    80000e2a:	7f250513          	addi	a0,a0,2034 # 80002618 <etext+0x618>
    80000e2e:	88dff0ef          	jal	800006ba <printf>
}
    80000e32:	60a2                	ld	ra,8(sp)
    80000e34:	6402                	ld	s0,0(sp)
    80000e36:	0141                	addi	sp,sp,16
    80000e38:	8082                	ret

0000000080000e3a <test_physical_memory>:

void test_physical_memory(void) {
    80000e3a:	1101                	addi	sp,sp,-32
    80000e3c:	ec06                	sd	ra,24(sp)
    80000e3e:	e822                	sd	s0,16(sp)
    80000e40:	e426                	sd	s1,8(sp)
    80000e42:	e04a                	sd	s2,0(sp)
    80000e44:	1000                	addi	s0,sp,32
  printf_color(RED, "test_physical_memory starts:\n");
    80000e46:	00001597          	auipc	a1,0x1
    80000e4a:	7ea58593          	addi	a1,a1,2026 # 80002630 <etext+0x630>
    80000e4e:	457d                	li	a0,31
    80000e50:	ee8ff0ef          	jal	80000538 <printf_color>
  void *page1 = kalloc();
    80000e54:	d45ff0ef          	jal	80000b98 <kalloc>
    80000e58:	84aa                	mv	s1,a0
  printf("page1 allocated at %p\n", page1);
    80000e5a:	85aa                	mv	a1,a0
    80000e5c:	00001517          	auipc	a0,0x1
    80000e60:	7f450513          	addi	a0,a0,2036 # 80002650 <etext+0x650>
    80000e64:	857ff0ef          	jal	800006ba <printf>
  void *page2 = kalloc();
    80000e68:	d31ff0ef          	jal	80000b98 <kalloc>
    80000e6c:	892a                	mv	s2,a0
  printf("page2 allocated at %p\n", page2);
    80000e6e:	85aa                	mv	a1,a0
    80000e70:	00001517          	auipc	a0,0x1
    80000e74:	7f850513          	addi	a0,a0,2040 # 80002668 <etext+0x668>
    80000e78:	843ff0ef          	jal	800006ba <printf>
  assert(page1 != page2);
    80000e7c:	07248663          	beq	s1,s2,80000ee8 <test_physical_memory+0xae>
  printf("page1 != page2\n");
    80000e80:	00002517          	auipc	a0,0x2
    80000e84:	82050513          	addi	a0,a0,-2016 # 800026a0 <etext+0x6a0>
    80000e88:	833ff0ef          	jal	800006ba <printf>
  assert(((uint64)page1 & 0xFFF) == 0);
    80000e8c:	03449793          	slli	a5,s1,0x34
    80000e90:	efad                	bnez	a5,80000f0a <test_physical_memory+0xd0>
  printf("page1 is page aligned\n");
    80000e92:	00002517          	auipc	a0,0x2
    80000e96:	83e50513          	addi	a0,a0,-1986 # 800026d0 <etext+0x6d0>
    80000e9a:	821ff0ef          	jal	800006ba <printf>

  *(int *)page1 = 0x12345678;
    80000e9e:	123457b7          	lui	a5,0x12345
    80000ea2:	67878793          	addi	a5,a5,1656 # 12345678 <_entry-0x6dcba988>
    80000ea6:	c09c                	sw	a5,0(s1)
  assert(*(int *)page1 == 0x12345678);

  kfree(page1);
    80000ea8:	8526                	mv	a0,s1
    80000eaa:	b97ff0ef          	jal	80000a40 <kfree>
  void *page3 = kalloc();
    80000eae:	cebff0ef          	jal	80000b98 <kalloc>
    80000eb2:	84aa                	mv	s1,a0
  printf("page3 allocated at %p\n", page3);
    80000eb4:	85aa                	mv	a1,a0
    80000eb6:	00002517          	auipc	a0,0x2
    80000eba:	83250513          	addi	a0,a0,-1998 # 800026e8 <etext+0x6e8>
    80000ebe:	ffcff0ef          	jal	800006ba <printf>

  kfree(page2);
    80000ec2:	854a                	mv	a0,s2
    80000ec4:	b7dff0ef          	jal	80000a40 <kfree>
  kfree((page3));
    80000ec8:	8526                	mv	a0,s1
    80000eca:	b77ff0ef          	jal	80000a40 <kfree>

  printf_color(RED, "test_physical_memory ends:\n\n");
    80000ece:	00002597          	auipc	a1,0x2
    80000ed2:	83258593          	addi	a1,a1,-1998 # 80002700 <etext+0x700>
    80000ed6:	457d                	li	a0,31
    80000ed8:	e60ff0ef          	jal	80000538 <printf_color>
}
    80000edc:	60e2                	ld	ra,24(sp)
    80000ede:	6442                	ld	s0,16(sp)
    80000ee0:	64a2                	ld	s1,8(sp)
    80000ee2:	6902                	ld	s2,0(sp)
    80000ee4:	6105                	addi	sp,sp,32
    80000ee6:	8082                	ret
  assert(page1 != page2);
    80000ee8:	00002697          	auipc	a3,0x2
    80000eec:	ef068693          	addi	a3,a3,-272 # 80002dd8 <__func__.1>
    80000ef0:	04700613          	li	a2,71
    80000ef4:	00001597          	auipc	a1,0x1
    80000ef8:	78c58593          	addi	a1,a1,1932 # 80002680 <etext+0x680>
    80000efc:	00001517          	auipc	a0,0x1
    80000f00:	79450513          	addi	a0,a0,1940 # 80002690 <etext+0x690>
    80000f04:	29d000ef          	jal	800019a0 <__assert_fail>
    80000f08:	bfa5                	j	80000e80 <test_physical_memory+0x46>
  assert(((uint64)page1 & 0xFFF) == 0);
    80000f0a:	00002697          	auipc	a3,0x2
    80000f0e:	ece68693          	addi	a3,a3,-306 # 80002dd8 <__func__.1>
    80000f12:	04900613          	li	a2,73
    80000f16:	00001597          	auipc	a1,0x1
    80000f1a:	76a58593          	addi	a1,a1,1898 # 80002680 <etext+0x680>
    80000f1e:	00001517          	auipc	a0,0x1
    80000f22:	79250513          	addi	a0,a0,1938 # 800026b0 <etext+0x6b0>
    80000f26:	27b000ef          	jal	800019a0 <__assert_fail>
    80000f2a:	b7a5                	j	80000e92 <test_physical_memory+0x58>

0000000080000f2c <test_pagetable>:

void test_pagetable(void) {
    80000f2c:	1101                	addi	sp,sp,-32
    80000f2e:	ec06                	sd	ra,24(sp)
    80000f30:	e822                	sd	s0,16(sp)
    80000f32:	1000                	addi	s0,sp,32
  printf_color(RED, "test_pagetable starts:\n");
    80000f34:	00001597          	auipc	a1,0x1
    80000f38:	7ec58593          	addi	a1,a1,2028 # 80002720 <etext+0x720>
    80000f3c:	457d                	li	a0,31
    80000f3e:	dfaff0ef          	jal	80000538 <printf_color>

  pagetable_t pt = uvmcreate();
    80000f42:	70a000ef          	jal	8000164c <uvmcreate>

  if (!pt) {
    80000f46:	c551                	beqz	a0,80000fd2 <test_pagetable+0xa6>
    80000f48:	e426                	sd	s1,8(sp)
    80000f4a:	e04a                	sd	s2,0(sp)
    80000f4c:	84aa                	mv	s1,a0
    printf("test_pagetable:error to create pagetable\n");
    return;
  }
  uint64 va = 0x1000000;
  uint64 pa = (uint64)kalloc();
    80000f4e:	c4bff0ef          	jal	80000b98 <kalloc>
    80000f52:	86aa                	mv	a3,a0
    80000f54:	892a                	mv	s2,a0
  assert(mappages(pt, va, PGSIZE, pa, PTE_R | PTE_W) == 0);
    80000f56:	4719                	li	a4,6
    80000f58:	6605                	lui	a2,0x1
    80000f5a:	010005b7          	lui	a1,0x1000
    80000f5e:	8526                	mv	a0,s1
    80000f60:	42e000ef          	jal	8000138e <mappages>
    80000f64:	ed35                	bnez	a0,80000fe0 <test_pagetable+0xb4>

  pte_t *pte = walk(pt, va, 0);
    80000f66:	4601                	li	a2,0
    80000f68:	010005b7          	lui	a1,0x1000
    80000f6c:	8526                	mv	a0,s1
    80000f6e:	386000ef          	jal	800012f4 <walk>
    80000f72:	84aa                	mv	s1,a0
  assert(pte != 0 && (*pte & PTE_V));
    80000f74:	c501                	beqz	a0,80000f7c <test_pagetable+0x50>
    80000f76:	611c                	ld	a5,0(a0)
    80000f78:	8b85                	andi	a5,a5,1
    80000f7a:	e38d                	bnez	a5,80000f9c <test_pagetable+0x70>
    80000f7c:	00002697          	auipc	a3,0x2
    80000f80:	e7468693          	addi	a3,a3,-396 # 80002df0 <__func__.0>
    80000f84:	06700613          	li	a2,103
    80000f88:	00001597          	auipc	a1,0x1
    80000f8c:	6f858593          	addi	a1,a1,1784 # 80002680 <etext+0x680>
    80000f90:	00002517          	auipc	a0,0x2
    80000f94:	81050513          	addi	a0,a0,-2032 # 800027a0 <etext+0x7a0>
    80000f98:	209000ef          	jal	800019a0 <__assert_fail>
  assert(PTE2PA(*pte) == pa);
    80000f9c:	609c                	ld	a5,0(s1)
    80000f9e:	83a9                	srli	a5,a5,0xa
    80000fa0:	07b2                	slli	a5,a5,0xc
    80000fa2:	07279063          	bne	a5,s2,80001002 <test_pagetable+0xd6>

  assert(*pte & PTE_R);
    80000fa6:	609c                	ld	a5,0(s1)
    80000fa8:	8b89                	andi	a5,a5,2
    80000faa:	cfad                	beqz	a5,80001024 <test_pagetable+0xf8>
  assert(*pte & PTE_W);
    80000fac:	609c                	ld	a5,0(s1)
    80000fae:	8b91                	andi	a5,a5,4
    80000fb0:	cbd9                	beqz	a5,80001046 <test_pagetable+0x11a>
  assert(!(*pte & PTE_X));
    80000fb2:	609c                	ld	a5,0(s1)
    80000fb4:	8ba1                	andi	a5,a5,8
    80000fb6:	ebcd                	bnez	a5,80001068 <test_pagetable+0x13c>

  printf_color(RED, "test_pagetable ends\n\n");
    80000fb8:	00002597          	auipc	a1,0x2
    80000fbc:	85058593          	addi	a1,a1,-1968 # 80002808 <etext+0x808>
    80000fc0:	457d                	li	a0,31
    80000fc2:	d76ff0ef          	jal	80000538 <printf_color>
    80000fc6:	64a2                	ld	s1,8(sp)
    80000fc8:	6902                	ld	s2,0(sp)
}
    80000fca:	60e2                	ld	ra,24(sp)
    80000fcc:	6442                	ld	s0,16(sp)
    80000fce:	6105                	addi	sp,sp,32
    80000fd0:	8082                	ret
    printf("test_pagetable:error to create pagetable\n");
    80000fd2:	00001517          	auipc	a0,0x1
    80000fd6:	76650513          	addi	a0,a0,1894 # 80002738 <etext+0x738>
    80000fda:	ee0ff0ef          	jal	800006ba <printf>
    return;
    80000fde:	b7f5                	j	80000fca <test_pagetable+0x9e>
  assert(mappages(pt, va, PGSIZE, pa, PTE_R | PTE_W) == 0);
    80000fe0:	00002697          	auipc	a3,0x2
    80000fe4:	e1068693          	addi	a3,a3,-496 # 80002df0 <__func__.0>
    80000fe8:	06400613          	li	a2,100
    80000fec:	00001597          	auipc	a1,0x1
    80000ff0:	69458593          	addi	a1,a1,1684 # 80002680 <etext+0x680>
    80000ff4:	00001517          	auipc	a0,0x1
    80000ff8:	77450513          	addi	a0,a0,1908 # 80002768 <etext+0x768>
    80000ffc:	1a5000ef          	jal	800019a0 <__assert_fail>
    80001000:	b79d                	j	80000f66 <test_pagetable+0x3a>
  assert(PTE2PA(*pte) == pa);
    80001002:	00002697          	auipc	a3,0x2
    80001006:	dee68693          	addi	a3,a3,-530 # 80002df0 <__func__.0>
    8000100a:	06800613          	li	a2,104
    8000100e:	00001597          	auipc	a1,0x1
    80001012:	67258593          	addi	a1,a1,1650 # 80002680 <etext+0x680>
    80001016:	00001517          	auipc	a0,0x1
    8000101a:	7aa50513          	addi	a0,a0,1962 # 800027c0 <etext+0x7c0>
    8000101e:	183000ef          	jal	800019a0 <__assert_fail>
    80001022:	b751                	j	80000fa6 <test_pagetable+0x7a>
  assert(*pte & PTE_R);
    80001024:	00002697          	auipc	a3,0x2
    80001028:	dcc68693          	addi	a3,a3,-564 # 80002df0 <__func__.0>
    8000102c:	06a00613          	li	a2,106
    80001030:	00001597          	auipc	a1,0x1
    80001034:	65058593          	addi	a1,a1,1616 # 80002680 <etext+0x680>
    80001038:	00001517          	auipc	a0,0x1
    8000103c:	7a050513          	addi	a0,a0,1952 # 800027d8 <etext+0x7d8>
    80001040:	161000ef          	jal	800019a0 <__assert_fail>
    80001044:	b7a5                	j	80000fac <test_pagetable+0x80>
  assert(*pte & PTE_W);
    80001046:	00002697          	auipc	a3,0x2
    8000104a:	daa68693          	addi	a3,a3,-598 # 80002df0 <__func__.0>
    8000104e:	06b00613          	li	a2,107
    80001052:	00001597          	auipc	a1,0x1
    80001056:	62e58593          	addi	a1,a1,1582 # 80002680 <etext+0x680>
    8000105a:	00001517          	auipc	a0,0x1
    8000105e:	78e50513          	addi	a0,a0,1934 # 800027e8 <etext+0x7e8>
    80001062:	13f000ef          	jal	800019a0 <__assert_fail>
    80001066:	b7b1                	j	80000fb2 <test_pagetable+0x86>
  assert(!(*pte & PTE_X));
    80001068:	00002697          	auipc	a3,0x2
    8000106c:	d8868693          	addi	a3,a3,-632 # 80002df0 <__func__.0>
    80001070:	06c00613          	li	a2,108
    80001074:	00001597          	auipc	a1,0x1
    80001078:	60c58593          	addi	a1,a1,1548 # 80002680 <etext+0x680>
    8000107c:	00001517          	auipc	a0,0x1
    80001080:	77c50513          	addi	a0,a0,1916 # 800027f8 <etext+0x7f8>
    80001084:	11d000ef          	jal	800019a0 <__assert_fail>
    80001088:	bf05                	j	80000fb8 <test_pagetable+0x8c>

000000008000108a <test_lab3>:

void test_lab3() {
    8000108a:	1141                	addi	sp,sp,-16
    8000108c:	e406                	sd	ra,8(sp)
    8000108e:	e022                	sd	s0,0(sp)
    80001090:	0800                	addi	s0,sp,16
  printf("LAB3 TEST STARTS:\n");
    80001092:	00001517          	auipc	a0,0x1
    80001096:	78e50513          	addi	a0,a0,1934 # 80002820 <etext+0x820>
    8000109a:	e20ff0ef          	jal	800006ba <printf>
  kinit();
    8000109e:	a6bff0ef          	jal	80000b08 <kinit>
  kvminit();
    800010a2:	470000ef          	jal	80001512 <kvminit>
  kvminithart();
    800010a6:	56e000ef          	jal	80001614 <kvminithart>
  dump_kernel_pagetable();
    800010aa:	540000ef          	jal	800015ea <dump_kernel_pagetable>
  test_physical_memory();
    800010ae:	d8dff0ef          	jal	80000e3a <test_physical_memory>
  test_pagetable();
    800010b2:	e7bff0ef          	jal	80000f2c <test_pagetable>
  printf("LAB3 TEST over:\n\n");
    800010b6:	00001517          	auipc	a0,0x1
    800010ba:	78250513          	addi	a0,a0,1922 # 80002838 <etext+0x838>
    800010be:	dfcff0ef          	jal	800006ba <printf>
}
    800010c2:	60a2                	ld	ra,8(sp)
    800010c4:	6402                	ld	s0,0(sp)
    800010c6:	0141                	addi	sp,sp,16
    800010c8:	8082                	ret

00000000800010ca <test_timer_interrupt>:

void test_timer_interrupt() {
    800010ca:	715d                	addi	sp,sp,-80
    800010cc:	e486                	sd	ra,72(sp)
    800010ce:	e0a2                	sd	s0,64(sp)
    800010d0:	0880                	addi	s0,sp,80
  printf_color(RED, "test_timer_interrupt starts:\n");
    800010d2:	00001597          	auipc	a1,0x1
    800010d6:	77e58593          	addi	a1,a1,1918 # 80002850 <etext+0x850>
    800010da:	457d                	li	a0,31
    800010dc:	c5cff0ef          	jal	80000538 <printf_color>
  asm volatile("csrr %0, time" : "=r" (x) );
    800010e0:	c01025f3          	rdtime	a1

  uint64 start_time = r_time();
  printf("Start time: %d\n", start_time);
    800010e4:	00001517          	auipc	a0,0x1
    800010e8:	78c50513          	addi	a0,a0,1932 # 80002870 <etext+0x870>
    800010ec:	dceff0ef          	jal	800006ba <printf>
  // int interrupt_count = 0;

  // volatile int *test_flag = &interrupt_count;

  while (ticks < 5) {
    800010f0:	00002597          	auipc	a1,0x2
    800010f4:	d585a583          	lw	a1,-680(a1) # 80002e48 <ticks>
    800010f8:	4791                	li	a5,4
    800010fa:	08b7e563          	bltu	a5,a1,80001184 <test_timer_interrupt+0xba>
    800010fe:	fc26                	sd	s1,56(sp)
    80001100:	f84a                	sd	s2,48(sp)
    80001102:	f44e                	sd	s3,40(sp)
    80001104:	f052                	sd	s4,32(sp)
    80001106:	ec56                	sd	s5,24(sp)
    80001108:	e85a                	sd	s6,16(sp)
    printf("Waiting for timer interrupts... Current count: %d\n", ticks);
    8000110a:	00001b17          	auipc	s6,0x1
    8000110e:	776b0b13          	addi	s6,s6,1910 # 80002880 <etext+0x880>
    printf("Current time: %d\n", r_time());
    80001112:	00001a97          	auipc	s5,0x1
    80001116:	7a6a8a93          	addi	s5,s5,1958 # 800028b8 <etext+0x8b8>
    printf("stimecmp register: %d\n", r_stimecmp());
    8000111a:	00001a17          	auipc	s4,0x1
    8000111e:	7b6a0a13          	addi	s4,s4,1974 # 800028d0 <etext+0x8d0>
    // 延时
    for (volatile int i = 0; i < 10000000; i++)
    80001122:	009894b7          	lui	s1,0x989
    80001126:	67f48493          	addi	s1,s1,1663 # 98967f <_entry-0x7f676981>
  while (ticks < 5) {
    8000112a:	00002997          	auipc	s3,0x2
    8000112e:	d1e98993          	addi	s3,s3,-738 # 80002e48 <ticks>
    80001132:	893e                	mv	s2,a5
    printf("Waiting for timer interrupts... Current count: %d\n", ticks);
    80001134:	855a                	mv	a0,s6
    80001136:	d84ff0ef          	jal	800006ba <printf>
    8000113a:	c01025f3          	rdtime	a1
    printf("Current time: %d\n", r_time());
    8000113e:	8556                	mv	a0,s5
    80001140:	d7aff0ef          	jal	800006ba <printf>
  asm volatile("csrr %0, 0x14d" : "=r" (x) );
    80001144:	14d025f3          	csrr	a1,stimecmp
    printf("stimecmp register: %d\n", r_stimecmp());
    80001148:	8552                	mv	a0,s4
    8000114a:	d70ff0ef          	jal	800006ba <printf>
    for (volatile int i = 0; i < 10000000; i++)
    8000114e:	fa042e23          	sw	zero,-68(s0)
    80001152:	fbc42783          	lw	a5,-68(s0)
    80001156:	2781                	sext.w	a5,a5
    80001158:	00f4cc63          	blt	s1,a5,80001170 <test_timer_interrupt+0xa6>
    8000115c:	fbc42783          	lw	a5,-68(s0)
    80001160:	2785                	addiw	a5,a5,1
    80001162:	faf42e23          	sw	a5,-68(s0)
    80001166:	fbc42783          	lw	a5,-68(s0)
    8000116a:	2781                	sext.w	a5,a5
    8000116c:	fef4d8e3          	bge	s1,a5,8000115c <test_timer_interrupt+0x92>
  while (ticks < 5) {
    80001170:	0009a583          	lw	a1,0(s3)
    80001174:	fcb970e3          	bgeu	s2,a1,80001134 <test_timer_interrupt+0x6a>
    80001178:	74e2                	ld	s1,56(sp)
    8000117a:	7942                	ld	s2,48(sp)
    8000117c:	79a2                	ld	s3,40(sp)
    8000117e:	7a02                	ld	s4,32(sp)
    80001180:	6ae2                	ld	s5,24(sp)
    80001182:	6b42                	ld	s6,16(sp)
  asm volatile("csrr %0, time" : "=r" (x) );
    80001184:	c01025f3          	rdtime	a1
      ;
  }
  uint64 end_time = r_time();
  printf("End time: %d\n", end_time);
    80001188:	00001517          	auipc	a0,0x1
    8000118c:	76050513          	addi	a0,a0,1888 # 800028e8 <etext+0x8e8>
    80001190:	d2aff0ef          	jal	800006ba <printf>

  printf_color(RED, "test_timer_interrupt ends:\n\n");
    80001194:	00001597          	auipc	a1,0x1
    80001198:	76458593          	addi	a1,a1,1892 # 800028f8 <etext+0x8f8>
    8000119c:	457d                	li	a0,31
    8000119e:	b9aff0ef          	jal	80000538 <printf_color>
}
    800011a2:	60a6                	ld	ra,72(sp)
    800011a4:	6406                	ld	s0,64(sp)
    800011a6:	6161                	addi	sp,sp,80
    800011a8:	8082                	ret

00000000800011aa <test_exception_handling>:

void test_exception_handling() {
    800011aa:	1141                	addi	sp,sp,-16
    800011ac:	e406                	sd	ra,8(sp)
    800011ae:	e022                	sd	s0,0(sp)
    800011b0:	0800                	addi	s0,sp,16
  printf_color(RED, "test_exception_handling starts:\n");
    800011b2:	00001597          	auipc	a1,0x1
    800011b6:	76658593          	addi	a1,a1,1894 # 80002918 <etext+0x918>
    800011ba:	457d                	li	a0,31
    800011bc:	b7cff0ef          	jal	80000538 <printf_color>
  // 内存访问异常
 // volatile uint64 *invalid_addr = (uint64 *)0xFFFFFFFFFFFF; // 一个无效地址
 // uint64 val = *invalid_addr; // 尝试读该地址，触发 load page fault
 // printf("Read value: %p\n", val);

  printf_color(RED, "test_exception_handling ends:\n\n");
    800011c0:	00001597          	auipc	a1,0x1
    800011c4:	78058593          	addi	a1,a1,1920 # 80002940 <etext+0x940>
    800011c8:	457d                	li	a0,31
    800011ca:	b6eff0ef          	jal	80000538 <printf_color>
}
    800011ce:	60a2                	ld	ra,8(sp)
    800011d0:	6402                	ld	s0,0(sp)
    800011d2:	0141                	addi	sp,sp,16
    800011d4:	8082                	ret

00000000800011d6 <test_interrupt_overhead>:

void test_interrupt_overhead(void) {
    800011d6:	1141                	addi	sp,sp,-16
    800011d8:	e406                	sd	ra,8(sp)
    800011da:	e022                	sd	s0,0(sp)
    800011dc:	0800                	addi	s0,sp,16
  printf_color(RED, "test_interrupt_overhead starts:\n");
    800011de:	00001597          	auipc	a1,0x1
    800011e2:	78258593          	addi	a1,a1,1922 # 80002960 <etext+0x960>
    800011e6:	457d                	li	a0,31
    800011e8:	b50ff0ef          	jal	80000538 <printf_color>
  // 测量中断处理的时间开销
  printf("interrupt consumes: %d\n",interrupt_end_time - interrupt_start_time);
    800011ec:	00002597          	auipc	a1,0x2
    800011f0:	c445b583          	ld	a1,-956(a1) # 80002e30 <interrupt_end_time>
    800011f4:	00002797          	auipc	a5,0x2
    800011f8:	c447b783          	ld	a5,-956(a5) # 80002e38 <interrupt_start_time>
    800011fc:	8d9d                	sub	a1,a1,a5
    800011fe:	00001517          	auipc	a0,0x1
    80001202:	78a50513          	addi	a0,a0,1930 # 80002988 <etext+0x988>
    80001206:	cb4ff0ef          	jal	800006ba <printf>
  // 测量上下文切换的成本
  printf("save context consumes: %d\n",save_context_end_time-save_context_start_time);
    8000120a:	00002597          	auipc	a1,0x2
    8000120e:	c165b583          	ld	a1,-1002(a1) # 80002e20 <save_context_end_time>
    80001212:	00002797          	auipc	a5,0x2
    80001216:	c167b783          	ld	a5,-1002(a5) # 80002e28 <save_context_start_time>
    8000121a:	8d9d                	sub	a1,a1,a5
    8000121c:	00001517          	auipc	a0,0x1
    80001220:	78450513          	addi	a0,a0,1924 # 800029a0 <etext+0x9a0>
    80001224:	c96ff0ef          	jal	800006ba <printf>
  printf("load context consumes: %d\n",
    80001228:	00002597          	auipc	a1,0x2
    8000122c:	be85b583          	ld	a1,-1048(a1) # 80002e10 <load_context_end_time>
    80001230:	00002797          	auipc	a5,0x2
    80001234:	be87b783          	ld	a5,-1048(a5) # 80002e18 <load_context_start_time>
    80001238:	8d9d                	sub	a1,a1,a5
    8000123a:	00001517          	auipc	a0,0x1
    8000123e:	78650513          	addi	a0,a0,1926 # 800029c0 <etext+0x9c0>
    80001242:	c78ff0ef          	jal	800006ba <printf>
         load_context_end_time - load_context_start_time);
  // 分析中断频率对系统性能的影响
  printf_color(RED, "test_interrupt_overhead ends:\n\n");
    80001246:	00001597          	auipc	a1,0x1
    8000124a:	79a58593          	addi	a1,a1,1946 # 800029e0 <etext+0x9e0>
    8000124e:	457d                	li	a0,31
    80001250:	ae8ff0ef          	jal	80000538 <printf_color>
}
    80001254:	60a2                	ld	ra,8(sp)
    80001256:	6402                	ld	s0,0(sp)
    80001258:	0141                	addi	sp,sp,16
    8000125a:	8082                	ret

000000008000125c <test_lab4>:

void test_lab4() {
    8000125c:	1141                	addi	sp,sp,-16
    8000125e:	e406                	sd	ra,8(sp)
    80001260:	e022                	sd	s0,0(sp)
    80001262:	0800                	addi	s0,sp,16
  printf_color(RED, "LAB4 TEST STARTS:\n");
    80001264:	00001597          	auipc	a1,0x1
    80001268:	79c58593          	addi	a1,a1,1948 # 80002a00 <etext+0xa00>
    8000126c:	457d                	li	a0,31
    8000126e:	acaff0ef          	jal	80000538 <printf_color>
  test_timer_interrupt();
    80001272:	e59ff0ef          	jal	800010ca <test_timer_interrupt>
  test_exception_handling();
    80001276:	f35ff0ef          	jal	800011aa <test_exception_handling>
  test_interrupt_overhead();
    8000127a:	f5dff0ef          	jal	800011d6 <test_interrupt_overhead>
  printf_color(RED, "LAB4 TEST over:\n\n");
    8000127e:	00001597          	auipc	a1,0x1
    80001282:	79a58593          	addi	a1,a1,1946 # 80002a18 <etext+0xa18>
    80001286:	457d                	li	a0,31
    80001288:	ab0ff0ef          	jal	80000538 <printf_color>
}
    8000128c:	60a2                	ld	ra,8(sp)
    8000128e:	6402                	ld	s0,0(sp)
    80001290:	0141                	addi	sp,sp,16
    80001292:	8082                	ret

0000000080001294 <main>:

void main() {
    80001294:	1141                	addi	sp,sp,-16
    80001296:	e406                	sd	ra,8(sp)
    80001298:	e022                	sd	s0,0(sp)
    8000129a:	0800                	addi	s0,sp,16
  printf("\n");
    8000129c:	00001517          	auipc	a0,0x1
    800012a0:	38c50513          	addi	a0,a0,908 # 80002628 <etext+0x628>
    800012a4:	c16ff0ef          	jal	800006ba <printf>
  printf_color(CYAN, "xv6 kernel is booting~~~\n");
    800012a8:	00001597          	auipc	a1,0x1
    800012ac:	78858593          	addi	a1,a1,1928 # 80002a30 <etext+0xa30>
    800012b0:	02400513          	li	a0,36
    800012b4:	a84ff0ef          	jal	80000538 <printf_color>
  printf("\n");
    800012b8:	00001517          	auipc	a0,0x1
    800012bc:	37050513          	addi	a0,a0,880 # 80002628 <etext+0x628>
    800012c0:	bfaff0ef          	jal	800006ba <printf>
  // virtual memory
  kinit();
    800012c4:	845ff0ef          	jal	80000b08 <kinit>
  kvminit();
    800012c8:	24a000ef          	jal	80001512 <kvminit>
  kvminithart();
    800012cc:	348000ef          	jal	80001614 <kvminithart>
  // trap
  trapinithart();
    800012d0:	3a2000ef          	jal	80001672 <trapinithart>

  plicinit();
    800012d4:	64a000ef          	jal	8000191e <plicinit>
  plicinithart();
    800012d8:	66c000ef          	jal	80001944 <plicinithart>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    800012dc:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    800012e0:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    800012e4:	10079073          	csrw	sstatus,a5

  intr_on();

  test_lab4();
    800012e8:	f75ff0ef          	jal	8000125c <test_lab4>
    800012ec:	60a2                	ld	ra,8(sp)
    800012ee:	6402                	ld	s0,0(sp)
    800012f0:	0141                	addi	sp,sp,16
    800012f2:	8082                	ret

00000000800012f4 <walk>:
void kvmmap(pagetable_t kpgtbl, uint64 va, uint64 pa, uint64 sz, int perm) {
  if (mappages(kpgtbl, va, sz, pa, perm) != 0)
    panic("kvmmap");
}

pte_t *walk(pagetable_t pagetable, uint64 va, int alloc) {
    800012f4:	7139                	addi	sp,sp,-64
    800012f6:	fc06                	sd	ra,56(sp)
    800012f8:	f822                	sd	s0,48(sp)
    800012fa:	f426                	sd	s1,40(sp)
    800012fc:	f04a                	sd	s2,32(sp)
    800012fe:	ec4e                	sd	s3,24(sp)
    80001300:	e852                	sd	s4,16(sp)
    80001302:	e456                	sd	s5,8(sp)
    80001304:	e05a                	sd	s6,0(sp)
    80001306:	0080                	addi	s0,sp,64
    80001308:	84aa                	mv	s1,a0
    8000130a:	89ae                	mv	s3,a1
    8000130c:	8b32                	mv	s6,a2
  if (va >= MAXVA)
    8000130e:	57fd                	li	a5,-1
    80001310:	83e9                	srli	a5,a5,0x1a
    80001312:	4a79                	li	s4,30
    panic("walk");

  for (int level = 2; level > 0; level--) {
    80001314:	4ab1                	li	s5,12
  if (va >= MAXVA)
    80001316:	04b7e263          	bltu	a5,a1,8000135a <walk+0x66>
    pte_t *pte = &pagetable[PX(level, va)];
    8000131a:	0149d933          	srl	s2,s3,s4
    8000131e:	1ff97913          	andi	s2,s2,511
    80001322:	090e                	slli	s2,s2,0x3
    80001324:	9926                	add	s2,s2,s1
    if (*pte & PTE_V) {
    80001326:	00093483          	ld	s1,0(s2)
    8000132a:	0014f793          	andi	a5,s1,1
    8000132e:	cf85                	beqz	a5,80001366 <walk+0x72>
      pagetable = (pagetable_t)PTE2PA(*pte);
    80001330:	80a9                	srli	s1,s1,0xa
    80001332:	04b2                	slli	s1,s1,0xc
  for (int level = 2; level > 0; level--) {
    80001334:	3a5d                	addiw	s4,s4,-9
    80001336:	ff5a12e3          	bne	s4,s5,8000131a <walk+0x26>
        return 0;
      memset(pagetable, 0, PGSIZE);
      *pte = PA2PTE(pagetable) | PTE_V;
    }
  }
  return &pagetable[PX(0, va)];
    8000133a:	00c9d513          	srli	a0,s3,0xc
    8000133e:	1ff57513          	andi	a0,a0,511
    80001342:	050e                	slli	a0,a0,0x3
    80001344:	9526                	add	a0,a0,s1
}
    80001346:	70e2                	ld	ra,56(sp)
    80001348:	7442                	ld	s0,48(sp)
    8000134a:	74a2                	ld	s1,40(sp)
    8000134c:	7902                	ld	s2,32(sp)
    8000134e:	69e2                	ld	s3,24(sp)
    80001350:	6a42                	ld	s4,16(sp)
    80001352:	6aa2                	ld	s5,8(sp)
    80001354:	6b02                	ld	s6,0(sp)
    80001356:	6121                	addi	sp,sp,64
    80001358:	8082                	ret
    panic("walk");
    8000135a:	00001517          	auipc	a0,0x1
    8000135e:	6f650513          	addi	a0,a0,1782 # 80002a50 <etext+0xa50>
    80001362:	e52ff0ef          	jal	800009b4 <panic>
      if (!alloc || (pagetable = (pde_t *)kalloc()) == 0)
    80001366:	020b0263          	beqz	s6,8000138a <walk+0x96>
    8000136a:	82fff0ef          	jal	80000b98 <kalloc>
    8000136e:	84aa                	mv	s1,a0
    80001370:	d979                	beqz	a0,80001346 <walk+0x52>
      memset(pagetable, 0, PGSIZE);
    80001372:	6605                	lui	a2,0x1
    80001374:	4581                	li	a1,0
    80001376:	857ff0ef          	jal	80000bcc <memset>
      *pte = PA2PTE(pagetable) | PTE_V;
    8000137a:	00c4d793          	srli	a5,s1,0xc
    8000137e:	07aa                	slli	a5,a5,0xa
    80001380:	0017e793          	ori	a5,a5,1
    80001384:	00f93023          	sd	a5,0(s2)
    80001388:	b775                	j	80001334 <walk+0x40>
        return 0;
    8000138a:	4501                	li	a0,0
    8000138c:	bf6d                	j	80001346 <walk+0x52>

000000008000138e <mappages>:

int mappages(pagetable_t pagetable, uint64 va, uint64 size, uint64 pa,
             int perm) {
    8000138e:	715d                	addi	sp,sp,-80
    80001390:	e486                	sd	ra,72(sp)
    80001392:	e0a2                	sd	s0,64(sp)
    80001394:	fc26                	sd	s1,56(sp)
    80001396:	f84a                	sd	s2,48(sp)
    80001398:	f44e                	sd	s3,40(sp)
    8000139a:	f052                	sd	s4,32(sp)
    8000139c:	ec56                	sd	s5,24(sp)
    8000139e:	e85a                	sd	s6,16(sp)
    800013a0:	e45e                	sd	s7,8(sp)
    800013a2:	0880                	addi	s0,sp,80
  uint64 a, last;
  pte_t *pte;

  if ((va % PGSIZE) != 0)
    800013a4:	03459793          	slli	a5,a1,0x34
    800013a8:	eba1                	bnez	a5,800013f8 <mappages+0x6a>
    800013aa:	8a2a                	mv	s4,a0
    800013ac:	8aba                	mv	s5,a4
    panic("mappages: va not aligned");

  if ((size % PGSIZE) != 0)
    800013ae:	03461793          	slli	a5,a2,0x34
    800013b2:	eba9                	bnez	a5,80001404 <mappages+0x76>
    panic("mappages: size not aligned");

  if (size == 0)
    800013b4:	ce31                	beqz	a2,80001410 <mappages+0x82>
    panic("mappages: size shouldn't be zero");

  a = va;
  last = va + size - PGSIZE;
    800013b6:	80060613          	addi	a2,a2,-2048 # 800 <_entry-0x7ffff800>
    800013ba:	80060613          	addi	a2,a2,-2048
    800013be:	00b60933          	add	s2,a2,a1
  a = va;
    800013c2:	84ae                	mv	s1,a1
  for (;;) {
    if ((pte = walk(pagetable, a, 1)) == 0)
    800013c4:	4b05                	li	s6,1
    800013c6:	40b689b3          	sub	s3,a3,a1
    if (*pte & PTE_V)
      panic("mappages: remap");
    *pte = PA2PTE(pa) | perm | PTE_V;
    if (a == last)
      break;
    a += PGSIZE;
    800013ca:	6b85                	lui	s7,0x1
    if ((pte = walk(pagetable, a, 1)) == 0)
    800013cc:	865a                	mv	a2,s6
    800013ce:	85a6                	mv	a1,s1
    800013d0:	8552                	mv	a0,s4
    800013d2:	f23ff0ef          	jal	800012f4 <walk>
    800013d6:	c929                	beqz	a0,80001428 <mappages+0x9a>
    if (*pte & PTE_V)
    800013d8:	611c                	ld	a5,0(a0)
    800013da:	8b85                	andi	a5,a5,1
    800013dc:	e3a1                	bnez	a5,8000141c <mappages+0x8e>
    *pte = PA2PTE(pa) | perm | PTE_V;
    800013de:	013487b3          	add	a5,s1,s3
    800013e2:	83b1                	srli	a5,a5,0xc
    800013e4:	07aa                	slli	a5,a5,0xa
    800013e6:	0157e7b3          	or	a5,a5,s5
    800013ea:	0017e793          	ori	a5,a5,1
    800013ee:	e11c                	sd	a5,0(a0)
    if (a == last)
    800013f0:	05248863          	beq	s1,s2,80001440 <mappages+0xb2>
    a += PGSIZE;
    800013f4:	94de                	add	s1,s1,s7
    if ((pte = walk(pagetable, a, 1)) == 0)
    800013f6:	bfd9                	j	800013cc <mappages+0x3e>
    panic("mappages: va not aligned");
    800013f8:	00001517          	auipc	a0,0x1
    800013fc:	66050513          	addi	a0,a0,1632 # 80002a58 <etext+0xa58>
    80001400:	db4ff0ef          	jal	800009b4 <panic>
    panic("mappages: size not aligned");
    80001404:	00001517          	auipc	a0,0x1
    80001408:	67450513          	addi	a0,a0,1652 # 80002a78 <etext+0xa78>
    8000140c:	da8ff0ef          	jal	800009b4 <panic>
    panic("mappages: size shouldn't be zero");
    80001410:	00001517          	auipc	a0,0x1
    80001414:	68850513          	addi	a0,a0,1672 # 80002a98 <etext+0xa98>
    80001418:	d9cff0ef          	jal	800009b4 <panic>
      panic("mappages: remap");
    8000141c:	00001517          	auipc	a0,0x1
    80001420:	6a450513          	addi	a0,a0,1700 # 80002ac0 <etext+0xac0>
    80001424:	d90ff0ef          	jal	800009b4 <panic>
      return -1;
    80001428:	557d                	li	a0,-1
    pa += PGSIZE;
  }
  return 0;
}
    8000142a:	60a6                	ld	ra,72(sp)
    8000142c:	6406                	ld	s0,64(sp)
    8000142e:	74e2                	ld	s1,56(sp)
    80001430:	7942                	ld	s2,48(sp)
    80001432:	79a2                	ld	s3,40(sp)
    80001434:	7a02                	ld	s4,32(sp)
    80001436:	6ae2                	ld	s5,24(sp)
    80001438:	6b42                	ld	s6,16(sp)
    8000143a:	6ba2                	ld	s7,8(sp)
    8000143c:	6161                	addi	sp,sp,80
    8000143e:	8082                	ret
  return 0;
    80001440:	4501                	li	a0,0
    80001442:	b7e5                	j	8000142a <mappages+0x9c>

0000000080001444 <kvmmap>:
void kvmmap(pagetable_t kpgtbl, uint64 va, uint64 pa, uint64 sz, int perm) {
    80001444:	1141                	addi	sp,sp,-16
    80001446:	e406                	sd	ra,8(sp)
    80001448:	e022                	sd	s0,0(sp)
    8000144a:	0800                	addi	s0,sp,16
    8000144c:	87b6                	mv	a5,a3
  if (mappages(kpgtbl, va, sz, pa, perm) != 0)
    8000144e:	86b2                	mv	a3,a2
    80001450:	863e                	mv	a2,a5
    80001452:	f3dff0ef          	jal	8000138e <mappages>
    80001456:	e509                	bnez	a0,80001460 <kvmmap+0x1c>
}
    80001458:	60a2                	ld	ra,8(sp)
    8000145a:	6402                	ld	s0,0(sp)
    8000145c:	0141                	addi	sp,sp,16
    8000145e:	8082                	ret
    panic("kvmmap");
    80001460:	00001517          	auipc	a0,0x1
    80001464:	67050513          	addi	a0,a0,1648 # 80002ad0 <etext+0xad0>
    80001468:	d4cff0ef          	jal	800009b4 <panic>

000000008000146c <kvmake>:
pagetable_t kvmake(void) {
    8000146c:	1101                	addi	sp,sp,-32
    8000146e:	ec06                	sd	ra,24(sp)
    80001470:	e822                	sd	s0,16(sp)
    80001472:	e426                	sd	s1,8(sp)
    80001474:	1000                	addi	s0,sp,32
  printf("kvmake called\n");
    80001476:	00001517          	auipc	a0,0x1
    8000147a:	66250513          	addi	a0,a0,1634 # 80002ad8 <etext+0xad8>
    8000147e:	a3cff0ef          	jal	800006ba <printf>
  kpgtbl = (pagetable_t)kalloc();
    80001482:	f16ff0ef          	jal	80000b98 <kalloc>
    80001486:	84aa                	mv	s1,a0
  memset(kpgtbl, 0, PGSIZE);
    80001488:	6605                	lui	a2,0x1
    8000148a:	4581                	li	a1,0
    8000148c:	f40ff0ef          	jal	80000bcc <memset>
  kvmmap(kpgtbl, UART0, UART0, PGSIZE, PTE_R | PTE_W);
    80001490:	4719                	li	a4,6
    80001492:	6685                	lui	a3,0x1
    80001494:	10000637          	lui	a2,0x10000
    80001498:	85b2                	mv	a1,a2
    8000149a:	8526                	mv	a0,s1
    8000149c:	fa9ff0ef          	jal	80001444 <kvmmap>
  kvmmap(kpgtbl, VIRTIO0, VIRTIO0, PGSIZE, PTE_R | PTE_W);
    800014a0:	4719                	li	a4,6
    800014a2:	6685                	lui	a3,0x1
    800014a4:	10001637          	lui	a2,0x10001
    800014a8:	85b2                	mv	a1,a2
    800014aa:	8526                	mv	a0,s1
    800014ac:	f99ff0ef          	jal	80001444 <kvmmap>
  kvmmap(kpgtbl, PLIC, PLIC, 0x4000000, PTE_R | PTE_W);
    800014b0:	4719                	li	a4,6
    800014b2:	040006b7          	lui	a3,0x4000
    800014b6:	0c000637          	lui	a2,0xc000
    800014ba:	85b2                	mv	a1,a2
    800014bc:	8526                	mv	a0,s1
    800014be:	f87ff0ef          	jal	80001444 <kvmmap>
  kvmmap(kpgtbl, KERNBASE, KERNBASE, (uint64)etext - KERNBASE, PTE_R | PTE_X);
    800014c2:	4729                	li	a4,10
    800014c4:	80001697          	auipc	a3,0x80001
    800014c8:	b3c68693          	addi	a3,a3,-1220 # 2000 <_entry-0x7fffe000>
    800014cc:	4605                	li	a2,1
    800014ce:	067e                	slli	a2,a2,0x1f
    800014d0:	85b2                	mv	a1,a2
    800014d2:	8526                	mv	a0,s1
    800014d4:	f71ff0ef          	jal	80001444 <kvmmap>
  kvmmap(kpgtbl, (uint64)etext, (uint64)etext, PHYSTOP - (uint64)etext,
    800014d8:	4719                	li	a4,6
    800014da:	00001697          	auipc	a3,0x1
    800014de:	b2668693          	addi	a3,a3,-1242 # 80002000 <etext>
    800014e2:	47c5                	li	a5,17
    800014e4:	07ee                	slli	a5,a5,0x1b
    800014e6:	40d786b3          	sub	a3,a5,a3
    800014ea:	00001617          	auipc	a2,0x1
    800014ee:	b1660613          	addi	a2,a2,-1258 # 80002000 <etext>
    800014f2:	85b2                	mv	a1,a2
    800014f4:	8526                	mv	a0,s1
    800014f6:	f4fff0ef          	jal	80001444 <kvmmap>
           printf("kvmake return\n");
    800014fa:	00001517          	auipc	a0,0x1
    800014fe:	5ee50513          	addi	a0,a0,1518 # 80002ae8 <etext+0xae8>
    80001502:	9b8ff0ef          	jal	800006ba <printf>
}
    80001506:	8526                	mv	a0,s1
    80001508:	60e2                	ld	ra,24(sp)
    8000150a:	6442                	ld	s0,16(sp)
    8000150c:	64a2                	ld	s1,8(sp)
    8000150e:	6105                	addi	sp,sp,32
    80001510:	8082                	ret

0000000080001512 <kvminit>:

void kvminit(void) {
    80001512:	1141                	addi	sp,sp,-16
    80001514:	e406                	sd	ra,8(sp)
    80001516:	e022                	sd	s0,0(sp)
    80001518:	0800                	addi	s0,sp,16
    printf("kvminit called\n");
    8000151a:	00001517          	auipc	a0,0x1
    8000151e:	5de50513          	addi	a0,a0,1502 # 80002af8 <etext+0xaf8>
    80001522:	998ff0ef          	jal	800006ba <printf>
  kernel_pagetable = kvmake();
    80001526:	f47ff0ef          	jal	8000146c <kvmake>
    8000152a:	00002797          	auipc	a5,0x2
    8000152e:	90a7bb23          	sd	a0,-1770(a5) # 80002e40 <kernel_pagetable>
}
    80001532:	60a2                	ld	ra,8(sp)
    80001534:	6402                	ld	s0,0(sp)
    80001536:	0141                	addi	sp,sp,16
    80001538:	8082                	ret

000000008000153a <dump_pagetable>:

void dump_pagetable(pagetable_t pagetable,int level)
{
    8000153a:	7159                	addi	sp,sp,-112
    8000153c:	f486                	sd	ra,104(sp)
    8000153e:	f0a2                	sd	s0,96(sp)
    80001540:	eca6                	sd	s1,88(sp)
    80001542:	e8ca                	sd	s2,80(sp)
    80001544:	e4ce                	sd	s3,72(sp)
    80001546:	e0d2                	sd	s4,64(sp)
    80001548:	fc56                	sd	s5,56(sp)
    8000154a:	f85a                	sd	s6,48(sp)
    8000154c:	f45e                	sd	s7,40(sp)
    8000154e:	f062                	sd	s8,32(sp)
    80001550:	ec66                	sd	s9,24(sp)
    80001552:	e86a                	sd	s10,16(sp)
    80001554:	e46e                	sd	s11,8(sp)
    80001556:	1880                	addi	s0,sp,112
    80001558:	8c2e                	mv	s8,a1
    for(int i=0;i<512;i++)
    8000155a:	89aa                	mv	s3,a0
    8000155c:	4901                	li	s2,0
    {
        pte_t pte=pagetable[i];
        if(pte & PTE_V)
        {
        for(int j=level;j<2;j++)
    8000155e:	4c85                	li	s9,1
            printf("  ");
        printf("%d: pte %p pa %p\n",i,(void*)pte,(void*)PTE2PA(pte));
    80001560:	00001d17          	auipc	s10,0x1
    80001564:	5b0d0d13          	addi	s10,s10,1456 # 80002b10 <etext+0xb10>
            printf("  ");
    80001568:	00001b17          	auipc	s6,0x1
    8000156c:	5a0b0b13          	addi	s6,s6,1440 # 80002b08 <etext+0xb08>
        for(int j=level;j<2;j++)
    80001570:	4a89                	li	s5,2
        if(level<2)
        {
            pagetable_t next=(pagetable_t)PTE2PA(pte);
            dump_pagetable(next,level-1);
    80001572:	fff58d9b          	addiw	s11,a1,-1
    for(int i=0;i<512;i++)
    80001576:	20000b93          	li	s7,512
    8000157a:	a829                	j	80001594 <dump_pagetable+0x5a>
        printf("%d: pte %p pa %p\n",i,(void*)pte,(void*)PTE2PA(pte));
    8000157c:	00aa5693          	srli	a3,s4,0xa
    80001580:	06b2                	slli	a3,a3,0xc
    80001582:	8652                	mv	a2,s4
    80001584:	85ca                	mv	a1,s2
    80001586:	856a                	mv	a0,s10
    80001588:	932ff0ef          	jal	800006ba <printf>
    for(int i=0;i<512;i++)
    8000158c:	2905                	addiw	s2,s2,1
    8000158e:	09a1                	addi	s3,s3,8
    80001590:	03790e63          	beq	s2,s7,800015cc <dump_pagetable+0x92>
        pte_t pte=pagetable[i];
    80001594:	0009ba03          	ld	s4,0(s3)
        if(pte & PTE_V)
    80001598:	001a7793          	andi	a5,s4,1
    8000159c:	dbe5                	beqz	a5,8000158c <dump_pagetable+0x52>
        for(int j=level;j<2;j++)
    8000159e:	fd8ccfe3          	blt	s9,s8,8000157c <dump_pagetable+0x42>
    800015a2:	84e2                	mv	s1,s8
            printf("  ");
    800015a4:	855a                	mv	a0,s6
    800015a6:	914ff0ef          	jal	800006ba <printf>
        for(int j=level;j<2;j++)
    800015aa:	2485                	addiw	s1,s1,1
    800015ac:	ff549ce3          	bne	s1,s5,800015a4 <dump_pagetable+0x6a>
        printf("%d: pte %p pa %p\n",i,(void*)pte,(void*)PTE2PA(pte));
    800015b0:	00aa5493          	srli	s1,s4,0xa
    800015b4:	04b2                	slli	s1,s1,0xc
    800015b6:	86a6                	mv	a3,s1
    800015b8:	8652                	mv	a2,s4
    800015ba:	85ca                	mv	a1,s2
    800015bc:	856a                	mv	a0,s10
    800015be:	8fcff0ef          	jal	800006ba <printf>
            dump_pagetable(next,level-1);
    800015c2:	85ee                	mv	a1,s11
    800015c4:	8526                	mv	a0,s1
    800015c6:	f75ff0ef          	jal	8000153a <dump_pagetable>
    800015ca:	b7c9                	j	8000158c <dump_pagetable+0x52>
        }
        }
    }
}
    800015cc:	70a6                	ld	ra,104(sp)
    800015ce:	7406                	ld	s0,96(sp)
    800015d0:	64e6                	ld	s1,88(sp)
    800015d2:	6946                	ld	s2,80(sp)
    800015d4:	69a6                	ld	s3,72(sp)
    800015d6:	6a06                	ld	s4,64(sp)
    800015d8:	7ae2                	ld	s5,56(sp)
    800015da:	7b42                	ld	s6,48(sp)
    800015dc:	7ba2                	ld	s7,40(sp)
    800015de:	7c02                	ld	s8,32(sp)
    800015e0:	6ce2                	ld	s9,24(sp)
    800015e2:	6d42                	ld	s10,16(sp)
    800015e4:	6da2                	ld	s11,8(sp)
    800015e6:	6165                	addi	sp,sp,112
    800015e8:	8082                	ret

00000000800015ea <dump_kernel_pagetable>:

void dump_kernel_pagetable()
{
    800015ea:	1141                	addi	sp,sp,-16
    800015ec:	e406                	sd	ra,8(sp)
    800015ee:	e022                	sd	s0,0(sp)
    800015f0:	0800                	addi	s0,sp,16
    printf("kernel pagetable:\n");
    800015f2:	00001517          	auipc	a0,0x1
    800015f6:	53650513          	addi	a0,a0,1334 # 80002b28 <etext+0xb28>
    800015fa:	8c0ff0ef          	jal	800006ba <printf>
    dump_pagetable(kernel_pagetable,2);
    800015fe:	4589                	li	a1,2
    80001600:	00002517          	auipc	a0,0x2
    80001604:	84053503          	ld	a0,-1984(a0) # 80002e40 <kernel_pagetable>
    80001608:	f33ff0ef          	jal	8000153a <dump_pagetable>
}
    8000160c:	60a2                	ld	ra,8(sp)
    8000160e:	6402                	ld	s0,0(sp)
    80001610:	0141                	addi	sp,sp,16
    80001612:	8082                	ret

0000000080001614 <kvminithart>:

void
kvminithart()
{
    80001614:	1141                	addi	sp,sp,-16
    80001616:	e406                	sd	ra,8(sp)
    80001618:	e022                	sd	s0,0(sp)
    8000161a:	0800                	addi	s0,sp,16
  printf("kvminithart called\n");
    8000161c:	00001517          	auipc	a0,0x1
    80001620:	52450513          	addi	a0,a0,1316 # 80002b40 <etext+0xb40>
    80001624:	896ff0ef          	jal	800006ba <printf>
// flush the TLB.
static inline void
sfence_vma()
{
  // the zero, zero means flush all TLB entries.
  asm volatile("sfence.vma zero, zero");
    80001628:	12000073          	sfence.vma
  // wait for any previous writes to the page table memory to finish.
  sfence_vma();

  w_satp(MAKE_SATP(kernel_pagetable));
    8000162c:	00002797          	auipc	a5,0x2
    80001630:	8147b783          	ld	a5,-2028(a5) # 80002e40 <kernel_pagetable>
    80001634:	83b1                	srli	a5,a5,0xc
    80001636:	577d                	li	a4,-1
    80001638:	177e                	slli	a4,a4,0x3f
    8000163a:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    8000163c:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma zero, zero");
    80001640:	12000073          	sfence.vma

  // flush stale entries from the TLB.
  sfence_vma();
}
    80001644:	60a2                	ld	ra,8(sp)
    80001646:	6402                	ld	s0,0(sp)
    80001648:	0141                	addi	sp,sp,16
    8000164a:	8082                	ret

000000008000164c <uvmcreate>:

pagetable_t uvmcreate()
{
    8000164c:	1101                	addi	sp,sp,-32
    8000164e:	ec06                	sd	ra,24(sp)
    80001650:	e822                	sd	s0,16(sp)
    80001652:	e426                	sd	s1,8(sp)
    80001654:	1000                	addi	s0,sp,32
  pagetable_t pagetable;
  pagetable=(pagetable_t)kalloc();
    80001656:	d42ff0ef          	jal	80000b98 <kalloc>
    8000165a:	84aa                	mv	s1,a0
  if(pagetable==0)
    8000165c:	c509                	beqz	a0,80001666 <uvmcreate+0x1a>
  {
    return 0;
  }
  memset(pagetable,0,PGSIZE);
    8000165e:	6605                	lui	a2,0x1
    80001660:	4581                	li	a1,0
    80001662:	d6aff0ef          	jal	80000bcc <memset>
  return pagetable;
}
    80001666:	8526                	mv	a0,s1
    80001668:	60e2                	ld	ra,24(sp)
    8000166a:	6442                	ld	s0,16(sp)
    8000166c:	64a2                	ld	s1,8(sp)
    8000166e:	6105                	addi	sp,sp,32
    80001670:	8082                	ret

0000000080001672 <trapinithart>:

uint ticks = 0;

void kernelvec();

void trapinithart(void) {
    80001672:	1141                	addi	sp,sp,-16
    80001674:	e406                	sd	ra,8(sp)
    80001676:	e022                	sd	s0,0(sp)
    80001678:	0800                	addi	s0,sp,16
  printf("trapinithart called\n");
    8000167a:	00001517          	auipc	a0,0x1
    8000167e:	4de50513          	addi	a0,a0,1246 # 80002b58 <etext+0xb58>
    80001682:	838ff0ef          	jal	800006ba <printf>
  asm volatile("csrw stvec, %0" : : "r" (x));
    80001686:	00000797          	auipc	a5,0x0
    8000168a:	1da78793          	addi	a5,a5,474 # 80001860 <kernelvec>
    8000168e:	10579073          	csrw	stvec,a5
  w_stvec((uint64)kernelvec);
}
    80001692:	60a2                	ld	ra,8(sp)
    80001694:	6402                	ld	s0,0(sp)
    80001696:	0141                	addi	sp,sp,16
    80001698:	8082                	ret

000000008000169a <clockintr>:

void clockintr() {
    8000169a:	1141                	addi	sp,sp,-16
    8000169c:	e406                	sd	ra,8(sp)
    8000169e:	e022                	sd	s0,0(sp)
    800016a0:	0800                	addi	s0,sp,16
//  printf("clockintr:ticks %d\n", ticks + 1);
  ticks++;
    800016a2:	00001717          	auipc	a4,0x1
    800016a6:	7a670713          	addi	a4,a4,1958 # 80002e48 <ticks>
    800016aa:	431c                	lw	a5,0(a4)
    800016ac:	2785                	addiw	a5,a5,1
    800016ae:	c31c                	sw	a5,0(a4)
  asm volatile("csrr %0, time" : "=r" (x) );
    800016b0:	c01027f3          	rdtime	a5
  w_stimecmp(r_time() + 1000000);
    800016b4:	000f4737          	lui	a4,0xf4
    800016b8:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x7ff0bdc0>
    800016bc:	97ba                	add	a5,a5,a4
  asm volatile("csrw 0x14d, %0" : : "r" (x));
    800016be:	14d79073          	csrw	stimecmp,a5
}
    800016c2:	60a2                	ld	ra,8(sp)
    800016c4:	6402                	ld	s0,0(sp)
    800016c6:	0141                	addi	sp,sp,16
    800016c8:	8082                	ret

00000000800016ca <handle_exception>:

void handle_exception() {
    800016ca:	1141                	addi	sp,sp,-16
    800016cc:	e406                	sd	ra,8(sp)
    800016ce:	e022                	sd	s0,0(sp)
    800016d0:	0800                	addi	s0,sp,16
  asm volatile("csrr %0, scause" : "=r" (x) );
    800016d2:	142027f3          	csrr	a5,scause
  uint64 cause = r_scause();

  switch (cause) {
    800016d6:	4731                	li	a4,12
    800016d8:	04e78263          	beq	a5,a4,8000171c <handle_exception+0x52>
    800016dc:	02f77163          	bgeu	a4,a5,800016fe <handle_exception+0x34>
    800016e0:	4735                	li	a4,13
    800016e2:	04e78663          	beq	a5,a4,8000172e <handle_exception+0x64>
    800016e6:	473d                	li	a4,15
    800016e8:	02e79663          	bne	a5,a4,80001714 <handle_exception+0x4a>
    printf_color(PURPLE, "to implement: load page fault handling\n");
    panic(("load page fault handling not implemented yet\n"));
    break;
  case 15:
    // store/AMO page fault
    printf_color(PURPLE, "to implement: store/AMO page fault handling\n");
    800016ec:	00001597          	auipc	a1,0x1
    800016f0:	53458593          	addi	a1,a1,1332 # 80002c20 <etext+0xc20>
    800016f4:	02300513          	li	a0,35
    800016f8:	e41fe0ef          	jal	80000538 <printf_color>
  default:
    break;
  }
}
    800016fc:	a821                	j	80001714 <handle_exception+0x4a>
  switch (cause) {
    800016fe:	4721                	li	a4,8
    80001700:	00e79a63          	bne	a5,a4,80001714 <handle_exception+0x4a>
    printf_color(PURPLE, "to implement: system call handling\n");
    80001704:	00001597          	auipc	a1,0x1
    80001708:	46c58593          	addi	a1,a1,1132 # 80002b70 <etext+0xb70>
    8000170c:	02300513          	li	a0,35
    80001710:	e29fe0ef          	jal	80000538 <printf_color>
}
    80001714:	60a2                	ld	ra,8(sp)
    80001716:	6402                	ld	s0,0(sp)
    80001718:	0141                	addi	sp,sp,16
    8000171a:	8082                	ret
    printf_color(PURPLE, "to implement: instruction page fault handling\n");
    8000171c:	00001597          	auipc	a1,0x1
    80001720:	47c58593          	addi	a1,a1,1148 # 80002b98 <etext+0xb98>
    80001724:	02300513          	li	a0,35
    80001728:	e11fe0ef          	jal	80000538 <printf_color>
    break;
    8000172c:	b7e5                	j	80001714 <handle_exception+0x4a>
    printf_color(PURPLE, "to implement: load page fault handling\n");
    8000172e:	00001597          	auipc	a1,0x1
    80001732:	49a58593          	addi	a1,a1,1178 # 80002bc8 <etext+0xbc8>
    80001736:	02300513          	li	a0,35
    8000173a:	dfffe0ef          	jal	80000538 <printf_color>
    panic(("load page fault handling not implemented yet\n"));
    8000173e:	00001517          	auipc	a0,0x1
    80001742:	4b250513          	addi	a0,a0,1202 # 80002bf0 <etext+0xbf0>
    80001746:	a6eff0ef          	jal	800009b4 <panic>

000000008000174a <devintr>:
// check if it's an external interrupt or software interrupt,
// and handle it.
// returns 2 if timer interrupt,
// 1 if other device,
// 0 if not recognized.
int devintr() {
    8000174a:	1101                	addi	sp,sp,-32
    8000174c:	ec06                	sd	ra,24(sp)
    8000174e:	e822                	sd	s0,16(sp)
    80001750:	1000                	addi	s0,sp,32
    80001752:	14202773          	csrr	a4,scause
  uint64 scause = r_scause();

  if (scause == 0x8000000000000009L) {
    80001756:	57fd                	li	a5,-1
    80001758:	17fe                	slli	a5,a5,0x3f
    8000175a:	07a5                	addi	a5,a5,9
    8000175c:	00f70c63          	beq	a4,a5,80001774 <devintr+0x2a>
    // now allowed to interrupt again.
    if (irq)
      plic_complete(irq);

    return 1;
  } else if (scause == 0x8000000000000005L) {
    80001760:	57fd                	li	a5,-1
    80001762:	17fe                	slli	a5,a5,0x3f
    80001764:	0795                	addi	a5,a5,5
    // timer interrupt.
    clockintr();
    return 2;
  } else {
    return 0;
    80001766:	4501                	li	a0,0
  } else if (scause == 0x8000000000000005L) {
    80001768:	06f70463          	beq	a4,a5,800017d0 <devintr+0x86>
  }
}
    8000176c:	60e2                	ld	ra,24(sp)
    8000176e:	6442                	ld	s0,16(sp)
    80001770:	6105                	addi	sp,sp,32
    80001772:	8082                	ret
    80001774:	e426                	sd	s1,8(sp)
    int irq = plic_claim();
    80001776:	1fe000ef          	jal	80001974 <plic_claim>
    8000177a:	872a                	mv	a4,a0
    8000177c:	84aa                	mv	s1,a0
    if (irq == UART0_IRQ) {
    8000177e:	47a9                	li	a5,10
    80001780:	00f50963          	beq	a0,a5,80001792 <devintr+0x48>
    } else if (irq == VIRTIO0_IRQ) {
    80001784:	4785                	li	a5,1
    80001786:	00f50f63          	beq	a0,a5,800017a4 <devintr+0x5a>
    return 1;
    8000178a:	4505                	li	a0,1
    } else if (irq) {
    8000178c:	e70d                	bnez	a4,800017b6 <devintr+0x6c>
    8000178e:	64a2                	ld	s1,8(sp)
    80001790:	bff1                	j	8000176c <devintr+0x22>
      printf_color(PURPLE, "to implement: uartintr()\n");
    80001792:	00001597          	auipc	a1,0x1
    80001796:	4be58593          	addi	a1,a1,1214 # 80002c50 <etext+0xc50>
    8000179a:	02300513          	li	a0,35
    8000179e:	d9bfe0ef          	jal	80000538 <printf_color>
    800017a2:	a00d                	j	800017c4 <devintr+0x7a>
      printf_color(PURPLE, "to implement: virtiointr()\n");
    800017a4:	00001597          	auipc	a1,0x1
    800017a8:	4cc58593          	addi	a1,a1,1228 # 80002c70 <etext+0xc70>
    800017ac:	02300513          	li	a0,35
    800017b0:	d89fe0ef          	jal	80000538 <printf_color>
    800017b4:	a801                	j	800017c4 <devintr+0x7a>
      printf("unexpected interrupt irq=%d\n", irq);
    800017b6:	85ba                	mv	a1,a4
    800017b8:	00001517          	auipc	a0,0x1
    800017bc:	4d850513          	addi	a0,a0,1240 # 80002c90 <etext+0xc90>
    800017c0:	efbfe0ef          	jal	800006ba <printf>
      plic_complete(irq);
    800017c4:	8526                	mv	a0,s1
    800017c6:	1c4000ef          	jal	8000198a <plic_complete>
    return 1;
    800017ca:	4505                	li	a0,1
    800017cc:	64a2                	ld	s1,8(sp)
    800017ce:	bf79                	j	8000176c <devintr+0x22>
    clockintr();
    800017d0:	ecbff0ef          	jal	8000169a <clockintr>
    return 2;
    800017d4:	4509                	li	a0,2
    800017d6:	bf59                	j	8000176c <devintr+0x22>

00000000800017d8 <kerneltrap>:

void kerneltrap(void) {
    800017d8:	7179                	addi	sp,sp,-48
    800017da:	f406                	sd	ra,40(sp)
    800017dc:	f022                	sd	s0,32(sp)
    800017de:	ec26                	sd	s1,24(sp)
    800017e0:	e84a                	sd	s2,16(sp)
    800017e2:	e44e                	sd	s3,8(sp)
    800017e4:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    800017e6:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    800017ea:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    800017ee:	142027f3          	csrr	a5,scause
    800017f2:	89be                	mv	s3,a5

  uint64 sepc = r_sepc();
  uint64 sstatus = r_sstatus();
  uint64 scause = r_scause();

  if ((sstatus & SSTATUS_SPP) == 0) {
    800017f4:	1004f793          	andi	a5,s1,256
    800017f8:	c78d                	beqz	a5,80001822 <kerneltrap+0x4a>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    800017fa:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    800017fe:	8b89                	andi	a5,a5,2
    panic("kerneltrap: not from supervisor mode\n");
  }

  if (intr_get() != 0) {
    80001800:	e79d                	bnez	a5,8000182e <kerneltrap+0x56>
    panic("kerneltrap: interrupts enabled\n");
  }

  handle_exception();
    80001802:	ec9ff0ef          	jal	800016ca <handle_exception>

  if ((which_dev = devintr()) == 0) {
    80001806:	f45ff0ef          	jal	8000174a <devintr>
    8000180a:	c905                	beqz	a0,8000183a <kerneltrap+0x62>
  asm volatile("csrw sepc, %0" : : "r" (x));
    8000180c:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80001810:	10049073          	csrw	sstatus,s1
    //clock tick
  }

  w_sepc(sepc);
  w_sstatus(sstatus);
    80001814:	70a2                	ld	ra,40(sp)
    80001816:	7402                	ld	s0,32(sp)
    80001818:	64e2                	ld	s1,24(sp)
    8000181a:	6942                	ld	s2,16(sp)
    8000181c:	69a2                	ld	s3,8(sp)
    8000181e:	6145                	addi	sp,sp,48
    80001820:	8082                	ret
    panic("kerneltrap: not from supervisor mode\n");
    80001822:	00001517          	auipc	a0,0x1
    80001826:	48e50513          	addi	a0,a0,1166 # 80002cb0 <etext+0xcb0>
    8000182a:	98aff0ef          	jal	800009b4 <panic>
    panic("kerneltrap: interrupts enabled\n");
    8000182e:	00001517          	auipc	a0,0x1
    80001832:	4aa50513          	addi	a0,a0,1194 # 80002cd8 <etext+0xcd8>
    80001836:	97eff0ef          	jal	800009b4 <panic>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    8000183a:	14102673          	csrr	a2,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    8000183e:	143026f3          	csrr	a3,stval
    printf("scause=0x%lx sepc=0x%lx stval=0x%lx\n", scause, r_sepc(),
    80001842:	85ce                	mv	a1,s3
    80001844:	00001517          	auipc	a0,0x1
    80001848:	4b450513          	addi	a0,a0,1204 # 80002cf8 <etext+0xcf8>
    8000184c:	e6ffe0ef          	jal	800006ba <printf>
    panic("kerneltrap: unexpected scause ");
    80001850:	00001517          	auipc	a0,0x1
    80001854:	4d050513          	addi	a0,a0,1232 # 80002d20 <etext+0xd20>
    80001858:	95cff0ef          	jal	800009b4 <panic>
    8000185c:	0000                	unimp
	...

0000000080001860 <kernelvec>:
.globl load_context_start_time
.globl load_context_end_time
.align 4
kernelvec:

addi sp,sp,-256
    80001860:	7111                	addi	sp,sp,-256

sd t0,32(sp)
    80001862:	f016                	sd	t0,32(sp)
sd t1,40(sp)
    80001864:	f41a                	sd	t1,40(sp)

csrr t0,time 
    80001866:	c01022f3          	rdtime	t0
la t1,interrupt_start_time
    8000186a:	00001317          	auipc	t1,0x1
    8000186e:	5ce30313          	addi	t1,t1,1486 # 80002e38 <interrupt_start_time>
sd t0,0(t1)
    80001872:	00533023          	sd	t0,0(t1)

csrr t0,time 
    80001876:	c01022f3          	rdtime	t0
la t1,save_context_start_time
    8000187a:	00001317          	auipc	t1,0x1
    8000187e:	5ae30313          	addi	t1,t1,1454 # 80002e28 <save_context_start_time>
sd t0,0(t1)
    80001882:	00533023          	sd	t0,0(t1)

# caller saved registers
sd ra,0(sp)
    80001886:	e006                	sd	ra,0(sp)
sd gp,16(sp)
    80001888:	e80e                	sd	gp,16(sp)
sd tp,24(sp)
    8000188a:	ec12                	sd	tp,24(sp)
sd t2,48(sp)
    8000188c:	f81e                	sd	t2,48(sp)
sd a0,72(sp)
    8000188e:	e4aa                	sd	a0,72(sp)
sd a1,80(sp)
    80001890:	e8ae                	sd	a1,80(sp)
sd a2,88(sp)
    80001892:	ecb2                	sd	a2,88(sp)
sd a3,96(sp)
    80001894:	f0b6                	sd	a3,96(sp)
sd a4,104(sp)
    80001896:	f4ba                	sd	a4,104(sp)
sd a5,112(sp)
    80001898:	f8be                	sd	a5,112(sp)
sd a6,120(sp)
    8000189a:	fcc2                	sd	a6,120(sp)
sd a7,128(sp)
    8000189c:	e146                	sd	a7,128(sp)
sd t3,216(sp)
    8000189e:	edf2                	sd	t3,216(sp)
sd t4,224(sp)
    800018a0:	f1f6                	sd	t4,224(sp)
sd t5,232(sp)
    800018a2:	f5fa                	sd	t5,232(sp)
sd t6,240(sp)
    800018a4:	f9fe                	sd	t6,240(sp)

csrr t0,time
    800018a6:	c01022f3          	rdtime	t0
la t1,save_context_end_time
    800018aa:	00001317          	auipc	t1,0x1
    800018ae:	57630313          	addi	t1,t1,1398 # 80002e20 <save_context_end_time>
sd t0,0(t1)
    800018b2:	00533023          	sd	t0,0(t1)

call kerneltrap
    800018b6:	f23ff0ef          	jal	800017d8 <kerneltrap>

csrr t0,time
    800018ba:	c01022f3          	rdtime	t0
la t1,load_context_start_time
    800018be:	00001317          	auipc	t1,0x1
    800018c2:	55a30313          	addi	t1,t1,1370 # 80002e18 <load_context_start_time>
sd t0,0(t1)
    800018c6:	00533023          	sd	t0,0(t1)

# restore caller saved registers
ld ra,0(sp)
    800018ca:	6082                	ld	ra,0(sp)
ld gp,16(sp)
    800018cc:	61c2                	ld	gp,16(sp)
ld t2,48(sp)
    800018ce:	73c2                	ld	t2,48(sp)
ld a0,72(sp)
    800018d0:	6526                	ld	a0,72(sp)
ld a1,80(sp)
    800018d2:	65c6                	ld	a1,80(sp)
ld a2,88(sp)
    800018d4:	6666                	ld	a2,88(sp)
ld a3,96(sp)
    800018d6:	7686                	ld	a3,96(sp)
ld a4,104(sp)
    800018d8:	7726                	ld	a4,104(sp)
ld a5,112(sp)
    800018da:	77c6                	ld	a5,112(sp)
ld a6,120(sp)
    800018dc:	7866                	ld	a6,120(sp)
ld a7,128(sp)
    800018de:	688a                	ld	a7,128(sp)
ld t3,216(sp)
    800018e0:	6e6e                	ld	t3,216(sp)
ld t4,224(sp)
    800018e2:	7e8e                	ld	t4,224(sp)
ld t5,232(sp)
    800018e4:	7f2e                	ld	t5,232(sp)
ld t6,240(sp)
    800018e6:	7fce                	ld	t6,240(sp)

csrr t0,time
    800018e8:	c01022f3          	rdtime	t0
la t1,load_context_end_time
    800018ec:	00001317          	auipc	t1,0x1
    800018f0:	52430313          	addi	t1,t1,1316 # 80002e10 <load_context_end_time>
sd t0,0(t1)
    800018f4:	00533023          	sd	t0,0(t1)

csrr t0,time
    800018f8:	c01022f3          	rdtime	t0
la t1,interrupt_end_time
    800018fc:	00001317          	auipc	t1,0x1
    80001900:	53430313          	addi	t1,t1,1332 # 80002e30 <interrupt_end_time>
sd t0,0(t1)
    80001904:	00533023          	sd	t0,0(t1)

ld t0,32(sp)
    80001908:	7282                	ld	t0,32(sp)
ld t1,40(sp)
    8000190a:	7322                	ld	t1,40(sp)

addi sp,sp,256
    8000190c:	6111                	addi	sp,sp,256

sret
    8000190e:	10200073          	sret
    80001912:	00000013          	nop
    80001916:	00000013          	nop
    8000191a:	00000013          	nop

000000008000191e <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    8000191e:	1141                	addi	sp,sp,-16
    80001920:	e406                	sd	ra,8(sp)
    80001922:	e022                	sd	s0,0(sp)
    80001924:	0800                	addi	s0,sp,16
  printf("PLIC init called\n");
    80001926:	00001517          	auipc	a0,0x1
    8000192a:	41a50513          	addi	a0,a0,1050 # 80002d40 <etext+0xd40>
    8000192e:	d8dfe0ef          	jal	800006ba <printf>
  // set desired IRQ priorities non-zero (otherwise disabled).
  *(uint32 *)(PLIC + UART0_IRQ * 4) = 1;
    80001932:	0c000737          	lui	a4,0xc000
    80001936:	4785                	li	a5,1
    80001938:	d71c                	sw	a5,40(a4)
  *(uint32 *)(PLIC + VIRTIO0_IRQ * 4) = 1;
    8000193a:	c35c                	sw	a5,4(a4)
}
    8000193c:	60a2                	ld	ra,8(sp)
    8000193e:	6402                	ld	s0,0(sp)
    80001940:	0141                	addi	sp,sp,16
    80001942:	8082                	ret

0000000080001944 <plicinithart>:

void plicinithart(void) {
    80001944:	1141                	addi	sp,sp,-16
    80001946:	e406                	sd	ra,8(sp)
    80001948:	e022                	sd	s0,0(sp)
    8000194a:	0800                	addi	s0,sp,16
  printf("PLIC hart init called\n");
    8000194c:	00001517          	auipc	a0,0x1
    80001950:	40c50513          	addi	a0,a0,1036 # 80002d58 <etext+0xd58>
    80001954:	d67fe0ef          	jal	800006ba <printf>
  int hart =0;

  // set enable bits for this hart's S-mode
  // for the uart and virtio disk.
  *(uint32 *)PLIC_SENABLE(hart) = (1 << UART0_IRQ) | (1 << VIRTIO0_IRQ);
    80001958:	0c0027b7          	lui	a5,0xc002
    8000195c:	40200713          	li	a4,1026
    80001960:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>

  // set this hart's S-mode priority threshold to 0.
  *(uint32 *)PLIC_SPRIORITY(hart) = 0;
    80001964:	0c2017b7          	lui	a5,0xc201
    80001968:	0007a023          	sw	zero,0(a5) # c201000 <_entry-0x73dff000>
}
    8000196c:	60a2                	ld	ra,8(sp)
    8000196e:	6402                	ld	s0,0(sp)
    80001970:	0141                	addi	sp,sp,16
    80001972:	8082                	ret

0000000080001974 <plic_claim>:

// ask the PLIC what interrupt we should serve.
int plic_claim(void) {
    80001974:	1141                	addi	sp,sp,-16
    80001976:	e406                	sd	ra,8(sp)
    80001978:	e022                	sd	s0,0(sp)
    8000197a:	0800                	addi	s0,sp,16
  int hart = 0;
  int irq = *(uint32 *)PLIC_SCLAIM(hart);
    8000197c:	0c2017b7          	lui	a5,0xc201
  return irq;
}
    80001980:	43c8                	lw	a0,4(a5)
    80001982:	60a2                	ld	ra,8(sp)
    80001984:	6402                	ld	s0,0(sp)
    80001986:	0141                	addi	sp,sp,16
    80001988:	8082                	ret

000000008000198a <plic_complete>:

// tell the PLIC we've served this IRQ.
void plic_complete(int irq) {
    8000198a:	1141                	addi	sp,sp,-16
    8000198c:	e406                	sd	ra,8(sp)
    8000198e:	e022                	sd	s0,0(sp)
    80001990:	0800                	addi	s0,sp,16
  int hart = 0;
  *(uint32 *)PLIC_SCLAIM(hart) = irq;
    80001992:	0c2017b7          	lui	a5,0xc201
    80001996:	c3c8                	sw	a0,4(a5)
}
    80001998:	60a2                	ld	ra,8(sp)
    8000199a:	6402                	ld	s0,0(sp)
    8000199c:	0141                	addi	sp,sp,16
    8000199e:	8082                	ret

00000000800019a0 <__assert_fail>:
#include "def.h"

void __assert_fail(const char *expr, const char *file, int line,
                   const char *func) {
    800019a0:	1141                	addi	sp,sp,-16
    800019a2:	e406                	sd	ra,8(sp)
    800019a4:	e022                	sd	s0,0(sp)
    800019a6:	0800                	addi	s0,sp,16
    800019a8:	872e                	mv	a4,a1
    800019aa:	87b2                	mv	a5,a2
  printf_color(BLUE, "Assertion failed: (%s), function %s, file %s, line %d.\n",
    800019ac:	862a                	mv	a2,a0
    800019ae:	00001597          	auipc	a1,0x1
    800019b2:	3c258593          	addi	a1,a1,962 # 80002d70 <etext+0xd70>
    800019b6:	02200513          	li	a0,34
    800019ba:	b7ffe0ef          	jal	80000538 <printf_color>
               expr, func, file, line);
  panic("assertion failed");
    800019be:	00001517          	auipc	a0,0x1
    800019c2:	3ea50513          	addi	a0,a0,1002 # 80002da8 <etext+0xda8>
    800019c6:	feffe0ef          	jal	800009b4 <panic>
	...
