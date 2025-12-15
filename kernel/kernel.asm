
kernel/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:




# set sp
la sp, stack0 
    80000000:	0000a117          	auipc	sp,0xa
    80000004:	bb010113          	addi	sp,sp,-1104 # 80009bb0 <stack0>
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
    8000001a:	00008517          	auipc	a0,0x8
    8000001e:	ff650513          	addi	a0,a0,-10 # 80008010 <etext+0x10>
    80000022:	6fa000ef          	jal	8000071c <printf>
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
    8000002e:	00008597          	auipc	a1,0x8
    80000032:	fd258593          	addi	a1,a1,-46 # 80008000 <etext>
    80000036:	00008517          	auipc	a0,0x8
    8000003a:	12250513          	addi	a0,a0,290 # 80008158 <etext+0x158>
    8000003e:	6de000ef          	jal	8000071c <printf>


    //
    // 2. menvcfg.STCE 是否开启（必须由 M-mode 开启）
    //
    printf("menvcfg.STCE enabled?      : %s\n",
    80000042:	00008597          	auipc	a1,0x8
    80000046:	fbe58593          	addi	a1,a1,-66 # 80008000 <etext>
    8000004a:	00008517          	auipc	a0,0x8
    8000004e:	fe650513          	addi	a0,a0,-26 # 80008030 <etext+0x30>
    80000052:	6ca000ef          	jal	8000071c <printf>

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
    8000005c:	00008597          	auipc	a1,0x8
    80000060:	fa458593          	addi	a1,a1,-92 # 80008000 <etext>
    80000064:	c789                	beqz	a5,8000006e <check_sstc_status+0x5c>
    80000066:	00008597          	auipc	a1,0x8
    8000006a:	fa258593          	addi	a1,a1,-94 # 80008008 <etext+0x8>
    8000006e:	00008517          	auipc	a0,0x8
    80000072:	fea50513          	addi	a0,a0,-22 # 80008058 <etext+0x58>
    80000076:	6a6000ef          	jal	8000071c <printf>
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
    80000082:	00008597          	auipc	a1,0x8
    80000086:	f7e58593          	addi	a1,a1,-130 # 80008000 <etext>
    8000008a:	c789                	beqz	a5,80000094 <check_sstc_status+0x82>
    8000008c:	00008597          	auipc	a1,0x8
    80000090:	f7c58593          	addi	a1,a1,-132 # 80008008 <etext+0x8>
    80000094:	00008517          	auipc	a0,0x8
    80000098:	fec50513          	addi	a0,a0,-20 # 80008080 <etext+0x80>
    8000009c:	680000ef          	jal	8000071c <printf>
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
    800000a8:	00008597          	auipc	a1,0x8
    800000ac:	f5858593          	addi	a1,a1,-168 # 80008000 <etext>
    800000b0:	c789                	beqz	a5,800000ba <check_sstc_status+0xa8>
    800000b2:	00008597          	auipc	a1,0x8
    800000b6:	f5658593          	addi	a1,a1,-170 # 80008008 <etext+0x8>
    800000ba:	00008517          	auipc	a0,0x8
    800000be:	fee50513          	addi	a0,a0,-18 # 800080a8 <etext+0xa8>
    800000c2:	65a000ef          	jal	8000071c <printf>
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
    800000ce:	00008597          	auipc	a1,0x8
    800000d2:	f3258593          	addi	a1,a1,-206 # 80008000 <etext>
    800000d6:	00c6f663          	bgeu	a3,a2,800000e2 <check_sstc_status+0xd0>
    800000da:	00008597          	auipc	a1,0x8
    800000de:	f2e58593          	addi	a1,a1,-210 # 80008008 <etext+0x8>
    800000e2:	00008517          	auipc	a0,0x8
    800000e6:	fee50513          	addi	a0,a0,-18 # 800080d0 <etext+0xd0>
    800000ea:	632000ef          	jal	8000071c <printf>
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
    800000f6:	00008597          	auipc	a1,0x8
    800000fa:	f0a58593          	addi	a1,a1,-246 # 80008000 <etext>
    800000fe:	c789                	beqz	a5,80000108 <check_sstc_status+0xf6>
    80000100:	00008597          	auipc	a1,0x8
    80000104:	f0858593          	addi	a1,a1,-248 # 80008008 <etext+0x8>
    80000108:	00008517          	auipc	a0,0x8
    8000010c:	00850513          	addi	a0,a0,8 # 80008110 <etext+0x110>
    80000110:	60c000ef          	jal	8000071c <printf>

    printf("==========================\n\n");
    80000114:	00008517          	auipc	a0,0x8
    80000118:	02450513          	addi	a0,a0,36 # 80008138 <etext+0x138>
    8000011c:	600000ef          	jal	8000071c <printf>
}
    80000120:	60a2                	ld	ra,8(sp)
    80000122:	6402                	ld	s0,0(sp)
    80000124:	0141                	addi	sp,sp,16
    80000126:	8082                	ret
    printf("SSTC supported by hardware? : %s\n",
    80000128:	00008597          	auipc	a1,0x8
    8000012c:	ee058593          	addi	a1,a1,-288 # 80008008 <etext+0x8>
    80000130:	00008517          	auipc	a0,0x8
    80000134:	02850513          	addi	a0,a0,40 # 80008158 <etext+0x158>
    80000138:	5e4000ef          	jal	8000071c <printf>
    printf("menvcfg.STCE enabled?      : %s\n",
    8000013c:	00008597          	auipc	a1,0x8
    80000140:	ecc58593          	addi	a1,a1,-308 # 80008008 <etext+0x8>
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
    80000152:	00008517          	auipc	a0,0x8
    80000156:	02e50513          	addi	a0,a0,46 # 80008180 <etext+0x180>
    8000015a:	5c2000ef          	jal	8000071c <printf>
  asm volatile("csrr %0, mie" : "=r" (x) );
    8000015e:	304025f3          	csrr	a1,mie
  printf("mie: %p\n", r_mie());
    80000162:	00008517          	auipc	a0,0x8
    80000166:	02e50513          	addi	a0,a0,46 # 80008190 <etext+0x190>
    8000016a:	5b2000ef          	jal	8000071c <printf>
  asm volatile("csrr %0, 0x30a" : "=r" (x) );
    8000016e:	30a025f3          	csrr	a1,0x30a
  printf("menvcfg: %p\n", r_menvcfg());
    80000172:	00008517          	auipc	a0,0x8
    80000176:	02e50513          	addi	a0,a0,46 # 800081a0 <etext+0x1a0>
    8000017a:	5a2000ef          	jal	8000071c <printf>
  asm volatile("csrr %0, mcounteren" : "=r" (x) );
    8000017e:	306025f3          	csrr	a1,mcounteren
  printf("mcounteren: %p\n", r_mcounteren());
    80000182:	00008517          	auipc	a0,0x8
    80000186:	02e50513          	addi	a0,a0,46 # 800081b0 <etext+0x1b0>
    8000018a:	592000ef          	jal	8000071c <printf>
  asm volatile("csrr %0, 0x14d" : "=r" (x) );
    8000018e:	14d025f3          	csrr	a1,stimecmp
  printf("stimecmp: %p\n", r_stimecmp());
    80000192:	00008517          	auipc	a0,0x8
    80000196:	02e50513          	addi	a0,a0,46 # 800081c0 <etext+0x1c0>
    8000019a:	582000ef          	jal	8000071c <printf>
  asm volatile("csrr %0, medeleg" : "=r" (x) );
    8000019e:	302025f3          	csrr	a1,medeleg
  printf("medeleg: %p\n", r_medeleg());
    800001a2:	00008517          	auipc	a0,0x8
    800001a6:	02e50513          	addi	a0,a0,46 # 800081d0 <etext+0x1d0>
    800001aa:	572000ef          	jal	8000071c <printf>
  asm volatile("csrr %0, mideleg" : "=r" (x) );
    800001ae:	303025f3          	csrr	a1,mideleg
  printf("mideleg: %p\n", r_mideleg());
    800001b2:	00008517          	auipc	a0,0x8
    800001b6:	02e50513          	addi	a0,a0,46 # 800081e0 <etext+0x1e0>
    800001ba:	562000ef          	jal	8000071c <printf>
  asm volatile("csrr %0, sie" : "=r" (x) );
    800001be:	104025f3          	csrr	a1,sie
  printf("sie: %p\n", r_sie());
    800001c2:	00008517          	auipc	a0,0x8
    800001c6:	02e50513          	addi	a0,a0,46 # 800081f0 <etext+0x1f0>
    800001ca:	552000ef          	jal	8000071c <printf>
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
    800001de:	00008517          	auipc	a0,0x8
    800001e2:	02250513          	addi	a0,a0,34 # 80008200 <etext+0x200>
    800001e6:	536000ef          	jal	8000071c <printf>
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
    80000226:	00008517          	auipc	a0,0x8
    8000022a:	ff250513          	addi	a0,a0,-14 # 80008218 <etext+0x218>
    8000022e:	4ee000ef          	jal	8000071c <printf>
  asm volatile("csrr %0, 0x14d" : "=r" (x) );
    80000232:	14d025f3          	csrr	a1,stimecmp
  printf("set stimecmp to %d\n", r_stimecmp());
    80000236:	00008517          	auipc	a0,0x8
    8000023a:	ff250513          	addi	a0,a0,-14 # 80008228 <etext+0x228>
    8000023e:	4de000ef          	jal	8000071c <printf>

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
    80000258:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <__bss_end+0xffffffff7ffe77e7>
    8000025c:	8ff9                	and	a5,a5,a4
  x |= MSTATUS_MPP_S;
    8000025e:	6705                	lui	a4,0x1
    80000260:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80000264:	8fd9                	or	a5,a5,a4
  asm volatile("csrw mstatus, %0" : : "r" (x));
    80000266:	30079073          	csrw	mstatus,a5
  asm volatile("csrw mepc, %0" : : "r" (x));
    8000026a:	00002797          	auipc	a5,0x2
    8000026e:	b3078793          	addi	a5,a5,-1232 # 80001d9a <main>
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

00000000800002ba <consolewrite>:
//
// user write()s to the console go here.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    800002ba:	7119                	addi	sp,sp,-128
    800002bc:	fc86                	sd	ra,120(sp)
    800002be:	f8a2                	sd	s0,112(sp)
    800002c0:	f4a6                	sd	s1,104(sp)
    800002c2:	0100                	addi	s0,sp,128
  char buf[32];
  int i = 0;

  while(i < n){
    800002c4:	06c05b63          	blez	a2,8000033a <consolewrite+0x80>
    800002c8:	f0ca                	sd	s2,96(sp)
    800002ca:	ecce                	sd	s3,88(sp)
    800002cc:	e8d2                	sd	s4,80(sp)
    800002ce:	e4d6                	sd	s5,72(sp)
    800002d0:	e0da                	sd	s6,64(sp)
    800002d2:	fc5e                	sd	s7,56(sp)
    800002d4:	f862                	sd	s8,48(sp)
    800002d6:	f466                	sd	s9,40(sp)
    800002d8:	f06a                	sd	s10,32(sp)
    800002da:	8b2a                	mv	s6,a0
    800002dc:	8bae                	mv	s7,a1
    800002de:	8a32                	mv	s4,a2
  int i = 0;
    800002e0:	4481                	li	s1,0
    int nn = sizeof(buf);
    if(nn > n - i)
    800002e2:	02000c93          	li	s9,32
    800002e6:	02000d13          	li	s10,32
      nn = n - i;
    if(either_copyin(buf, user_src, src+i, nn) == -1)
    800002ea:	f8040a93          	addi	s5,s0,-128
    800002ee:	5c7d                	li	s8,-1
    800002f0:	a025                	j	80000318 <consolewrite+0x5e>
    if(nn > n - i)
    800002f2:	0009099b          	sext.w	s3,s2
    if(either_copyin(buf, user_src, src+i, nn) == -1)
    800002f6:	86ce                	mv	a3,s3
    800002f8:	01748633          	add	a2,s1,s7
    800002fc:	85da                	mv	a1,s6
    800002fe:	8556                	mv	a0,s5
    80000300:	7f9020ef          	jal	800032f8 <either_copyin>
    80000304:	03850d63          	beq	a0,s8,8000033e <consolewrite+0x84>
      break;
    uartwrite(buf, nn);
    80000308:	85ce                	mv	a1,s3
    8000030a:	8556                	mv	a0,s5
    8000030c:	36f000ef          	jal	80000e7a <uartwrite>
    i += nn;
    80000310:	009904bb          	addw	s1,s2,s1
  while(i < n){
    80000314:	0144d963          	bge	s1,s4,80000326 <consolewrite+0x6c>
    if(nn > n - i)
    80000318:	409a07bb          	subw	a5,s4,s1
    8000031c:	893e                	mv	s2,a5
    8000031e:	fcfcdae3          	bge	s9,a5,800002f2 <consolewrite+0x38>
    80000322:	896a                	mv	s2,s10
    80000324:	b7f9                	j	800002f2 <consolewrite+0x38>
    80000326:	7906                	ld	s2,96(sp)
    80000328:	69e6                	ld	s3,88(sp)
    8000032a:	6a46                	ld	s4,80(sp)
    8000032c:	6aa6                	ld	s5,72(sp)
    8000032e:	6b06                	ld	s6,64(sp)
    80000330:	7be2                	ld	s7,56(sp)
    80000332:	7c42                	ld	s8,48(sp)
    80000334:	7ca2                	ld	s9,40(sp)
    80000336:	7d02                	ld	s10,32(sp)
    80000338:	a821                	j	80000350 <consolewrite+0x96>
  int i = 0;
    8000033a:	4481                	li	s1,0
    8000033c:	a811                	j	80000350 <consolewrite+0x96>
    8000033e:	7906                	ld	s2,96(sp)
    80000340:	69e6                	ld	s3,88(sp)
    80000342:	6a46                	ld	s4,80(sp)
    80000344:	6aa6                	ld	s5,72(sp)
    80000346:	6b06                	ld	s6,64(sp)
    80000348:	7be2                	ld	s7,56(sp)
    8000034a:	7c42                	ld	s8,48(sp)
    8000034c:	7ca2                	ld	s9,40(sp)
    8000034e:	7d02                	ld	s10,32(sp)
  }

  return i;
}
    80000350:	8526                	mv	a0,s1
    80000352:	70e6                	ld	ra,120(sp)
    80000354:	7446                	ld	s0,112(sp)
    80000356:	74a6                	ld	s1,104(sp)
    80000358:	6109                	addi	sp,sp,128
    8000035a:	8082                	ret

000000008000035c <consoleread>:
// user_dist indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    8000035c:	711d                	addi	sp,sp,-96
    8000035e:	ec86                	sd	ra,88(sp)
    80000360:	e8a2                	sd	s0,80(sp)
    80000362:	e4a6                	sd	s1,72(sp)
    80000364:	e0ca                	sd	s2,64(sp)
    80000366:	fc4e                	sd	s3,56(sp)
    80000368:	f852                	sd	s4,48(sp)
    8000036a:	f05a                	sd	s6,32(sp)
    8000036c:	ec5e                	sd	s7,24(sp)
    8000036e:	1080                	addi	s0,sp,96
    80000370:	8b2a                	mv	s6,a0
    80000372:	8a2e                	mv	s4,a1
    80000374:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80000376:	8bb2                	mv	s7,a2
  acquire(&cons.lock);
    80000378:	0000b517          	auipc	a0,0xb
    8000037c:	83850513          	addi	a0,a0,-1992 # 8000abb0 <cons>
    80000380:	6e3000ef          	jal	80001262 <acquire>
  while(n > 0){
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while(cons.r == cons.w){
    80000384:	0000b497          	auipc	s1,0xb
    80000388:	82c48493          	addi	s1,s1,-2004 # 8000abb0 <cons>
      if(killed(myproc())){
        release(&cons.lock);
        return -1;
      }
      sleep(&cons.r, &cons.lock);
    8000038c:	0000b917          	auipc	s2,0xb
    80000390:	8bc90913          	addi	s2,s2,-1860 # 8000ac48 <cons+0x98>
  while(n > 0){
    80000394:	0b305b63          	blez	s3,8000044a <consoleread+0xee>
    while(cons.r == cons.w){
    80000398:	0984a783          	lw	a5,152(s1)
    8000039c:	09c4a703          	lw	a4,156(s1)
    800003a0:	0af71063          	bne	a4,a5,80000440 <consoleread+0xe4>
      if(killed(myproc())){
    800003a4:	4ba020ef          	jal	8000285e <myproc>
    800003a8:	241020ef          	jal	80002de8 <killed>
    800003ac:	e12d                	bnez	a0,8000040e <consoleread+0xb2>
      sleep(&cons.r, &cons.lock);
    800003ae:	85a6                	mv	a1,s1
    800003b0:	854a                	mv	a0,s2
    800003b2:	261020ef          	jal	80002e12 <sleep>
    while(cons.r == cons.w){
    800003b6:	0984a783          	lw	a5,152(s1)
    800003ba:	09c4a703          	lw	a4,156(s1)
    800003be:	fef703e3          	beq	a4,a5,800003a4 <consoleread+0x48>
    800003c2:	f456                	sd	s5,40(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF_SIZE];
    800003c4:	0000a717          	auipc	a4,0xa
    800003c8:	7ec70713          	addi	a4,a4,2028 # 8000abb0 <cons>
    800003cc:	0017869b          	addiw	a3,a5,1
    800003d0:	08d72c23          	sw	a3,152(a4)
    800003d4:	07f7f693          	andi	a3,a5,127
    800003d8:	9736                	add	a4,a4,a3
    800003da:	01874703          	lbu	a4,24(a4)
    800003de:	00070a9b          	sext.w	s5,a4

    if(c == C('D')){  // end-of-file
    800003e2:	4691                	li	a3,4
    800003e4:	04da8663          	beq	s5,a3,80000430 <consoleread+0xd4>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    800003e8:	fae407a3          	sb	a4,-81(s0)
    if(either_copyout(user_dst, dst, &cbuf, 1) == -1)
    800003ec:	4685                	li	a3,1
    800003ee:	faf40613          	addi	a2,s0,-81
    800003f2:	85d2                	mv	a1,s4
    800003f4:	855a                	mv	a0,s6
    800003f6:	6b9020ef          	jal	800032ae <either_copyout>
    800003fa:	57fd                	li	a5,-1
    800003fc:	04f50663          	beq	a0,a5,80000448 <consoleread+0xec>
      break;

    dst++;
    80000400:	0a05                	addi	s4,s4,1
    --n;
    80000402:	39fd                	addiw	s3,s3,-1

    if(c == '\n'){
    80000404:	47a9                	li	a5,10
    80000406:	04fa8b63          	beq	s5,a5,8000045c <consoleread+0x100>
    8000040a:	7aa2                	ld	s5,40(sp)
    8000040c:	b761                	j	80000394 <consoleread+0x38>
        release(&cons.lock);
    8000040e:	0000a517          	auipc	a0,0xa
    80000412:	7a250513          	addi	a0,a0,1954 # 8000abb0 <cons>
    80000416:	691000ef          	jal	800012a6 <release>
        return -1;
    8000041a:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    8000041c:	60e6                	ld	ra,88(sp)
    8000041e:	6446                	ld	s0,80(sp)
    80000420:	64a6                	ld	s1,72(sp)
    80000422:	6906                	ld	s2,64(sp)
    80000424:	79e2                	ld	s3,56(sp)
    80000426:	7a42                	ld	s4,48(sp)
    80000428:	7b02                	ld	s6,32(sp)
    8000042a:	6be2                	ld	s7,24(sp)
    8000042c:	6125                	addi	sp,sp,96
    8000042e:	8082                	ret
      if(n < target){
    80000430:	0179fa63          	bgeu	s3,s7,80000444 <consoleread+0xe8>
        cons.r--;
    80000434:	0000b717          	auipc	a4,0xb
    80000438:	80f72a23          	sw	a5,-2028(a4) # 8000ac48 <cons+0x98>
    8000043c:	7aa2                	ld	s5,40(sp)
    8000043e:	a031                	j	8000044a <consoleread+0xee>
    80000440:	f456                	sd	s5,40(sp)
    80000442:	b749                	j	800003c4 <consoleread+0x68>
    80000444:	7aa2                	ld	s5,40(sp)
    80000446:	a011                	j	8000044a <consoleread+0xee>
    80000448:	7aa2                	ld	s5,40(sp)
  release(&cons.lock);
    8000044a:	0000a517          	auipc	a0,0xa
    8000044e:	76650513          	addi	a0,a0,1894 # 8000abb0 <cons>
    80000452:	655000ef          	jal	800012a6 <release>
  return target - n;
    80000456:	413b853b          	subw	a0,s7,s3
    8000045a:	b7c9                	j	8000041c <consoleread+0xc0>
    8000045c:	7aa2                	ld	s5,40(sp)
    8000045e:	b7f5                	j	8000044a <consoleread+0xee>

0000000080000460 <consoleputc>:
void consoleputc(int) {}
    80000460:	1141                	addi	sp,sp,-16
    80000462:	e406                	sd	ra,8(sp)
    80000464:	e022                	sd	s0,0(sp)
    80000466:	0800                	addi	s0,sp,16
    80000468:	60a2                	ld	ra,8(sp)
    8000046a:	6402                	ld	s0,0(sp)
    8000046c:	0141                	addi	sp,sp,16
    8000046e:	8082                	ret

0000000080000470 <myconsputc>:
void myconsputc(int c) { uart_putc(c); }
    80000470:	1141                	addi	sp,sp,-16
    80000472:	e406                	sd	ra,8(sp)
    80000474:	e022                	sd	s0,0(sp)
    80000476:	0800                	addi	s0,sp,16
    80000478:	0ff57513          	zext.b	a0,a0
    8000047c:	159000ef          	jal	80000dd4 <uart_putc>
    80000480:	60a2                	ld	ra,8(sp)
    80000482:	6402                	ld	s0,0(sp)
    80000484:	0141                	addi	sp,sp,16
    80000486:	8082                	ret

0000000080000488 <consputs>:
void consputs(char *s) {uart_puts(s);}
    80000488:	1141                	addi	sp,sp,-16
    8000048a:	e406                	sd	ra,8(sp)
    8000048c:	e022                	sd	s0,0(sp)
    8000048e:	0800                	addi	s0,sp,16
    80000490:	16d000ef          	jal	80000dfc <uart_puts>
    80000494:	60a2                	ld	ra,8(sp)
    80000496:	6402                	ld	s0,0(sp)
    80000498:	0141                	addi	sp,sp,16
    8000049a:	8082                	ret

000000008000049c <consputc>:
{
    8000049c:	1141                	addi	sp,sp,-16
    8000049e:	e406                	sd	ra,8(sp)
    800004a0:	e022                	sd	s0,0(sp)
    800004a2:	0800                	addi	s0,sp,16
  if(c == BACKSPACE){
    800004a4:	10000793          	li	a5,256
    800004a8:	00f50863          	beq	a0,a5,800004b8 <consputc+0x1c>
    uartputc_sync(c);
    800004ac:	263000ef          	jal	80000f0e <uartputc_sync>
}
    800004b0:	60a2                	ld	ra,8(sp)
    800004b2:	6402                	ld	s0,0(sp)
    800004b4:	0141                	addi	sp,sp,16
    800004b6:	8082                	ret
    uartputc_sync('\b'); uartputc_sync(' '); uartputc_sync('\b');
    800004b8:	4521                	li	a0,8
    800004ba:	255000ef          	jal	80000f0e <uartputc_sync>
    800004be:	02000513          	li	a0,32
    800004c2:	24d000ef          	jal	80000f0e <uartputc_sync>
    800004c6:	4521                	li	a0,8
    800004c8:	247000ef          	jal	80000f0e <uartputc_sync>
    800004cc:	b7d5                	j	800004b0 <consputc+0x14>

00000000800004ce <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    800004ce:	1101                	addi	sp,sp,-32
    800004d0:	ec06                	sd	ra,24(sp)
    800004d2:	e822                	sd	s0,16(sp)
    800004d4:	e426                	sd	s1,8(sp)
    800004d6:	1000                	addi	s0,sp,32
    800004d8:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    800004da:	0000a517          	auipc	a0,0xa
    800004de:	6d650513          	addi	a0,a0,1750 # 8000abb0 <cons>
    800004e2:	581000ef          	jal	80001262 <acquire>

  switch(c){
    800004e6:	47d5                	li	a5,21
    800004e8:	08f48d63          	beq	s1,a5,80000582 <consoleintr+0xb4>
    800004ec:	0297c563          	blt	a5,s1,80000516 <consoleintr+0x48>
    800004f0:	47a1                	li	a5,8
    800004f2:	0ef48263          	beq	s1,a5,800005d6 <consoleintr+0x108>
    800004f6:	47c1                	li	a5,16
    800004f8:	10f49363          	bne	s1,a5,800005fe <consoleintr+0x130>
  case C('P'):  // Print process list.
    procdump();
    800004fc:	509020ef          	jal	80003204 <procdump>
      }
    }
    break;
  }
  
  release(&cons.lock);
    80000500:	0000a517          	auipc	a0,0xa
    80000504:	6b050513          	addi	a0,a0,1712 # 8000abb0 <cons>
    80000508:	59f000ef          	jal	800012a6 <release>
}
    8000050c:	60e2                	ld	ra,24(sp)
    8000050e:	6442                	ld	s0,16(sp)
    80000510:	64a2                	ld	s1,8(sp)
    80000512:	6105                	addi	sp,sp,32
    80000514:	8082                	ret
  switch(c){
    80000516:	07f00793          	li	a5,127
    8000051a:	0af48e63          	beq	s1,a5,800005d6 <consoleintr+0x108>
    if(c != 0 && cons.e-cons.r < INPUT_BUF_SIZE){
    8000051e:	0000a717          	auipc	a4,0xa
    80000522:	69270713          	addi	a4,a4,1682 # 8000abb0 <cons>
    80000526:	0a072783          	lw	a5,160(a4)
    8000052a:	09872703          	lw	a4,152(a4)
    8000052e:	9f99                	subw	a5,a5,a4
    80000530:	07f00713          	li	a4,127
    80000534:	fcf766e3          	bltu	a4,a5,80000500 <consoleintr+0x32>
      c = (c == '\r') ? '\n' : c;
    80000538:	47b5                	li	a5,13
    8000053a:	0cf48563          	beq	s1,a5,80000604 <consoleintr+0x136>
      consputc(c);
    8000053e:	8526                	mv	a0,s1
    80000540:	f5dff0ef          	jal	8000049c <consputc>
      cons.buf[cons.e++ % INPUT_BUF_SIZE] = c;
    80000544:	0000a717          	auipc	a4,0xa
    80000548:	66c70713          	addi	a4,a4,1644 # 8000abb0 <cons>
    8000054c:	0a072683          	lw	a3,160(a4)
    80000550:	0016879b          	addiw	a5,a3,1
    80000554:	863e                	mv	a2,a5
    80000556:	0af72023          	sw	a5,160(a4)
    8000055a:	07f6f693          	andi	a3,a3,127
    8000055e:	9736                	add	a4,a4,a3
    80000560:	00970c23          	sb	s1,24(a4)
      if(c == '\n' || c == C('D') || cons.e-cons.r == INPUT_BUF_SIZE){
    80000564:	ff648713          	addi	a4,s1,-10
    80000568:	c371                	beqz	a4,8000062c <consoleintr+0x15e>
    8000056a:	14f1                	addi	s1,s1,-4
    8000056c:	c0e1                	beqz	s1,8000062c <consoleintr+0x15e>
    8000056e:	0000a717          	auipc	a4,0xa
    80000572:	6da72703          	lw	a4,1754(a4) # 8000ac48 <cons+0x98>
    80000576:	9f99                	subw	a5,a5,a4
    80000578:	08000713          	li	a4,128
    8000057c:	f8e792e3          	bne	a5,a4,80000500 <consoleintr+0x32>
    80000580:	a075                	j	8000062c <consoleintr+0x15e>
    80000582:	e04a                	sd	s2,0(sp)
    while(cons.e != cons.w &&
    80000584:	0000a717          	auipc	a4,0xa
    80000588:	62c70713          	addi	a4,a4,1580 # 8000abb0 <cons>
    8000058c:	0a072783          	lw	a5,160(a4)
    80000590:	09c72703          	lw	a4,156(a4)
          cons.buf[(cons.e-1) % INPUT_BUF_SIZE] != '\n'){
    80000594:	0000a497          	auipc	s1,0xa
    80000598:	61c48493          	addi	s1,s1,1564 # 8000abb0 <cons>
    while(cons.e != cons.w &&
    8000059c:	4929                	li	s2,10
    8000059e:	02f70863          	beq	a4,a5,800005ce <consoleintr+0x100>
          cons.buf[(cons.e-1) % INPUT_BUF_SIZE] != '\n'){
    800005a2:	37fd                	addiw	a5,a5,-1
    800005a4:	07f7f713          	andi	a4,a5,127
    800005a8:	9726                	add	a4,a4,s1
    while(cons.e != cons.w &&
    800005aa:	01874703          	lbu	a4,24(a4)
    800005ae:	03270263          	beq	a4,s2,800005d2 <consoleintr+0x104>
      cons.e--;
    800005b2:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    800005b6:	10000513          	li	a0,256
    800005ba:	ee3ff0ef          	jal	8000049c <consputc>
    while(cons.e != cons.w &&
    800005be:	0a04a783          	lw	a5,160(s1)
    800005c2:	09c4a703          	lw	a4,156(s1)
    800005c6:	fcf71ee3          	bne	a4,a5,800005a2 <consoleintr+0xd4>
    800005ca:	6902                	ld	s2,0(sp)
    800005cc:	bf15                	j	80000500 <consoleintr+0x32>
    800005ce:	6902                	ld	s2,0(sp)
    800005d0:	bf05                	j	80000500 <consoleintr+0x32>
    800005d2:	6902                	ld	s2,0(sp)
    800005d4:	b735                	j	80000500 <consoleintr+0x32>
    if(cons.e != cons.w){
    800005d6:	0000a717          	auipc	a4,0xa
    800005da:	5da70713          	addi	a4,a4,1498 # 8000abb0 <cons>
    800005de:	0a072783          	lw	a5,160(a4)
    800005e2:	09c72703          	lw	a4,156(a4)
    800005e6:	f0f70de3          	beq	a4,a5,80000500 <consoleintr+0x32>
      cons.e--;
    800005ea:	37fd                	addiw	a5,a5,-1
    800005ec:	0000a717          	auipc	a4,0xa
    800005f0:	66f72223          	sw	a5,1636(a4) # 8000ac50 <cons+0xa0>
      consputc(BACKSPACE);
    800005f4:	10000513          	li	a0,256
    800005f8:	ea5ff0ef          	jal	8000049c <consputc>
    800005fc:	b711                	j	80000500 <consoleintr+0x32>
    if(c != 0 && cons.e-cons.r < INPUT_BUF_SIZE){
    800005fe:	f00481e3          	beqz	s1,80000500 <consoleintr+0x32>
    80000602:	bf31                	j	8000051e <consoleintr+0x50>
      consputc(c);
    80000604:	4529                	li	a0,10
    80000606:	e97ff0ef          	jal	8000049c <consputc>
      cons.buf[cons.e++ % INPUT_BUF_SIZE] = c;
    8000060a:	0000a797          	auipc	a5,0xa
    8000060e:	5a678793          	addi	a5,a5,1446 # 8000abb0 <cons>
    80000612:	0a07a703          	lw	a4,160(a5)
    80000616:	0017069b          	addiw	a3,a4,1
    8000061a:	8636                	mv	a2,a3
    8000061c:	0ad7a023          	sw	a3,160(a5)
    80000620:	07f77713          	andi	a4,a4,127
    80000624:	97ba                	add	a5,a5,a4
    80000626:	4729                	li	a4,10
    80000628:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    8000062c:	0000a797          	auipc	a5,0xa
    80000630:	62c7a023          	sw	a2,1568(a5) # 8000ac4c <cons+0x9c>
        wakeup(&cons.r);
    80000634:	0000a517          	auipc	a0,0xa
    80000638:	61450513          	addi	a0,a0,1556 # 8000ac48 <cons+0x98>
    8000063c:	023020ef          	jal	80002e5e <wakeup>
    80000640:	b5c1                	j	80000500 <consoleintr+0x32>

0000000080000642 <consoleinit>:

void
consoleinit(void)
{
    80000642:	1141                	addi	sp,sp,-16
    80000644:	e406                	sd	ra,8(sp)
    80000646:	e022                	sd	s0,0(sp)
    80000648:	0800                	addi	s0,sp,16
  initlock(&cons.lock, "cons");
    8000064a:	00008597          	auipc	a1,0x8
    8000064e:	bf658593          	addi	a1,a1,-1034 # 80008240 <etext+0x240>
    80000652:	0000a517          	auipc	a0,0xa
    80000656:	55e50513          	addi	a0,a0,1374 # 8000abb0 <cons>
    8000065a:	3c3000ef          	jal	8000121c <initlock>

  uartinit();
    8000065e:	7c6000ef          	jal	80000e24 <uartinit>

  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80000662:	00016797          	auipc	a5,0x16
    80000666:	81e78793          	addi	a5,a5,-2018 # 80015e80 <devsw>
    8000066a:	00000717          	auipc	a4,0x0
    8000066e:	cf270713          	addi	a4,a4,-782 # 8000035c <consoleread>
    80000672:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    80000674:	00000717          	auipc	a4,0x0
    80000678:	c4670713          	addi	a4,a4,-954 # 800002ba <consolewrite>
    8000067c:	ef98                	sd	a4,24(a5)
}
    8000067e:	60a2                	ld	ra,8(sp)
    80000680:	6402                	ld	s0,0(sp)
    80000682:	0141                	addi	sp,sp,16
    80000684:	8082                	ret

0000000080000686 <printint>:

static char digits[] = "0123456789abcdef";

static void
printint(long long xx, int base, int sign)
{
    80000686:	7139                	addi	sp,sp,-64
    80000688:	fc06                	sd	ra,56(sp)
    8000068a:	f822                	sd	s0,48(sp)
    8000068c:	f04a                	sd	s2,32(sp)
    8000068e:	0080                	addi	s0,sp,64
  char buf[20];
  int i;
  unsigned long long x;

  if(sign && (sign = (xx < 0)))
    80000690:	c219                	beqz	a2,80000696 <printint+0x10>
    80000692:	08054163          	bltz	a0,80000714 <printint+0x8e>
    x = -xx;
  else
    x = xx;
    80000696:	4301                	li	t1,0

  i = 0;
    80000698:	fc840913          	addi	s2,s0,-56
    x = xx;
    8000069c:	86ca                	mv	a3,s2
  i = 0;
    8000069e:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
    800006a0:	00009817          	auipc	a6,0x9
    800006a4:	33880813          	addi	a6,a6,824 # 800099d8 <digits>
    800006a8:	88ba                	mv	a7,a4
    800006aa:	0017061b          	addiw	a2,a4,1
    800006ae:	8732                	mv	a4,a2
    800006b0:	02b577b3          	remu	a5,a0,a1
    800006b4:	97c2                	add	a5,a5,a6
    800006b6:	0007c783          	lbu	a5,0(a5)
    800006ba:	00f68023          	sb	a5,0(a3)
  } while((x /= base) != 0);
    800006be:	87aa                	mv	a5,a0
    800006c0:	02b55533          	divu	a0,a0,a1
    800006c4:	0685                	addi	a3,a3,1
    800006c6:	feb7f1e3          	bgeu	a5,a1,800006a8 <printint+0x22>

  if(sign)
    800006ca:	00030c63          	beqz	t1,800006e2 <printint+0x5c>
    buf[i++] = '-';
    800006ce:	fe060793          	addi	a5,a2,-32
    800006d2:	00878633          	add	a2,a5,s0
    800006d6:	02d00793          	li	a5,45
    800006da:	fef60423          	sb	a5,-24(a2)
    800006de:	0028871b          	addiw	a4,a7,2

  while(--i >= 0)
    800006e2:	02e05463          	blez	a4,8000070a <printint+0x84>
    800006e6:	f426                	sd	s1,40(sp)
    800006e8:	377d                	addiw	a4,a4,-1
    800006ea:	00e904b3          	add	s1,s2,a4
    800006ee:	197d                	addi	s2,s2,-1
    800006f0:	993a                	add	s2,s2,a4
    800006f2:	1702                	slli	a4,a4,0x20
    800006f4:	9301                	srli	a4,a4,0x20
    800006f6:	40e90933          	sub	s2,s2,a4
    consputc(buf[i]);
    800006fa:	0004c503          	lbu	a0,0(s1)
    800006fe:	d9fff0ef          	jal	8000049c <consputc>
  while(--i >= 0)
    80000702:	14fd                	addi	s1,s1,-1
    80000704:	ff249be3          	bne	s1,s2,800006fa <printint+0x74>
    80000708:	74a2                	ld	s1,40(sp)
}
    8000070a:	70e2                	ld	ra,56(sp)
    8000070c:	7442                	ld	s0,48(sp)
    8000070e:	7902                	ld	s2,32(sp)
    80000710:	6121                	addi	sp,sp,64
    80000712:	8082                	ret
    x = -xx;
    80000714:	40a00533          	neg	a0,a0
  if(sign && (sign = (xx < 0)))
    80000718:	4305                	li	t1,1
    x = -xx;
    8000071a:	bfbd                	j	80000698 <printint+0x12>

000000008000071c <printf>:
}

// Print to the console.
int
printf(char *fmt, ...)
{
    8000071c:	7131                	addi	sp,sp,-192
    8000071e:	fc86                	sd	ra,120(sp)
    80000720:	f8a2                	sd	s0,112(sp)
    80000722:	f0ca                	sd	s2,96(sp)
    80000724:	0100                	addi	s0,sp,128
    80000726:	892a                	mv	s2,a0
    80000728:	e40c                	sd	a1,8(s0)
    8000072a:	e810                	sd	a2,16(s0)
    8000072c:	ec14                	sd	a3,24(s0)
    8000072e:	f018                	sd	a4,32(s0)
    80000730:	f41c                	sd	a5,40(s0)
    80000732:	03043823          	sd	a6,48(s0)
    80000736:	03143c23          	sd	a7,56(s0)
  va_list ap;
  int i, cx, c0, c1, c2;
  char *s;

  if(panicking == 0)
    8000073a:	00009797          	auipc	a5,0x9
    8000073e:	40a7a783          	lw	a5,1034(a5) # 80009b44 <panicking>
    80000742:	cf9d                	beqz	a5,80000780 <printf+0x64>
    acquire(&pr.lock);

  va_start(ap, fmt);
    80000744:	00840793          	addi	a5,s0,8
    80000748:	f8f43423          	sd	a5,-120(s0)
  for(i = 0; (cx = fmt[i] & 0xff) != 0; i++){
    8000074c:	00094503          	lbu	a0,0(s2)
    80000750:	22050663          	beqz	a0,8000097c <printf+0x260>
    80000754:	f4a6                	sd	s1,104(sp)
    80000756:	ecce                	sd	s3,88(sp)
    80000758:	e8d2                	sd	s4,80(sp)
    8000075a:	e4d6                	sd	s5,72(sp)
    8000075c:	e0da                	sd	s6,64(sp)
    8000075e:	fc5e                	sd	s7,56(sp)
    80000760:	f862                	sd	s8,48(sp)
    80000762:	f06a                	sd	s10,32(sp)
    80000764:	ec6e                	sd	s11,24(sp)
    80000766:	4a01                	li	s4,0
    if(cx != '%'){
    80000768:	02500993          	li	s3,37
      printint(va_arg(ap, uint64), 10, 1);
      i += 1;
    } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
      printint(va_arg(ap, uint64), 10, 1);
      i += 2;
    } else if(c0 == 'u'){
    8000076c:	07500c13          	li	s8,117
      printint(va_arg(ap, uint64), 10, 0);
      i += 1;
    } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
      printint(va_arg(ap, uint64), 10, 0);
      i += 2;
    } else if(c0 == 'x'){
    80000770:	07800d13          	li	s10,120
      printint(va_arg(ap, uint64), 16, 0);
      i += 1;
    } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
      printint(va_arg(ap, uint64), 16, 0);
      i += 2;
    } else if(c0 == 'p'){
    80000774:	07000d93          	li	s11,112
      printint(va_arg(ap, uint64), 10, 0);
    80000778:	4b29                	li	s6,10
    if(c0 == 'd'){
    8000077a:	06400b93          	li	s7,100
    8000077e:	a015                	j	800007a2 <printf+0x86>
    acquire(&pr.lock);
    80000780:	0000a517          	auipc	a0,0xa
    80000784:	4d850513          	addi	a0,a0,1240 # 8000ac58 <pr>
    80000788:	2db000ef          	jal	80001262 <acquire>
    8000078c:	bf65                	j	80000744 <printf+0x28>
      consputc(cx);
    8000078e:	d0fff0ef          	jal	8000049c <consputc>
      continue;
    80000792:	84d2                	mv	s1,s4
  for(i = 0; (cx = fmt[i] & 0xff) != 0; i++){
    80000794:	2485                	addiw	s1,s1,1
    80000796:	8a26                	mv	s4,s1
    80000798:	94ca                	add	s1,s1,s2
    8000079a:	0004c503          	lbu	a0,0(s1)
    8000079e:	1c050663          	beqz	a0,8000096a <printf+0x24e>
    if(cx != '%'){
    800007a2:	ff3516e3          	bne	a0,s3,8000078e <printf+0x72>
    i++;
    800007a6:	001a079b          	addiw	a5,s4,1
    800007aa:	84be                	mv	s1,a5
    c0 = fmt[i+0] & 0xff;
    800007ac:	00f90733          	add	a4,s2,a5
    800007b0:	00074a83          	lbu	s5,0(a4)
    if(c0) c1 = fmt[i+1] & 0xff;
    800007b4:	200a8963          	beqz	s5,800009c6 <printf+0x2aa>
    800007b8:	00174683          	lbu	a3,1(a4)
    if(c1) c2 = fmt[i+2] & 0xff;
    800007bc:	1e068c63          	beqz	a3,800009b4 <printf+0x298>
    if(c0 == 'd'){
    800007c0:	037a8863          	beq	s5,s7,800007f0 <printf+0xd4>
    } else if(c0 == 'l' && c1 == 'd'){
    800007c4:	f94a8713          	addi	a4,s5,-108
    800007c8:	00173713          	seqz	a4,a4
    800007cc:	f9c68613          	addi	a2,a3,-100
    800007d0:	ee05                	bnez	a2,80000808 <printf+0xec>
    800007d2:	cb1d                	beqz	a4,80000808 <printf+0xec>
      printint(va_arg(ap, uint64), 10, 1);
    800007d4:	f8843783          	ld	a5,-120(s0)
    800007d8:	00878713          	addi	a4,a5,8
    800007dc:	f8e43423          	sd	a4,-120(s0)
    800007e0:	4605                	li	a2,1
    800007e2:	85da                	mv	a1,s6
    800007e4:	6388                	ld	a0,0(a5)
    800007e6:	ea1ff0ef          	jal	80000686 <printint>
      i += 1;
    800007ea:	002a049b          	addiw	s1,s4,2
    800007ee:	b75d                	j	80000794 <printf+0x78>
      printint(va_arg(ap, int), 10, 1);
    800007f0:	f8843783          	ld	a5,-120(s0)
    800007f4:	00878713          	addi	a4,a5,8
    800007f8:	f8e43423          	sd	a4,-120(s0)
    800007fc:	4605                	li	a2,1
    800007fe:	85da                	mv	a1,s6
    80000800:	4388                	lw	a0,0(a5)
    80000802:	e85ff0ef          	jal	80000686 <printint>
    80000806:	b779                	j	80000794 <printf+0x78>
    if(c1) c2 = fmt[i+2] & 0xff;
    80000808:	97ca                	add	a5,a5,s2
    8000080a:	8636                	mv	a2,a3
    8000080c:	0027c683          	lbu	a3,2(a5)
    80000810:	a2c9                	j	800009d2 <printf+0x2b6>
      printint(va_arg(ap, uint64), 10, 1);
    80000812:	f8843783          	ld	a5,-120(s0)
    80000816:	00878713          	addi	a4,a5,8
    8000081a:	f8e43423          	sd	a4,-120(s0)
    8000081e:	4605                	li	a2,1
    80000820:	45a9                	li	a1,10
    80000822:	6388                	ld	a0,0(a5)
    80000824:	e63ff0ef          	jal	80000686 <printint>
      i += 2;
    80000828:	003a049b          	addiw	s1,s4,3
    8000082c:	b7a5                	j	80000794 <printf+0x78>
      printint(va_arg(ap, uint32), 10, 0);
    8000082e:	f8843783          	ld	a5,-120(s0)
    80000832:	00878713          	addi	a4,a5,8
    80000836:	f8e43423          	sd	a4,-120(s0)
    8000083a:	4601                	li	a2,0
    8000083c:	85da                	mv	a1,s6
    8000083e:	0007e503          	lwu	a0,0(a5)
    80000842:	e45ff0ef          	jal	80000686 <printint>
    80000846:	b7b9                	j	80000794 <printf+0x78>
      printint(va_arg(ap, uint64), 10, 0);
    80000848:	f8843783          	ld	a5,-120(s0)
    8000084c:	00878713          	addi	a4,a5,8
    80000850:	f8e43423          	sd	a4,-120(s0)
    80000854:	4601                	li	a2,0
    80000856:	85da                	mv	a1,s6
    80000858:	6388                	ld	a0,0(a5)
    8000085a:	e2dff0ef          	jal	80000686 <printint>
      i += 1;
    8000085e:	002a049b          	addiw	s1,s4,2
    80000862:	bf0d                	j	80000794 <printf+0x78>
      printint(va_arg(ap, uint64), 10, 0);
    80000864:	f8843783          	ld	a5,-120(s0)
    80000868:	00878713          	addi	a4,a5,8
    8000086c:	f8e43423          	sd	a4,-120(s0)
    80000870:	4601                	li	a2,0
    80000872:	45a9                	li	a1,10
    80000874:	6388                	ld	a0,0(a5)
    80000876:	e11ff0ef          	jal	80000686 <printint>
      i += 2;
    8000087a:	003a049b          	addiw	s1,s4,3
    8000087e:	bf19                	j	80000794 <printf+0x78>
      printint(va_arg(ap, uint32), 16, 0);
    80000880:	f8843783          	ld	a5,-120(s0)
    80000884:	00878713          	addi	a4,a5,8
    80000888:	f8e43423          	sd	a4,-120(s0)
    8000088c:	4601                	li	a2,0
    8000088e:	45c1                	li	a1,16
    80000890:	0007e503          	lwu	a0,0(a5)
    80000894:	df3ff0ef          	jal	80000686 <printint>
    80000898:	bdf5                	j	80000794 <printf+0x78>
      printint(va_arg(ap, uint64), 16, 0);
    8000089a:	f8843783          	ld	a5,-120(s0)
    8000089e:	00878713          	addi	a4,a5,8
    800008a2:	f8e43423          	sd	a4,-120(s0)
    800008a6:	45c1                	li	a1,16
    800008a8:	6388                	ld	a0,0(a5)
    800008aa:	dddff0ef          	jal	80000686 <printint>
      i += 1;
    800008ae:	002a049b          	addiw	s1,s4,2
    800008b2:	b5cd                	j	80000794 <printf+0x78>
      printint(va_arg(ap, uint64), 16, 0);
    800008b4:	f8843783          	ld	a5,-120(s0)
    800008b8:	00878713          	addi	a4,a5,8
    800008bc:	f8e43423          	sd	a4,-120(s0)
    800008c0:	4601                	li	a2,0
    800008c2:	45c1                	li	a1,16
    800008c4:	6388                	ld	a0,0(a5)
    800008c6:	dc1ff0ef          	jal	80000686 <printint>
      i += 2;
    800008ca:	003a049b          	addiw	s1,s4,3
    800008ce:	b5d9                	j	80000794 <printf+0x78>
    800008d0:	f466                	sd	s9,40(sp)
      printptr(va_arg(ap, uint64));
    800008d2:	f8843783          	ld	a5,-120(s0)
    800008d6:	00878713          	addi	a4,a5,8
    800008da:	f8e43423          	sd	a4,-120(s0)
    800008de:	0007ba83          	ld	s5,0(a5)
  consputc('0');
    800008e2:	03000513          	li	a0,48
    800008e6:	bb7ff0ef          	jal	8000049c <consputc>
  consputc('x');
    800008ea:	07800513          	li	a0,120
    800008ee:	bafff0ef          	jal	8000049c <consputc>
    800008f2:	4a41                	li	s4,16
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    800008f4:	00009c97          	auipc	s9,0x9
    800008f8:	0e4c8c93          	addi	s9,s9,228 # 800099d8 <digits>
    800008fc:	03cad793          	srli	a5,s5,0x3c
    80000900:	97e6                	add	a5,a5,s9
    80000902:	0007c503          	lbu	a0,0(a5)
    80000906:	b97ff0ef          	jal	8000049c <consputc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    8000090a:	0a92                	slli	s5,s5,0x4
    8000090c:	3a7d                	addiw	s4,s4,-1
    8000090e:	fe0a17e3          	bnez	s4,800008fc <printf+0x1e0>
    80000912:	7ca2                	ld	s9,40(sp)
    80000914:	b541                	j	80000794 <printf+0x78>
    } else if(c0 == 'c'){
      consputc(va_arg(ap, uint));
    80000916:	f8843783          	ld	a5,-120(s0)
    8000091a:	00878713          	addi	a4,a5,8
    8000091e:	f8e43423          	sd	a4,-120(s0)
    80000922:	4388                	lw	a0,0(a5)
    80000924:	b79ff0ef          	jal	8000049c <consputc>
    80000928:	b5b5                	j	80000794 <printf+0x78>
    } else if(c0 == 's'){
      if((s = va_arg(ap, char*)) == 0)
    8000092a:	f8843783          	ld	a5,-120(s0)
    8000092e:	00878713          	addi	a4,a5,8
    80000932:	f8e43423          	sd	a4,-120(s0)
    80000936:	0007ba03          	ld	s4,0(a5)
    8000093a:	000a0d63          	beqz	s4,80000954 <printf+0x238>
        s = "(null)";
      for(; *s; s++)
    8000093e:	000a4503          	lbu	a0,0(s4)
    80000942:	e40509e3          	beqz	a0,80000794 <printf+0x78>
        consputc(*s);
    80000946:	b57ff0ef          	jal	8000049c <consputc>
      for(; *s; s++)
    8000094a:	0a05                	addi	s4,s4,1
    8000094c:	000a4503          	lbu	a0,0(s4)
    80000950:	f97d                	bnez	a0,80000946 <printf+0x22a>
    80000952:	b589                	j	80000794 <printf+0x78>
        s = "(null)";
    80000954:	00008a17          	auipc	s4,0x8
    80000958:	8f4a0a13          	addi	s4,s4,-1804 # 80008248 <etext+0x248>
      for(; *s; s++)
    8000095c:	02800513          	li	a0,40
    80000960:	b7dd                	j	80000946 <printf+0x22a>
    } else if(c0 == '%'){
      consputc('%');
    80000962:	8556                	mv	a0,s5
    80000964:	b39ff0ef          	jal	8000049c <consputc>
    80000968:	b535                	j	80000794 <printf+0x78>
    8000096a:	74a6                	ld	s1,104(sp)
    8000096c:	69e6                	ld	s3,88(sp)
    8000096e:	6a46                	ld	s4,80(sp)
    80000970:	6aa6                	ld	s5,72(sp)
    80000972:	6b06                	ld	s6,64(sp)
    80000974:	7be2                	ld	s7,56(sp)
    80000976:	7c42                	ld	s8,48(sp)
    80000978:	7d02                	ld	s10,32(sp)
    8000097a:	6de2                	ld	s11,24(sp)
    }

  }
  va_end(ap);

  if(panicking == 0)
    8000097c:	00009797          	auipc	a5,0x9
    80000980:	1c87a783          	lw	a5,456(a5) # 80009b44 <panicking>
    80000984:	c38d                	beqz	a5,800009a6 <printf+0x28a>
    release(&pr.lock);

  return 0;
}
    80000986:	4501                	li	a0,0
    80000988:	70e6                	ld	ra,120(sp)
    8000098a:	7446                	ld	s0,112(sp)
    8000098c:	7906                	ld	s2,96(sp)
    8000098e:	6129                	addi	sp,sp,192
    80000990:	8082                	ret
    80000992:	74a6                	ld	s1,104(sp)
    80000994:	69e6                	ld	s3,88(sp)
    80000996:	6a46                	ld	s4,80(sp)
    80000998:	6aa6                	ld	s5,72(sp)
    8000099a:	6b06                	ld	s6,64(sp)
    8000099c:	7be2                	ld	s7,56(sp)
    8000099e:	7c42                	ld	s8,48(sp)
    800009a0:	7d02                	ld	s10,32(sp)
    800009a2:	6de2                	ld	s11,24(sp)
    800009a4:	bfe1                	j	8000097c <printf+0x260>
    release(&pr.lock);
    800009a6:	0000a517          	auipc	a0,0xa
    800009aa:	2b250513          	addi	a0,a0,690 # 8000ac58 <pr>
    800009ae:	0f9000ef          	jal	800012a6 <release>
  return 0;
    800009b2:	bfd1                	j	80000986 <printf+0x26a>
    if(c0 == 'd'){
    800009b4:	e37a8ee3          	beq	s5,s7,800007f0 <printf+0xd4>
    } else if(c0 == 'l' && c1 == 'd'){
    800009b8:	f94a8713          	addi	a4,s5,-108
    800009bc:	00173713          	seqz	a4,a4
    800009c0:	8636                	mv	a2,a3
    } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
    800009c2:	4781                	li	a5,0
    800009c4:	a00d                	j	800009e6 <printf+0x2ca>
    } else if(c0 == 'l' && c1 == 'd'){
    800009c6:	f94a8713          	addi	a4,s5,-108
    800009ca:	00173713          	seqz	a4,a4
    c1 = c2 = 0;
    800009ce:	8656                	mv	a2,s5
    800009d0:	86d6                	mv	a3,s5
    } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
    800009d2:	f9460793          	addi	a5,a2,-108
    800009d6:	0017b793          	seqz	a5,a5
    800009da:	8ff9                	and	a5,a5,a4
    800009dc:	f9c68593          	addi	a1,a3,-100
    800009e0:	e199                	bnez	a1,800009e6 <printf+0x2ca>
    800009e2:	e20798e3          	bnez	a5,80000812 <printf+0xf6>
    } else if(c0 == 'u'){
    800009e6:	e58a84e3          	beq	s5,s8,8000082e <printf+0x112>
    } else if(c0 == 'l' && c1 == 'u'){
    800009ea:	f8b60593          	addi	a1,a2,-117
    800009ee:	e199                	bnez	a1,800009f4 <printf+0x2d8>
    800009f0:	e4071ce3          	bnez	a4,80000848 <printf+0x12c>
    } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
    800009f4:	f8b68593          	addi	a1,a3,-117
    800009f8:	e199                	bnez	a1,800009fe <printf+0x2e2>
    800009fa:	e60795e3          	bnez	a5,80000864 <printf+0x148>
    } else if(c0 == 'x'){
    800009fe:	e9aa81e3          	beq	s5,s10,80000880 <printf+0x164>
    } else if(c0 == 'l' && c1 == 'x'){
    80000a02:	f8860613          	addi	a2,a2,-120
    80000a06:	e219                	bnez	a2,80000a0c <printf+0x2f0>
    80000a08:	e80719e3          	bnez	a4,8000089a <printf+0x17e>
    } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
    80000a0c:	f8868693          	addi	a3,a3,-120
    80000a10:	e299                	bnez	a3,80000a16 <printf+0x2fa>
    80000a12:	ea0791e3          	bnez	a5,800008b4 <printf+0x198>
    } else if(c0 == 'p'){
    80000a16:	ebba8de3          	beq	s5,s11,800008d0 <printf+0x1b4>
    } else if(c0 == 'c'){
    80000a1a:	06300793          	li	a5,99
    80000a1e:	eefa8ce3          	beq	s5,a5,80000916 <printf+0x1fa>
    } else if(c0 == 's'){
    80000a22:	07300793          	li	a5,115
    80000a26:	f0fa82e3          	beq	s5,a5,8000092a <printf+0x20e>
    } else if(c0 == '%'){
    80000a2a:	02500793          	li	a5,37
    80000a2e:	f2fa8ae3          	beq	s5,a5,80000962 <printf+0x246>
    } else if(c0 == 0){
    80000a32:	f60a80e3          	beqz	s5,80000992 <printf+0x276>
      consputc('%');
    80000a36:	02500513          	li	a0,37
    80000a3a:	a63ff0ef          	jal	8000049c <consputc>
      consputc(c0);
    80000a3e:	8556                	mv	a0,s5
    80000a40:	a5dff0ef          	jal	8000049c <consputc>
    80000a44:	bb81                	j	80000794 <printf+0x78>

0000000080000a46 <panic>:

void
panic(char *s)
{
    80000a46:	1101                	addi	sp,sp,-32
    80000a48:	ec06                	sd	ra,24(sp)
    80000a4a:	e822                	sd	s0,16(sp)
    80000a4c:	e426                	sd	s1,8(sp)
    80000a4e:	e04a                	sd	s2,0(sp)
    80000a50:	1000                	addi	s0,sp,32
    80000a52:	892a                	mv	s2,a0
  panicking = 1;
    80000a54:	4485                	li	s1,1
    80000a56:	00009797          	auipc	a5,0x9
    80000a5a:	0e97a723          	sw	s1,238(a5) # 80009b44 <panicking>
  printf("panic: ");
    80000a5e:	00007517          	auipc	a0,0x7
    80000a62:	7f250513          	addi	a0,a0,2034 # 80008250 <etext+0x250>
    80000a66:	cb7ff0ef          	jal	8000071c <printf>
  printf("%s\n", s);
    80000a6a:	85ca                	mv	a1,s2
    80000a6c:	00008517          	auipc	a0,0x8
    80000a70:	9a450513          	addi	a0,a0,-1628 # 80008410 <etext+0x410>
    80000a74:	ca9ff0ef          	jal	8000071c <printf>
  panicked = 1; // freeze uart output from other CPUs
    80000a78:	00009797          	auipc	a5,0x9
    80000a7c:	0c97a423          	sw	s1,200(a5) # 80009b40 <panicked>
  for(;;)
    80000a80:	a001                	j	80000a80 <panic+0x3a>

0000000080000a82 <printfinit>:
    ;
}

void
printfinit(void)
{
    80000a82:	1141                	addi	sp,sp,-16
    80000a84:	e406                	sd	ra,8(sp)
    80000a86:	e022                	sd	s0,0(sp)
    80000a88:	0800                	addi	s0,sp,16
  initlock(&pr.lock, "pr");
    80000a8a:	00007597          	auipc	a1,0x7
    80000a8e:	7ce58593          	addi	a1,a1,1998 # 80008258 <etext+0x258>
    80000a92:	0000a517          	auipc	a0,0xa
    80000a96:	1c650513          	addi	a0,a0,454 # 8000ac58 <pr>
    80000a9a:	782000ef          	jal	8000121c <initlock>
}
    80000a9e:	60a2                	ld	ra,8(sp)
    80000aa0:	6402                	ld	s0,0(sp)
    80000aa2:	0141                	addi	sp,sp,16
    80000aa4:	8082                	ret

0000000080000aa6 <clear_line>:


void clear_line(void) { consputs("\033[K"); }
    80000aa6:	1141                	addi	sp,sp,-16
    80000aa8:	e406                	sd	ra,8(sp)
    80000aaa:	e022                	sd	s0,0(sp)
    80000aac:	0800                	addi	s0,sp,16
    80000aae:	00007517          	auipc	a0,0x7
    80000ab2:	7b250513          	addi	a0,a0,1970 # 80008260 <etext+0x260>
    80000ab6:	9d3ff0ef          	jal	80000488 <consputs>
    80000aba:	60a2                	ld	ra,8(sp)
    80000abc:	6402                	ld	s0,0(sp)
    80000abe:	0141                	addi	sp,sp,16
    80000ac0:	8082                	ret

0000000080000ac2 <clear_screen>:

void clear_screen(void) { consputs("\033[2J"); }
    80000ac2:	1141                	addi	sp,sp,-16
    80000ac4:	e406                	sd	ra,8(sp)
    80000ac6:	e022                	sd	s0,0(sp)
    80000ac8:	0800                	addi	s0,sp,16
    80000aca:	00007517          	auipc	a0,0x7
    80000ace:	79e50513          	addi	a0,a0,1950 # 80008268 <etext+0x268>
    80000ad2:	9b7ff0ef          	jal	80000488 <consputs>
    80000ad6:	60a2                	ld	ra,8(sp)
    80000ad8:	6402                	ld	s0,0(sp)
    80000ada:	0141                	addi	sp,sp,16
    80000adc:	8082                	ret

0000000080000ade <cursor_goto_xy>:

void cursor_goto_xy(int x, int y) {
    80000ade:	7179                	addi	sp,sp,-48
    80000ae0:	f406                	sd	ra,40(sp)
    80000ae2:	f022                	sd	s0,32(sp)
    80000ae4:	1800                	addi	s0,sp,48
  char buf[16];
  int i = 0;
  buf[i++] = '\033';
    80000ae6:	47ed                	li	a5,27
    80000ae8:	fef40023          	sb	a5,-32(s0)
  buf[i++] = '[';
    80000aec:	05b00793          	li	a5,91
    80000af0:	fef400a3          	sb	a5,-31(s0)
  if (y == 0) {
    80000af4:	cda5                	beqz	a1,80000b6c <cursor_goto_xy+0x8e>
    buf[i++] = '1';
  } else {
    int ty = y;
    char tbuf[8];
    int j = 0;
    while (ty > 0) {
    80000af6:	fd840693          	addi	a3,s0,-40
    80000afa:	8836                	mv	a6,a3
    int j = 0;
    80000afc:	4601                	li	a2,0
      tbuf[j++] = (ty % 10) + '0';
    80000afe:	66666e37          	lui	t3,0x66666
    80000b02:	667e0e13          	addi	t3,t3,1639 # 66666667 <_entry-0x19999999>
    while (ty > 0) {
    80000b06:	4ea5                	li	t4,9
  buf[i++] = '[';
    80000b08:	4309                	li	t1,2
    while (ty > 0) {
    80000b0a:	06b05663          	blez	a1,80000b76 <cursor_goto_xy+0x98>
      tbuf[j++] = (ty % 10) + '0';
    80000b0e:	8332                	mv	t1,a2
    80000b10:	2605                	addiw	a2,a2,1
    80000b12:	03c58733          	mul	a4,a1,t3
    80000b16:	9709                	srai	a4,a4,0x22
    80000b18:	41f5d89b          	sraiw	a7,a1,0x1f
    80000b1c:	4117073b          	subw	a4,a4,a7
    80000b20:	0027179b          	slliw	a5,a4,0x2
    80000b24:	9fb9                	addw	a5,a5,a4
    80000b26:	0017979b          	slliw	a5,a5,0x1
    80000b2a:	40f587bb          	subw	a5,a1,a5
    80000b2e:	0307879b          	addiw	a5,a5,48
    80000b32:	00f80023          	sb	a5,0(a6)
      ty /= 10;
    80000b36:	88ae                	mv	a7,a1
    80000b38:	85ba                	mv	a1,a4
    while (ty > 0) {
    80000b3a:	0805                	addi	a6,a6,1
    80000b3c:	fd1ec9e3          	blt	t4,a7,80000b0e <cursor_goto_xy+0x30>
    }
    while (--j >= 0) {
    80000b40:	0c034763          	bltz	t1,80000c0e <cursor_goto_xy+0x130>
    80000b44:	00d30733          	add	a4,t1,a3
    80000b48:	fe040793          	addi	a5,s0,-32
    80000b4c:	02031693          	slli	a3,t1,0x20
    80000b50:	9281                	srli	a3,a3,0x20
    80000b52:	fe140613          	addi	a2,s0,-31
    80000b56:	9636                	add	a2,a2,a3
      buf[i++] = tbuf[j];
    80000b58:	00074683          	lbu	a3,0(a4)
    80000b5c:	00d78123          	sb	a3,2(a5)
    while (--j >= 0) {
    80000b60:	177d                	addi	a4,a4,-1
    80000b62:	0785                	addi	a5,a5,1
    80000b64:	fec79ae3          	bne	a5,a2,80000b58 <cursor_goto_xy+0x7a>
    80000b68:	230d                	addiw	t1,t1,3
    80000b6a:	a031                	j	80000b76 <cursor_goto_xy+0x98>
    buf[i++] = '1';
    80000b6c:	03100793          	li	a5,49
    80000b70:	fef40123          	sb	a5,-30(s0)
    80000b74:	430d                	li	t1,3
    }
  }
  buf[i++] = ';';
    80000b76:	00130f1b          	addiw	t5,t1,1
    80000b7a:	03b00713          	li	a4,59
    80000b7e:	ff030793          	addi	a5,t1,-16
    80000b82:	97a2                	add	a5,a5,s0
    80000b84:	fee78823          	sb	a4,-16(a5)
  if (x == 0) {
    80000b88:	c549                	beqz	a0,80000c12 <cursor_goto_xy+0x134>
    buf[i++] = '1';
  } else {
    int tx = x;
    char tbuf[8];
    int j = 0;
    while (tx > 0) {
    80000b8a:	fd840693          	addi	a3,s0,-40
    80000b8e:	85b6                	mv	a1,a3
    int j = 0;
    80000b90:	4601                	li	a2,0
      tbuf[j++] = (tx % 10) + '0';
    80000b92:	66666e37          	lui	t3,0x66666
    80000b96:	667e0e13          	addi	t3,t3,1639 # 66666667 <_entry-0x19999999>
    while (tx > 0) {
    80000b9a:	4ea5                	li	t4,9
  buf[i++] = ';';
    80000b9c:	87fa                	mv	a5,t5
    while (tx > 0) {
    80000b9e:	08a05463          	blez	a0,80000c26 <cursor_goto_xy+0x148>
      tbuf[j++] = (tx % 10) + '0';
    80000ba2:	88b2                	mv	a7,a2
    80000ba4:	2605                	addiw	a2,a2,1
    80000ba6:	03c50733          	mul	a4,a0,t3
    80000baa:	9709                	srai	a4,a4,0x22
    80000bac:	41f5581b          	sraiw	a6,a0,0x1f
    80000bb0:	4107073b          	subw	a4,a4,a6
    80000bb4:	0027179b          	slliw	a5,a4,0x2
    80000bb8:	9fb9                	addw	a5,a5,a4
    80000bba:	0017979b          	slliw	a5,a5,0x1
    80000bbe:	40f507bb          	subw	a5,a0,a5
    80000bc2:	0307879b          	addiw	a5,a5,48
    80000bc6:	00f58023          	sb	a5,0(a1)
      tx /= 10;
    80000bca:	882a                	mv	a6,a0
    80000bcc:	853a                	mv	a0,a4
    while (tx > 0) {
    80000bce:	0585                	addi	a1,a1,1
    80000bd0:	fd0ec9e3          	blt	t4,a6,80000ba2 <cursor_goto_xy+0xc4>
    }
    while (--j >= 0) {
    80000bd4:	0608cd63          	bltz	a7,80000c4e <cursor_goto_xy+0x170>
    80000bd8:	00d88733          	add	a4,a7,a3
    80000bdc:	0013069b          	addiw	a3,t1,1
    80000be0:	fe040793          	addi	a5,s0,-32
    80000be4:	97b6                	add	a5,a5,a3
    80000be6:	fe140613          	addi	a2,s0,-31
    80000bea:	9636                	add	a2,a2,a3
    80000bec:	02089693          	slli	a3,a7,0x20
    80000bf0:	9281                	srli	a3,a3,0x20
    80000bf2:	9636                	add	a2,a2,a3
      buf[i++] = tbuf[j];
    80000bf4:	00074683          	lbu	a3,0(a4)
    80000bf8:	00d78023          	sb	a3,0(a5)
    while (--j >= 0) {
    80000bfc:	177d                	addi	a4,a4,-1
    80000bfe:	0785                	addi	a5,a5,1
    80000c00:	fec79ae3          	bne	a5,a2,80000bf4 <cursor_goto_xy+0x116>
    80000c04:	0023079b          	addiw	a5,t1,2
    80000c08:	011787bb          	addw	a5,a5,a7
    80000c0c:	a829                	j	80000c26 <cursor_goto_xy+0x148>
  buf[i++] = '[';
    80000c0e:	4309                	li	t1,2
    80000c10:	b79d                	j	80000b76 <cursor_goto_xy+0x98>
    buf[i++] = '1';
    80000c12:	0023079b          	addiw	a5,t1,2
    80000c16:	ff0f0713          	addi	a4,t5,-16
    80000c1a:	00870f33          	add	t5,a4,s0
    80000c1e:	03100713          	li	a4,49
    80000c22:	feef0823          	sb	a4,-16(t5)
    }
  }
  buf[i++] = 'H';
    80000c26:	ff078713          	addi	a4,a5,-16
    80000c2a:	9722                	add	a4,a4,s0
    80000c2c:	04800693          	li	a3,72
    80000c30:	fed70823          	sb	a3,-16(a4)
    80000c34:	2785                	addiw	a5,a5,1
  buf[i] = '\0';
    80000c36:	17c1                	addi	a5,a5,-16
    80000c38:	97a2                	add	a5,a5,s0
    80000c3a:	fe078823          	sb	zero,-16(a5)
  consputs(buf);
    80000c3e:	fe040513          	addi	a0,s0,-32
    80000c42:	847ff0ef          	jal	80000488 <consputs>
}
    80000c46:	70a2                	ld	ra,40(sp)
    80000c48:	7402                	ld	s0,32(sp)
    80000c4a:	6145                	addi	sp,sp,48
    80000c4c:	8082                	ret
  buf[i++] = ';';
    80000c4e:	87fa                	mv	a5,t5
    80000c50:	bfd9                	j	80000c26 <cursor_goto_xy+0x148>

0000000080000c52 <printf_color>:

void printf_color(int color, char *fmt, ...) {
    80000c52:	7135                	addi	sp,sp,-160
    80000c54:	f486                	sd	ra,104(sp)
    80000c56:	f0a2                	sd	s0,96(sp)
    80000c58:	eca6                	sd	s1,88(sp)
    80000c5a:	1880                	addi	s0,sp,112
    80000c5c:	84ae                	mv	s1,a1
    80000c5e:	e010                	sd	a2,0(s0)
    80000c60:	e414                	sd	a3,8(s0)
    80000c62:	e818                	sd	a4,16(s0)
    80000c64:	ec1c                	sd	a5,24(s0)
    80000c66:	03043023          	sd	a6,32(s0)
    80000c6a:	03143423          	sd	a7,40(s0)
  char buf[32];
  int i = 0;
  buf[i++] = '\033';
    80000c6e:	47ed                	li	a5,27
    80000c70:	faf40023          	sb	a5,-96(s0)
  buf[i++] = '[';
    80000c74:	05b00793          	li	a5,91
    80000c78:	faf400a3          	sb	a5,-95(s0)
  char tbuf[8];
  int j = 0;
  int tc = color;
  while (tc > 0) {
    80000c7c:	0aa05a63          	blez	a0,80000d30 <printf_color+0xde>
    80000c80:	f9840693          	addi	a3,s0,-104
    80000c84:	85b6                	mv	a1,a3
  int j = 0;
    80000c86:	4601                	li	a2,0
    tbuf[j++] = (tc % 10) + '0';
    80000c88:	666668b7          	lui	a7,0x66666
    80000c8c:	66788893          	addi	a7,a7,1639 # 66666667 <_entry-0x19999999>
  while (tc > 0) {
    80000c90:	4325                	li	t1,9
    tbuf[j++] = (tc % 10) + '0';
    80000c92:	8832                	mv	a6,a2
    80000c94:	2605                	addiw	a2,a2,1
    80000c96:	03150733          	mul	a4,a0,a7
    80000c9a:	9709                	srai	a4,a4,0x22
    80000c9c:	41f5579b          	sraiw	a5,a0,0x1f
    80000ca0:	9f1d                	subw	a4,a4,a5
    80000ca2:	0027179b          	slliw	a5,a4,0x2
    80000ca6:	9fb9                	addw	a5,a5,a4
    80000ca8:	0017979b          	slliw	a5,a5,0x1
    80000cac:	40f507bb          	subw	a5,a0,a5
    80000cb0:	0307879b          	addiw	a5,a5,48
    80000cb4:	00f58023          	sb	a5,0(a1)
    tc /= 10;
    80000cb8:	87aa                	mv	a5,a0
    80000cba:	853a                	mv	a0,a4
  while (tc > 0) {
    80000cbc:	0585                	addi	a1,a1,1
    80000cbe:	fcf34ae3          	blt	t1,a5,80000c92 <printf_color+0x40>
  }
  while (--j >= 0) {
    80000cc2:	06084963          	bltz	a6,80000d34 <printf_color+0xe2>
    80000cc6:	00d80733          	add	a4,a6,a3
    80000cca:	fa040793          	addi	a5,s0,-96
    80000cce:	02081693          	slli	a3,a6,0x20
    80000cd2:	9281                	srli	a3,a3,0x20
    80000cd4:	fa140613          	addi	a2,s0,-95
    80000cd8:	9636                	add	a2,a2,a3
    buf[i++] = tbuf[j];
    80000cda:	00074683          	lbu	a3,0(a4)
    80000cde:	00d78123          	sb	a3,2(a5)
  while (--j >= 0) {
    80000ce2:	177d                	addi	a4,a4,-1
    80000ce4:	0785                	addi	a5,a5,1
    80000ce6:	fec79ae3          	bne	a5,a2,80000cda <printf_color+0x88>
    80000cea:	280d                	addiw	a6,a6,3
  }
  buf[i++] = 'm';
    80000cec:	fc080793          	addi	a5,a6,-64
    80000cf0:	97a2                	add	a5,a5,s0
    80000cf2:	06d00713          	li	a4,109
    80000cf6:	fee78023          	sb	a4,-32(a5)
    80000cfa:	2805                	addiw	a6,a6,1
  buf[i] = '\0';
    80000cfc:	fc080793          	addi	a5,a6,-64
    80000d00:	00878833          	add	a6,a5,s0
    80000d04:	fe080023          	sb	zero,-32(a6)
  consputs(buf);
    80000d08:	fa040513          	addi	a0,s0,-96
    80000d0c:	f7cff0ef          	jal	80000488 <consputs>
  va_list ap;
  va_start(ap, fmt);
    80000d10:	f8843823          	sd	s0,-112(s0)
  for (i = 0; (buf[i] = fmt[i] & 0xff) != 0; i++) {
    80000d14:	0004c503          	lbu	a0,0(s1)
    80000d18:	faa40023          	sb	a0,-96(s0)
    80000d1c:	c151                	beqz	a0,80000da0 <printf_color+0x14e>
    80000d1e:	e8ca                	sd	s2,80(sp)
    80000d20:	e0d2                	sd	s4,64(sp)
    80000d22:	fc56                	sd	s5,56(sp)
    80000d24:	4901                	li	s2,0
    if (buf[i] != '%') {
    80000d26:	02500a13          	li	s4,37
      myconsputc(buf[i]);
      continue;
    }
    i++;
    if (buf[i] == 's') {
    80000d2a:	07300a93          	li	s5,115
    80000d2e:	a025                	j	80000d56 <printf_color+0x104>
  buf[i++] = '[';
    80000d30:	4809                	li	a6,2
    80000d32:	bf6d                	j	80000cec <printf_color+0x9a>
    80000d34:	4809                	li	a6,2
    80000d36:	bf5d                	j	80000cec <printf_color+0x9a>
      myconsputc(buf[i]);
    80000d38:	f38ff0ef          	jal	80000470 <myconsputc>
  for (i = 0; (buf[i] = fmt[i] & 0xff) != 0; i++) {
    80000d3c:	0019079b          	addiw	a5,s2,1
    80000d40:	893e                	mv	s2,a5
    80000d42:	00f48733          	add	a4,s1,a5
    80000d46:	00074503          	lbu	a0,0(a4)
    80000d4a:	fc078793          	addi	a5,a5,-64
    80000d4e:	97a2                	add	a5,a5,s0
    80000d50:	fea78023          	sb	a0,-32(a5)
    80000d54:	c139                	beqz	a0,80000d9a <printf_color+0x148>
    if (buf[i] != '%') {
    80000d56:	ff4511e3          	bne	a0,s4,80000d38 <printf_color+0xe6>
    i++;
    80000d5a:	0019079b          	addiw	a5,s2,1
    80000d5e:	893e                	mv	s2,a5
    if (buf[i] == 's') {
    80000d60:	fc078793          	addi	a5,a5,-64
    80000d64:	97a2                	add	a5,a5,s0
    80000d66:	fe07c783          	lbu	a5,-32(a5)
    80000d6a:	fd5799e3          	bne	a5,s5,80000d3c <printf_color+0xea>
    80000d6e:	e4ce                	sd	s3,72(sp)
      char *s = va_arg(ap, char *);
    80000d70:	f9043783          	ld	a5,-112(s0)
    80000d74:	00878713          	addi	a4,a5,8
    80000d78:	f8e43823          	sd	a4,-112(s0)
    80000d7c:	0007b983          	ld	s3,0(a5)
      for (; *s; s++)
    80000d80:	0009c503          	lbu	a0,0(s3)
    80000d84:	c909                	beqz	a0,80000d96 <printf_color+0x144>
        myconsputc(*s);
    80000d86:	eeaff0ef          	jal	80000470 <myconsputc>
      for (; *s; s++)
    80000d8a:	0985                	addi	s3,s3,1
    80000d8c:	0009c503          	lbu	a0,0(s3)
    80000d90:	f97d                	bnez	a0,80000d86 <printf_color+0x134>
    80000d92:	69a6                	ld	s3,72(sp)
    80000d94:	b765                	j	80000d3c <printf_color+0xea>
    80000d96:	69a6                	ld	s3,72(sp)
    80000d98:	b755                	j	80000d3c <printf_color+0xea>
    80000d9a:	6946                	ld	s2,80(sp)
    80000d9c:	6a06                	ld	s4,64(sp)
    80000d9e:	7ae2                	ld	s5,56(sp)
    }
  }
  va_end(ap);
  buf[0] = '\033';
    80000da0:	47ed                	li	a5,27
    80000da2:	faf40023          	sb	a5,-96(s0)
  buf[1] = '[';
    80000da6:	05b00793          	li	a5,91
    80000daa:	faf400a3          	sb	a5,-95(s0)
  buf[2] = '0';
    80000dae:	03000793          	li	a5,48
    80000db2:	faf40123          	sb	a5,-94(s0)
  buf[3] = 'm';
    80000db6:	06d00793          	li	a5,109
    80000dba:	faf401a3          	sb	a5,-93(s0)
  buf[4] = '\0';
    80000dbe:	fa040223          	sb	zero,-92(s0)
  consputs(buf);
    80000dc2:	fa040513          	addi	a0,s0,-96
    80000dc6:	ec2ff0ef          	jal	80000488 <consputs>
}
    80000dca:	70a6                	ld	ra,104(sp)
    80000dcc:	7406                	ld	s0,96(sp)
    80000dce:	64e6                	ld	s1,88(sp)
    80000dd0:	610d                	addi	sp,sp,160
    80000dd2:	8082                	ret

0000000080000dd4 <uart_putc>:

static inline volatile unsigned char *reg(unsigned long base, int offset) {
  return (volatile unsigned char *)(base + offset);
}

void uart_putc(char c) {
    80000dd4:	1141                	addi	sp,sp,-16
    80000dd6:	e406                	sd	ra,8(sp)
    80000dd8:	e022                	sd	s0,0(sp)
    80000dda:	0800                	addi	s0,sp,16
  // 等待直到 UART 发送缓冲区空闲
  while ((*reg(UART0, LSR_OFFSET) & LSR_TX_IDLE) == 0)
    80000ddc:	10000737          	lui	a4,0x10000
    80000de0:	0715                	addi	a4,a4,5 # 10000005 <_entry-0x6ffffffb>
    80000de2:	00074783          	lbu	a5,0(a4)
    80000de6:	0207f793          	andi	a5,a5,32
    80000dea:	dfe5                	beqz	a5,80000de2 <uart_putc+0xe>
    ;
  // 将字符写入 UART 发送缓冲区
  *reg(UART0, THR_OFFSET) = c;
    80000dec:	100007b7          	lui	a5,0x10000
    80000df0:	00a78023          	sb	a0,0(a5) # 10000000 <_entry-0x70000000>
}
    80000df4:	60a2                	ld	ra,8(sp)
    80000df6:	6402                	ld	s0,0(sp)
    80000df8:	0141                	addi	sp,sp,16
    80000dfa:	8082                	ret

0000000080000dfc <uart_puts>:

void uart_puts(const char *s) {
    80000dfc:	1101                	addi	sp,sp,-32
    80000dfe:	ec06                	sd	ra,24(sp)
    80000e00:	e822                	sd	s0,16(sp)
    80000e02:	e426                	sd	s1,8(sp)
    80000e04:	1000                	addi	s0,sp,32
    80000e06:	84aa                	mv	s1,a0
  while (*s) {
    80000e08:	00054503          	lbu	a0,0(a0)
    80000e0c:	c519                	beqz	a0,80000e1a <uart_puts+0x1e>
    uart_putc(*s++);
    80000e0e:	0485                	addi	s1,s1,1
    80000e10:	fc5ff0ef          	jal	80000dd4 <uart_putc>
  while (*s) {
    80000e14:	0004c503          	lbu	a0,0(s1)
    80000e18:	f97d                	bnez	a0,80000e0e <uart_puts+0x12>
  }
}
    80000e1a:	60e2                	ld	ra,24(sp)
    80000e1c:	6442                	ld	s0,16(sp)
    80000e1e:	64a2                	ld	s1,8(sp)
    80000e20:	6105                	addi	sp,sp,32
    80000e22:	8082                	ret

0000000080000e24 <uartinit>:
extern volatile int panicking; // from printf.c
extern volatile int panicked; // from printf.c

void
uartinit(void)
{
    80000e24:	1141                	addi	sp,sp,-16
    80000e26:	e406                	sd	ra,8(sp)
    80000e28:	e022                	sd	s0,0(sp)
    80000e2a:	0800                	addi	s0,sp,16
  // disable interrupts.
  WriteReg(IER, 0x00);
    80000e2c:	100007b7          	lui	a5,0x10000
    80000e30:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>

  // special mode to set baud rate.
  WriteReg(LCR, LCR_BAUD_LATCH);
    80000e34:	10000737          	lui	a4,0x10000
    80000e38:	f8000693          	li	a3,-128
    80000e3c:	00d701a3          	sb	a3,3(a4) # 10000003 <_entry-0x6ffffffd>

  // LSB for baud rate of 38.4K.
  WriteReg(0, 0x03);
    80000e40:	468d                	li	a3,3
    80000e42:	10000637          	lui	a2,0x10000
    80000e46:	00d60023          	sb	a3,0(a2) # 10000000 <_entry-0x70000000>

  // MSB for baud rate of 38.4K.
  WriteReg(1, 0x00);
    80000e4a:	000780a3          	sb	zero,1(a5)

  // leave set-baud mode,
  // and set word length to 8 bits, no parity.
  WriteReg(LCR, LCR_EIGHT_BITS);
    80000e4e:	00d701a3          	sb	a3,3(a4)

  // reset and enable FIFOs.
  WriteReg(FCR, FCR_FIFO_ENABLE | FCR_FIFO_CLEAR);
    80000e52:	8732                	mv	a4,a2
    80000e54:	461d                	li	a2,7
    80000e56:	00c70123          	sb	a2,2(a4)

  // enable transmit and receive interrupts.
  WriteReg(IER, IER_TX_ENABLE | IER_RX_ENABLE);
    80000e5a:	00d780a3          	sb	a3,1(a5)

  initlock(&tx_lock, "uart");
    80000e5e:	00007597          	auipc	a1,0x7
    80000e62:	41258593          	addi	a1,a1,1042 # 80008270 <etext+0x270>
    80000e66:	0000a517          	auipc	a0,0xa
    80000e6a:	e0a50513          	addi	a0,a0,-502 # 8000ac70 <tx_lock>
    80000e6e:	3ae000ef          	jal	8000121c <initlock>
}
    80000e72:	60a2                	ld	ra,8(sp)
    80000e74:	6402                	ld	s0,0(sp)
    80000e76:	0141                	addi	sp,sp,16
    80000e78:	8082                	ret

0000000080000e7a <uartwrite>:
// transmit buf[] to the uart. it blocks if the
// uart is busy, so it cannot be called from
// interrupts, only from write() system calls.
void
uartwrite(char buf[], int n)
{
    80000e7a:	715d                	addi	sp,sp,-80
    80000e7c:	e486                	sd	ra,72(sp)
    80000e7e:	e0a2                	sd	s0,64(sp)
    80000e80:	fc26                	sd	s1,56(sp)
    80000e82:	ec56                	sd	s5,24(sp)
    80000e84:	0880                	addi	s0,sp,80
    80000e86:	8aaa                	mv	s5,a0
    80000e88:	84ae                	mv	s1,a1
  acquire(&tx_lock);
    80000e8a:	0000a517          	auipc	a0,0xa
    80000e8e:	de650513          	addi	a0,a0,-538 # 8000ac70 <tx_lock>
    80000e92:	3d0000ef          	jal	80001262 <acquire>

  int i = 0;
  while(i < n){ 
    80000e96:	06905063          	blez	s1,80000ef6 <uartwrite+0x7c>
    80000e9a:	f84a                	sd	s2,48(sp)
    80000e9c:	f44e                	sd	s3,40(sp)
    80000e9e:	f052                	sd	s4,32(sp)
    80000ea0:	e85a                	sd	s6,16(sp)
    80000ea2:	e45e                	sd	s7,8(sp)
    80000ea4:	8a56                	mv	s4,s5
    80000ea6:	9aa6                	add	s5,s5,s1
    while(tx_busy != 0){
    80000ea8:	00009497          	auipc	s1,0x9
    80000eac:	ca448493          	addi	s1,s1,-860 # 80009b4c <tx_busy>
      // wait for a UART transmit-complete interrupt
      // to set tx_busy to 0.
      sleep(&tx_chan, &tx_lock);
    80000eb0:	0000a997          	auipc	s3,0xa
    80000eb4:	dc098993          	addi	s3,s3,-576 # 8000ac70 <tx_lock>
    80000eb8:	00009917          	auipc	s2,0x9
    80000ebc:	c9090913          	addi	s2,s2,-880 # 80009b48 <tx_chan>
    }   
      
    WriteReg(THR, buf[i]);
    80000ec0:	10000bb7          	lui	s7,0x10000
    i += 1;
    tx_busy = 1;
    80000ec4:	4b05                	li	s6,1
    80000ec6:	a005                	j	80000ee6 <uartwrite+0x6c>
      sleep(&tx_chan, &tx_lock);
    80000ec8:	85ce                	mv	a1,s3
    80000eca:	854a                	mv	a0,s2
    80000ecc:	747010ef          	jal	80002e12 <sleep>
    while(tx_busy != 0){
    80000ed0:	409c                	lw	a5,0(s1)
    80000ed2:	fbfd                	bnez	a5,80000ec8 <uartwrite+0x4e>
    WriteReg(THR, buf[i]);
    80000ed4:	000a4783          	lbu	a5,0(s4)
    80000ed8:	00fb8023          	sb	a5,0(s7) # 10000000 <_entry-0x70000000>
    tx_busy = 1;
    80000edc:	0164a023          	sw	s6,0(s1)
  while(i < n){ 
    80000ee0:	0a05                	addi	s4,s4,1
    80000ee2:	015a0563          	beq	s4,s5,80000eec <uartwrite+0x72>
    while(tx_busy != 0){
    80000ee6:	409c                	lw	a5,0(s1)
    80000ee8:	f3e5                	bnez	a5,80000ec8 <uartwrite+0x4e>
    80000eea:	b7ed                	j	80000ed4 <uartwrite+0x5a>
    80000eec:	7942                	ld	s2,48(sp)
    80000eee:	79a2                	ld	s3,40(sp)
    80000ef0:	7a02                	ld	s4,32(sp)
    80000ef2:	6b42                	ld	s6,16(sp)
    80000ef4:	6ba2                	ld	s7,8(sp)
  }

  release(&tx_lock);
    80000ef6:	0000a517          	auipc	a0,0xa
    80000efa:	d7a50513          	addi	a0,a0,-646 # 8000ac70 <tx_lock>
    80000efe:	3a8000ef          	jal	800012a6 <release>
}
    80000f02:	60a6                	ld	ra,72(sp)
    80000f04:	6406                	ld	s0,64(sp)
    80000f06:	74e2                	ld	s1,56(sp)
    80000f08:	6ae2                	ld	s5,24(sp)
    80000f0a:	6161                	addi	sp,sp,80
    80000f0c:	8082                	ret

0000000080000f0e <uartputc_sync>:
// interrupts, for use by kernel printf() and
// to echo characters. it spins waiting for the uart's
// output register to be empty.
void
uartputc_sync(int c)
{
    80000f0e:	1101                	addi	sp,sp,-32
    80000f10:	ec06                	sd	ra,24(sp)
    80000f12:	e822                	sd	s0,16(sp)
    80000f14:	e426                	sd	s1,8(sp)
    80000f16:	1000                	addi	s0,sp,32
    80000f18:	84aa                	mv	s1,a0
  if(panicking == 0)
    80000f1a:	00009797          	auipc	a5,0x9
    80000f1e:	c2a7a783          	lw	a5,-982(a5) # 80009b44 <panicking>
    80000f22:	cf95                	beqz	a5,80000f5e <uartputc_sync+0x50>
    push_off();

  if(panicked){
    80000f24:	00009797          	auipc	a5,0x9
    80000f28:	c1c7a783          	lw	a5,-996(a5) # 80009b40 <panicked>
    80000f2c:	ef85                	bnez	a5,80000f64 <uartputc_sync+0x56>
    for(;;)
      ;
  }

  // wait for Transmit Holding Empty to be set in LSR.
  while((ReadReg(LSR) & LSR_TX_IDLE) == 0)
    80000f2e:	10000737          	lui	a4,0x10000
    80000f32:	0715                	addi	a4,a4,5 # 10000005 <_entry-0x6ffffffb>
    80000f34:	00074783          	lbu	a5,0(a4)
    80000f38:	0207f793          	andi	a5,a5,32
    80000f3c:	dfe5                	beqz	a5,80000f34 <uartputc_sync+0x26>
    ;
  WriteReg(THR, c);
    80000f3e:	0ff4f513          	zext.b	a0,s1
    80000f42:	100007b7          	lui	a5,0x10000
    80000f46:	00a78023          	sb	a0,0(a5) # 10000000 <_entry-0x70000000>

  if(panicking == 0)
    80000f4a:	00009797          	auipc	a5,0x9
    80000f4e:	bfa7a783          	lw	a5,-1030(a5) # 80009b44 <panicking>
    80000f52:	cb91                	beqz	a5,80000f66 <uartputc_sync+0x58>
    pop_off();
}
    80000f54:	60e2                	ld	ra,24(sp)
    80000f56:	6442                	ld	s0,16(sp)
    80000f58:	64a2                	ld	s1,8(sp)
    80000f5a:	6105                	addi	sp,sp,32
    80000f5c:	8082                	ret
    push_off();
    80000f5e:	22a000ef          	jal	80001188 <push_off>
    80000f62:	b7c9                	j	80000f24 <uartputc_sync+0x16>
    for(;;)
    80000f64:	a001                	j	80000f64 <uartputc_sync+0x56>
    pop_off();
    80000f66:	266000ef          	jal	800011cc <pop_off>
}
    80000f6a:	b7ed                	j	80000f54 <uartputc_sync+0x46>

0000000080000f6c <uartgetc>:

// read one input character from the UART.
// return -1 if none is waiting.
int
uartgetc(void)
{
    80000f6c:	1141                	addi	sp,sp,-16
    80000f6e:	e406                	sd	ra,8(sp)
    80000f70:	e022                	sd	s0,0(sp)
    80000f72:	0800                	addi	s0,sp,16
  if(ReadReg(LSR) & LSR_RX_READY){
    80000f74:	100007b7          	lui	a5,0x10000
    80000f78:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80000f7c:	8b85                	andi	a5,a5,1
    80000f7e:	cb89                	beqz	a5,80000f90 <uartgetc+0x24>
    // input data is ready.
    return ReadReg(RHR);
    80000f80:	100007b7          	lui	a5,0x10000
    80000f84:	0007c503          	lbu	a0,0(a5) # 10000000 <_entry-0x70000000>
  } else {
    return -1;
  }
}
    80000f88:	60a2                	ld	ra,8(sp)
    80000f8a:	6402                	ld	s0,0(sp)
    80000f8c:	0141                	addi	sp,sp,16
    80000f8e:	8082                	ret
    return -1;
    80000f90:	557d                	li	a0,-1
    80000f92:	bfdd                	j	80000f88 <uartgetc+0x1c>

0000000080000f94 <uartintr>:
// handle a uart interrupt, raised because input has
// arrived, or the uart is ready for more output, or
// both. called from devintr().
void
uartintr(void)
{
    80000f94:	1101                	addi	sp,sp,-32
    80000f96:	ec06                	sd	ra,24(sp)
    80000f98:	e822                	sd	s0,16(sp)
    80000f9a:	e426                	sd	s1,8(sp)
    80000f9c:	1000                	addi	s0,sp,32
  ReadReg(ISR); // acknowledge the interrupt
    80000f9e:	100007b7          	lui	a5,0x10000
    80000fa2:	0027c783          	lbu	a5,2(a5) # 10000002 <_entry-0x6ffffffe>

  acquire(&tx_lock);
    80000fa6:	0000a517          	auipc	a0,0xa
    80000faa:	cca50513          	addi	a0,a0,-822 # 8000ac70 <tx_lock>
    80000fae:	2b4000ef          	jal	80001262 <acquire>
  if(ReadReg(LSR) & LSR_TX_IDLE){
    80000fb2:	100007b7          	lui	a5,0x10000
    80000fb6:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80000fba:	0207f793          	andi	a5,a5,32
    80000fbe:	ef99                	bnez	a5,80000fdc <uartintr+0x48>
    // UART finished transmitting; wake up sending thread.
    tx_busy = 0;
    wakeup(&tx_chan);
  }
  release(&tx_lock);
    80000fc0:	0000a517          	auipc	a0,0xa
    80000fc4:	cb050513          	addi	a0,a0,-848 # 8000ac70 <tx_lock>
    80000fc8:	2de000ef          	jal	800012a6 <release>

  // read and process incoming characters.
  while(1){
    int c = uartgetc();
    if(c == -1)
    80000fcc:	54fd                	li	s1,-1
    int c = uartgetc();
    80000fce:	f9fff0ef          	jal	80000f6c <uartgetc>
    if(c == -1)
    80000fd2:	02950063          	beq	a0,s1,80000ff2 <uartintr+0x5e>
      break;
    consoleintr(c);
    80000fd6:	cf8ff0ef          	jal	800004ce <consoleintr>
  while(1){
    80000fda:	bfd5                	j	80000fce <uartintr+0x3a>
    tx_busy = 0;
    80000fdc:	00009797          	auipc	a5,0x9
    80000fe0:	b607a823          	sw	zero,-1168(a5) # 80009b4c <tx_busy>
    wakeup(&tx_chan);
    80000fe4:	00009517          	auipc	a0,0x9
    80000fe8:	b6450513          	addi	a0,a0,-1180 # 80009b48 <tx_chan>
    80000fec:	673010ef          	jal	80002e5e <wakeup>
    80000ff0:	bfc1                	j	80000fc0 <uartintr+0x2c>
  }
}
    80000ff2:	60e2                	ld	ra,24(sp)
    80000ff4:	6442                	ld	s0,16(sp)
    80000ff6:	64a2                	ld	s1,8(sp)
    80000ff8:	6105                	addi	sp,sp,32
    80000ffa:	8082                	ret

0000000080000ffc <kfree>:
  printf("PHYSTOP = %p\n", (void *)PHYSTOP);
  freerange(end, (void *)PHYSTOP);
  printf("kinit completed\n");
}

void kfree(void *pa) {
    80000ffc:	1101                	addi	sp,sp,-32
    80000ffe:	ec06                	sd	ra,24(sp)
    80001000:	e822                	sd	s0,16(sp)
    80001002:	e426                	sd	s1,8(sp)
    80001004:	1000                	addi	s0,sp,32
  struct run *r;

  if (((uint64)pa % PGSIZE) != 0 || (char *)pa < end || (uint64)pa >= PHYSTOP)
    80001006:	00016797          	auipc	a5,0x16
    8000100a:	01278793          	addi	a5,a5,18 # 80017018 <__bss_end>
    8000100e:	00f53733          	sltu	a4,a0,a5
    80001012:	47c5                	li	a5,17
    80001014:	07ee                	slli	a5,a5,0x1b
    80001016:	17fd                	addi	a5,a5,-1
    80001018:	00a7b7b3          	sltu	a5,a5,a0
    8000101c:	8fd9                	or	a5,a5,a4
    8000101e:	e78d                	bnez	a5,80001048 <kfree+0x4c>
    80001020:	84aa                	mv	s1,a0
    80001022:	03451793          	slli	a5,a0,0x34
    80001026:	e38d                	bnez	a5,80001048 <kfree+0x4c>
    panic("kfree:wrong address to free\n");

  // Fill with junk to catch dangling refs.
  memset(pa, 1, PGSIZE);
    80001028:	6605                	lui	a2,0x1
    8000102a:	4585                	li	a1,1
    8000102c:	2b6000ef          	jal	800012e2 <memset>

  r = (struct run *)pa;

  r->next = kmem.freelist;
    80001030:	00009797          	auipc	a5,0x9
    80001034:	b2078793          	addi	a5,a5,-1248 # 80009b50 <kmem>
    80001038:	6398                	ld	a4,0(a5)
    8000103a:	e098                	sd	a4,0(s1)
  kmem.freelist = r;
    8000103c:	e384                	sd	s1,0(a5)
}
    8000103e:	60e2                	ld	ra,24(sp)
    80001040:	6442                	ld	s0,16(sp)
    80001042:	64a2                	ld	s1,8(sp)
    80001044:	6105                	addi	sp,sp,32
    80001046:	8082                	ret
    panic("kfree:wrong address to free\n");
    80001048:	00007517          	auipc	a0,0x7
    8000104c:	23050513          	addi	a0,a0,560 # 80008278 <etext+0x278>
    80001050:	9f7ff0ef          	jal	80000a46 <panic>

0000000080001054 <freerange>:

void freerange(void *pa_start, void *pa_end) {
    80001054:	7179                	addi	sp,sp,-48
    80001056:	f406                	sd	ra,40(sp)
    80001058:	f022                	sd	s0,32(sp)
    8000105a:	ec26                	sd	s1,24(sp)
    8000105c:	e84a                	sd	s2,16(sp)
    8000105e:	1800                	addi	s0,sp,48
    80001060:	84aa                	mv	s1,a0
    80001062:	892e                	mv	s2,a1
  printf("freerange:pa_start: %p \n", pa_start);
    80001064:	85aa                	mv	a1,a0
    80001066:	00007517          	auipc	a0,0x7
    8000106a:	23250513          	addi	a0,a0,562 # 80008298 <etext+0x298>
    8000106e:	eaeff0ef          	jal	8000071c <printf>
  printf("freerange:pa_end: %p \n", pa_end);
    80001072:	85ca                	mv	a1,s2
    80001074:	00007517          	auipc	a0,0x7
    80001078:	24450513          	addi	a0,a0,580 # 800082b8 <etext+0x2b8>
    8000107c:	ea0ff0ef          	jal	8000071c <printf>
  char *p;
  p = (char *)PGROUNDUP((uint64)pa_start);
    80001080:	6785                	lui	a5,0x1
    80001082:	fff78713          	addi	a4,a5,-1 # fff <_entry-0x7ffff001>
    80001086:	94ba                	add	s1,s1,a4
    80001088:	777d                	lui	a4,0xfffff
    8000108a:	8cf9                	and	s1,s1,a4
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    8000108c:	94be                	add	s1,s1,a5
    8000108e:	00996f63          	bltu	s2,s1,800010ac <freerange+0x58>
    80001092:	e44e                	sd	s3,8(sp)
    80001094:	e052                	sd	s4,0(sp)
    kfree(p);
    80001096:	8a3a                	mv	s4,a4
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    80001098:	89be                	mv	s3,a5
    kfree(p);
    8000109a:	01448533          	add	a0,s1,s4
    8000109e:	f5fff0ef          	jal	80000ffc <kfree>
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    800010a2:	94ce                	add	s1,s1,s3
    800010a4:	fe997be3          	bgeu	s2,s1,8000109a <freerange+0x46>
    800010a8:	69a2                	ld	s3,8(sp)
    800010aa:	6a02                	ld	s4,0(sp)
  }
  printf("freerange completed\n");
    800010ac:	00007517          	auipc	a0,0x7
    800010b0:	22450513          	addi	a0,a0,548 # 800082d0 <etext+0x2d0>
    800010b4:	e68ff0ef          	jal	8000071c <printf>
}
    800010b8:	70a2                	ld	ra,40(sp)
    800010ba:	7402                	ld	s0,32(sp)
    800010bc:	64e2                	ld	s1,24(sp)
    800010be:	6942                	ld	s2,16(sp)
    800010c0:	6145                	addi	sp,sp,48
    800010c2:	8082                	ret

00000000800010c4 <kinit>:
void kinit() {
    800010c4:	1141                	addi	sp,sp,-16
    800010c6:	e406                	sd	ra,8(sp)
    800010c8:	e022                	sd	s0,0(sp)
    800010ca:	0800                	addi	s0,sp,16
  printf("end is %p\n", end);
    800010cc:	00016597          	auipc	a1,0x16
    800010d0:	f4c58593          	addi	a1,a1,-180 # 80017018 <__bss_end>
    800010d4:	00007517          	auipc	a0,0x7
    800010d8:	21450513          	addi	a0,a0,532 # 800082e8 <etext+0x2e8>
    800010dc:	e40ff0ef          	jal	8000071c <printf>
  printf("PHYSTOP is %p\n", (void *)PHYSTOP);
    800010e0:	45c5                	li	a1,17
    800010e2:	05ee                	slli	a1,a1,0x1b
    800010e4:	00007517          	auipc	a0,0x7
    800010e8:	21450513          	addi	a0,a0,532 # 800082f8 <etext+0x2f8>
    800010ec:	e30ff0ef          	jal	8000071c <printf>
  printf("kinit called\n");
    800010f0:	00007517          	auipc	a0,0x7
    800010f4:	21850513          	addi	a0,a0,536 # 80008308 <etext+0x308>
    800010f8:	e24ff0ef          	jal	8000071c <printf>
  asm volatile("csrr %0, satp" : "=r" (x) );
    800010fc:	180025f3          	csrr	a1,satp
  printf("satp = 0x%lx\n", r_satp());
    80001100:	00007517          	auipc	a0,0x7
    80001104:	21850513          	addi	a0,a0,536 # 80008318 <etext+0x318>
    80001108:	e14ff0ef          	jal	8000071c <printf>
  printf("kernel_pagetable = %p\n", kernel_pagetable);
    8000110c:	00009597          	auipc	a1,0x9
    80001110:	a7c5b583          	ld	a1,-1412(a1) # 80009b88 <kernel_pagetable>
    80001114:	00007517          	auipc	a0,0x7
    80001118:	21450513          	addi	a0,a0,532 # 80008328 <etext+0x328>
    8000111c:	e00ff0ef          	jal	8000071c <printf>
  printf("PHYSTOP = %p\n", (void *)PHYSTOP);
    80001120:	45c5                	li	a1,17
    80001122:	05ee                	slli	a1,a1,0x1b
    80001124:	00007517          	auipc	a0,0x7
    80001128:	21c50513          	addi	a0,a0,540 # 80008340 <etext+0x340>
    8000112c:	df0ff0ef          	jal	8000071c <printf>
  freerange(end, (void *)PHYSTOP);
    80001130:	45c5                	li	a1,17
    80001132:	05ee                	slli	a1,a1,0x1b
    80001134:	00016517          	auipc	a0,0x16
    80001138:	ee450513          	addi	a0,a0,-284 # 80017018 <__bss_end>
    8000113c:	f19ff0ef          	jal	80001054 <freerange>
  printf("kinit completed\n");
    80001140:	00007517          	auipc	a0,0x7
    80001144:	21050513          	addi	a0,a0,528 # 80008350 <etext+0x350>
    80001148:	dd4ff0ef          	jal	8000071c <printf>
}
    8000114c:	60a2                	ld	ra,8(sp)
    8000114e:	6402                	ld	s0,0(sp)
    80001150:	0141                	addi	sp,sp,16
    80001152:	8082                	ret

0000000080001154 <kalloc>:

// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
void *kalloc(void) {
    80001154:	1101                	addi	sp,sp,-32
    80001156:	ec06                	sd	ra,24(sp)
    80001158:	e822                	sd	s0,16(sp)
    8000115a:	e426                	sd	s1,8(sp)
    8000115c:	1000                	addi	s0,sp,32
  struct run *r;

  r = kmem.freelist;
    8000115e:	00009497          	auipc	s1,0x9
    80001162:	9f24b483          	ld	s1,-1550(s1) # 80009b50 <kmem>
  if (r)
    80001166:	c899                	beqz	s1,8000117c <kalloc+0x28>
    kmem.freelist = r->next;
    80001168:	609c                	ld	a5,0(s1)
    8000116a:	00009717          	auipc	a4,0x9
    8000116e:	9ef73323          	sd	a5,-1562(a4) # 80009b50 <kmem>

  if (r)
    memset((char *)r, 5, PGSIZE); // fill with junk
    80001172:	6605                	lui	a2,0x1
    80001174:	4595                	li	a1,5
    80001176:	8526                	mv	a0,s1
    80001178:	16a000ef          	jal	800012e2 <memset>
  return (void *)r;
}
    8000117c:	8526                	mv	a0,s1
    8000117e:	60e2                	ld	ra,24(sp)
    80001180:	6442                	ld	s0,16(sp)
    80001182:	64a2                	ld	s1,8(sp)
    80001184:	6105                	addi	sp,sp,32
    80001186:	8082                	ret

0000000080001188 <push_off>:
#include "def.h"

// 每获取一次aquire，调用push_off，关闭中断，防止中断时获取一个已经被占据的锁（死锁）
void push_off(void) {
    80001188:	1101                	addi	sp,sp,-32
    8000118a:	ec06                	sd	ra,24(sp)
    8000118c:	e822                	sd	s0,16(sp)
    8000118e:	e426                	sd	s1,8(sp)
    80001190:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80001192:	100027f3          	csrr	a5,sstatus
    80001196:	84be                	mv	s1,a5
    80001198:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    8000119c:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    8000119e:	10079073          	csrw	sstatus,a5
  int old = intr_get();

  intr_off();

  if (mycpu()->noff == 0) {
    800011a2:	69c010ef          	jal	8000283e <mycpu>
    800011a6:	5d3c                	lw	a5,120(a0)
    800011a8:	cb99                	beqz	a5,800011be <push_off+0x36>
    mycpu()->intena = old;
  }
  mycpu()->noff += 1;
    800011aa:	694010ef          	jal	8000283e <mycpu>
    800011ae:	5d3c                	lw	a5,120(a0)
    800011b0:	2785                	addiw	a5,a5,1
    800011b2:	dd3c                	sw	a5,120(a0)
}
    800011b4:	60e2                	ld	ra,24(sp)
    800011b6:	6442                	ld	s0,16(sp)
    800011b8:	64a2                	ld	s1,8(sp)
    800011ba:	6105                	addi	sp,sp,32
    800011bc:	8082                	ret
    mycpu()->intena = old;
    800011be:	680010ef          	jal	8000283e <mycpu>
  return (x & SSTATUS_SIE) != 0;
    800011c2:	0014d793          	srli	a5,s1,0x1
    800011c6:	8b85                	andi	a5,a5,1
    800011c8:	dd7c                	sw	a5,124(a0)
    800011ca:	b7c5                	j	800011aa <push_off+0x22>

00000000800011cc <pop_off>:

// 释放锁时调用
void pop_off(void) {
    800011cc:	1141                	addi	sp,sp,-16
    800011ce:	e406                	sd	ra,8(sp)
    800011d0:	e022                	sd	s0,0(sp)
    800011d2:	0800                	addi	s0,sp,16
  struct cpu *c = mycpu();
    800011d4:	66a010ef          	jal	8000283e <mycpu>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    800011d8:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    800011dc:	8b89                	andi	a5,a5,2

  if (intr_get()) 
    800011de:	e39d                	bnez	a5,80001204 <pop_off+0x38>
    panic("pop_off - interruptible");
  
  if (c->noff < 1) 
    800011e0:	5d3c                	lw	a5,120(a0)
    800011e2:	02f05763          	blez	a5,80001210 <pop_off+0x44>
    panic("pop_off");

    c->noff -= 1;
    800011e6:	37fd                	addiw	a5,a5,-1
    800011e8:	dd3c                	sw	a5,120(a0)
  
  if (c->noff == 0 && c->intena) 
    800011ea:	eb89                	bnez	a5,800011fc <pop_off+0x30>
    800011ec:	5d7c                	lw	a5,124(a0)
    800011ee:	c799                	beqz	a5,800011fc <pop_off+0x30>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    800011f0:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    800011f4:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    800011f8:	10079073          	csrw	sstatus,a5
    intr_on();
  
}
    800011fc:	60a2                	ld	ra,8(sp)
    800011fe:	6402                	ld	s0,0(sp)
    80001200:	0141                	addi	sp,sp,16
    80001202:	8082                	ret
    panic("pop_off - interruptible");
    80001204:	00007517          	auipc	a0,0x7
    80001208:	16450513          	addi	a0,a0,356 # 80008368 <etext+0x368>
    8000120c:	83bff0ef          	jal	80000a46 <panic>
    panic("pop_off");
    80001210:	00007517          	auipc	a0,0x7
    80001214:	17050513          	addi	a0,a0,368 # 80008380 <etext+0x380>
    80001218:	82fff0ef          	jal	80000a46 <panic>

000000008000121c <initlock>:

void initlock(struct spinlock *lk, char *name) {
    8000121c:	1141                	addi	sp,sp,-16
    8000121e:	e406                	sd	ra,8(sp)
    80001220:	e022                	sd	s0,0(sp)
    80001222:	0800                	addi	s0,sp,16
  lk->name = name;
    80001224:	e50c                	sd	a1,8(a0)
  lk->locked = 0;
    80001226:	00052023          	sw	zero,0(a0)
  lk->cpu = 0;
    8000122a:	00053823          	sd	zero,16(a0)
}
    8000122e:	60a2                	ld	ra,8(sp)
    80001230:	6402                	ld	s0,0(sp)
    80001232:	0141                	addi	sp,sp,16
    80001234:	8082                	ret

0000000080001236 <holding>:

// 当前cpu是否持有锁
int holding(struct spinlock *lk) {
  int r;
  r = (lk->locked && lk->cpu == mycpu());
    80001236:	411c                	lw	a5,0(a0)
    80001238:	e399                	bnez	a5,8000123e <holding+0x8>
    8000123a:	4501                	li	a0,0
  return r;
}
    8000123c:	8082                	ret
int holding(struct spinlock *lk) {
    8000123e:	1101                	addi	sp,sp,-32
    80001240:	ec06                	sd	ra,24(sp)
    80001242:	e822                	sd	s0,16(sp)
    80001244:	e426                	sd	s1,8(sp)
    80001246:	1000                	addi	s0,sp,32
  r = (lk->locked && lk->cpu == mycpu());
    80001248:	691c                	ld	a5,16(a0)
    8000124a:	84be                	mv	s1,a5
    8000124c:	5f2010ef          	jal	8000283e <mycpu>
    80001250:	40a48533          	sub	a0,s1,a0
    80001254:	00153513          	seqz	a0,a0
}
    80001258:	60e2                	ld	ra,24(sp)
    8000125a:	6442                	ld	s0,16(sp)
    8000125c:	64a2                	ld	s1,8(sp)
    8000125e:	6105                	addi	sp,sp,32
    80001260:	8082                	ret

0000000080001262 <acquire>:

void acquire(struct spinlock *lk) {
    80001262:	1101                	addi	sp,sp,-32
    80001264:	ec06                	sd	ra,24(sp)
    80001266:	e822                	sd	s0,16(sp)
    80001268:	e426                	sd	s1,8(sp)
    8000126a:	1000                	addi	s0,sp,32
    8000126c:	84aa                	mv	s1,a0
  push_off(); // 关闭中断
    8000126e:	f1bff0ef          	jal	80001188 <push_off>
  if (holding(lk)) {
    80001272:	8526                	mv	a0,s1
    80001274:	fc3ff0ef          	jal	80001236 <holding>
    panic("acquire");
  }
  // 自旋等待锁
  while (__sync_lock_test_and_set(&lk->locked, 1) != 0)
    80001278:	4705                	li	a4,1
  if (holding(lk)) {
    8000127a:	e105                	bnez	a0,8000129a <acquire+0x38>
  while (__sync_lock_test_and_set(&lk->locked, 1) != 0)
    8000127c:	87ba                	mv	a5,a4
    8000127e:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80001282:	2781                	sext.w	a5,a5
    80001284:	ffe5                	bnez	a5,8000127c <acquire+0x1a>
    ;

  __sync_synchronize(); // 内存屏障，防止编译器重排序
    80001286:	0330000f          	fence	rw,rw

  // 获得锁后，记录当前cpu
  lk->cpu = mycpu();
    8000128a:	5b4010ef          	jal	8000283e <mycpu>
    8000128e:	e888                	sd	a0,16(s1)
  // if(strncmp(lk->name, "proc", 4))
  // printf("acquired spinlock: %s\n",lk->name);
}
    80001290:	60e2                	ld	ra,24(sp)
    80001292:	6442                	ld	s0,16(sp)
    80001294:	64a2                	ld	s1,8(sp)
    80001296:	6105                	addi	sp,sp,32
    80001298:	8082                	ret
    panic("acquire");
    8000129a:	00007517          	auipc	a0,0x7
    8000129e:	0ee50513          	addi	a0,a0,238 # 80008388 <etext+0x388>
    800012a2:	fa4ff0ef          	jal	80000a46 <panic>

00000000800012a6 <release>:

void release(struct spinlock *lk) {
    800012a6:	1101                	addi	sp,sp,-32
    800012a8:	ec06                	sd	ra,24(sp)
    800012aa:	e822                	sd	s0,16(sp)
    800012ac:	e426                	sd	s1,8(sp)
    800012ae:	1000                	addi	s0,sp,32
    800012b0:	84aa                	mv	s1,a0
  if (!holding(lk)) {
    800012b2:	f85ff0ef          	jal	80001236 <holding>
    800012b6:	c105                	beqz	a0,800012d6 <release+0x30>
    panic("release");
  }

  lk->cpu = 0;
    800012b8:	0004b823          	sd	zero,16(s1)

  __sync_synchronize(); // 内存屏障，防止编译器重排序
    800012bc:	0330000f          	fence	rw,rw

  // 释放锁
  __sync_lock_release(&lk->locked);
    800012c0:	0310000f          	fence	rw,w
    800012c4:	0004a023          	sw	zero,0(s1)

  // if(strncmp(lk->name, "proc", 4))
  // printf("released spinlock: %s\n",lk->name);
  pop_off(); // 恢复中断状态
    800012c8:	f05ff0ef          	jal	800011cc <pop_off>
}
    800012cc:	60e2                	ld	ra,24(sp)
    800012ce:	6442                	ld	s0,16(sp)
    800012d0:	64a2                	ld	s1,8(sp)
    800012d2:	6105                	addi	sp,sp,32
    800012d4:	8082                	ret
    panic("release");
    800012d6:	00007517          	auipc	a0,0x7
    800012da:	0ba50513          	addi	a0,a0,186 # 80008390 <etext+0x390>
    800012de:	f68ff0ef          	jal	80000a46 <panic>

00000000800012e2 <memset>:
#include "types.h"

void*
memset(void *dst, int c, uint n)
{
    800012e2:	1141                	addi	sp,sp,-16
    800012e4:	e406                	sd	ra,8(sp)
    800012e6:	e022                	sd	s0,0(sp)
    800012e8:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
    800012ea:	ca19                	beqz	a2,80001300 <memset+0x1e>
    800012ec:	87aa                	mv	a5,a0
    800012ee:	1602                	slli	a2,a2,0x20
    800012f0:	9201                	srli	a2,a2,0x20
    800012f2:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    800012f6:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
    800012fa:	0785                	addi	a5,a5,1
    800012fc:	fee79de3          	bne	a5,a4,800012f6 <memset+0x14>
  }
  return dst;
}
    80001300:	60a2                	ld	ra,8(sp)
    80001302:	6402                	ld	s0,0(sp)
    80001304:	0141                	addi	sp,sp,16
    80001306:	8082                	ret

0000000080001308 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint n)
{
    80001308:	1141                	addi	sp,sp,-16
    8000130a:	e406                	sd	ra,8(sp)
    8000130c:	e022                	sd	s0,0(sp)
    8000130e:	0800                	addi	s0,sp,16
  const uchar *s1, *s2;

  s1 = v1;
  s2 = v2;
  while(n-- > 0){
    80001310:	c61d                	beqz	a2,8000133e <memcmp+0x36>
    80001312:	1602                	slli	a2,a2,0x20
    80001314:	9201                	srli	a2,a2,0x20
    80001316:	00c506b3          	add	a3,a0,a2
    if(*s1 != *s2)
    8000131a:	00054783          	lbu	a5,0(a0)
    8000131e:	0005c703          	lbu	a4,0(a1)
    80001322:	00e79863          	bne	a5,a4,80001332 <memcmp+0x2a>
      return *s1 - *s2;
    s1++, s2++;
    80001326:	0505                	addi	a0,a0,1
    80001328:	0585                	addi	a1,a1,1
  while(n-- > 0){
    8000132a:	fed518e3          	bne	a0,a3,8000131a <memcmp+0x12>
  }

  return 0;
    8000132e:	4501                	li	a0,0
    80001330:	a019                	j	80001336 <memcmp+0x2e>
      return *s1 - *s2;
    80001332:	40e7853b          	subw	a0,a5,a4
}
    80001336:	60a2                	ld	ra,8(sp)
    80001338:	6402                	ld	s0,0(sp)
    8000133a:	0141                	addi	sp,sp,16
    8000133c:	8082                	ret
  return 0;
    8000133e:	4501                	li	a0,0
    80001340:	bfdd                	j	80001336 <memcmp+0x2e>

0000000080001342 <memmove>:

void*
memmove(void *dst, const void *src, uint n)
{
    80001342:	1141                	addi	sp,sp,-16
    80001344:	e406                	sd	ra,8(sp)
    80001346:	e022                	sd	s0,0(sp)
    80001348:	0800                	addi	s0,sp,16
  const char *s;
  char *d;

  if(n == 0)
    8000134a:	c205                	beqz	a2,8000136a <memmove+0x28>
    return dst;
  
  s = src;
  d = dst;
  if(s < d && s + n > d){
    8000134c:	02a5e363          	bltu	a1,a0,80001372 <memmove+0x30>
    s += n;
    d += n;
    while(n-- > 0)
      *--d = *--s;
  } else
    while(n-- > 0)
    80001350:	1602                	slli	a2,a2,0x20
    80001352:	9201                	srli	a2,a2,0x20
    80001354:	00c587b3          	add	a5,a1,a2
{
    80001358:	872a                	mv	a4,a0
      *d++ = *s++;
    8000135a:	0585                	addi	a1,a1,1
    8000135c:	0705                	addi	a4,a4,1
    8000135e:	fff5c683          	lbu	a3,-1(a1)
    80001362:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
    80001366:	feb79ae3          	bne	a5,a1,8000135a <memmove+0x18>

  return dst;
}
    8000136a:	60a2                	ld	ra,8(sp)
    8000136c:	6402                	ld	s0,0(sp)
    8000136e:	0141                	addi	sp,sp,16
    80001370:	8082                	ret
  if(s < d && s + n > d){
    80001372:	02061693          	slli	a3,a2,0x20
    80001376:	9281                	srli	a3,a3,0x20
    80001378:	00d58733          	add	a4,a1,a3
    8000137c:	fce57ae3          	bgeu	a0,a4,80001350 <memmove+0xe>
    d += n;
    80001380:	96aa                	add	a3,a3,a0
    while(n-- > 0)
    80001382:	fff6079b          	addiw	a5,a2,-1 # fff <_entry-0x7ffff001>
    80001386:	1782                	slli	a5,a5,0x20
    80001388:	9381                	srli	a5,a5,0x20
    8000138a:	fff7c793          	not	a5,a5
    8000138e:	97ba                	add	a5,a5,a4
      *--d = *--s;
    80001390:	177d                	addi	a4,a4,-1
    80001392:	16fd                	addi	a3,a3,-1
    80001394:	00074603          	lbu	a2,0(a4)
    80001398:	00c68023          	sb	a2,0(a3)
    while(n-- > 0)
    8000139c:	fee79ae3          	bne	a5,a4,80001390 <memmove+0x4e>
    800013a0:	b7e9                	j	8000136a <memmove+0x28>

00000000800013a2 <memcpy>:

// memcpy exists to placate GCC.  Use memmove.
void*
memcpy(void *dst, const void *src, uint n)
{
    800013a2:	1141                	addi	sp,sp,-16
    800013a4:	e406                	sd	ra,8(sp)
    800013a6:	e022                	sd	s0,0(sp)
    800013a8:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
    800013aa:	f99ff0ef          	jal	80001342 <memmove>
}
    800013ae:	60a2                	ld	ra,8(sp)
    800013b0:	6402                	ld	s0,0(sp)
    800013b2:	0141                	addi	sp,sp,16
    800013b4:	8082                	ret

00000000800013b6 <strncmp>:

int
strncmp(const char *p, const char *q, uint n)
{
    800013b6:	1141                	addi	sp,sp,-16
    800013b8:	e406                	sd	ra,8(sp)
    800013ba:	e022                	sd	s0,0(sp)
    800013bc:	0800                	addi	s0,sp,16
  while(n > 0 && *p && *p == *q)
    800013be:	ce11                	beqz	a2,800013da <strncmp+0x24>
    800013c0:	00054783          	lbu	a5,0(a0)
    800013c4:	cf89                	beqz	a5,800013de <strncmp+0x28>
    800013c6:	0005c703          	lbu	a4,0(a1)
    800013ca:	00f71a63          	bne	a4,a5,800013de <strncmp+0x28>
    n--, p++, q++;
    800013ce:	367d                	addiw	a2,a2,-1
    800013d0:	0505                	addi	a0,a0,1
    800013d2:	0585                	addi	a1,a1,1
  while(n > 0 && *p && *p == *q)
    800013d4:	f675                	bnez	a2,800013c0 <strncmp+0xa>
  if(n == 0)
    return 0;
    800013d6:	4501                	li	a0,0
    800013d8:	a801                	j	800013e8 <strncmp+0x32>
    800013da:	4501                	li	a0,0
    800013dc:	a031                	j	800013e8 <strncmp+0x32>
  return (uchar)*p - (uchar)*q;
    800013de:	00054503          	lbu	a0,0(a0)
    800013e2:	0005c783          	lbu	a5,0(a1)
    800013e6:	9d1d                	subw	a0,a0,a5
}
    800013e8:	60a2                	ld	ra,8(sp)
    800013ea:	6402                	ld	s0,0(sp)
    800013ec:	0141                	addi	sp,sp,16
    800013ee:	8082                	ret

00000000800013f0 <strncpy>:

char*
strncpy(char *s, const char *t, int n)
{
    800013f0:	1141                	addi	sp,sp,-16
    800013f2:	e406                	sd	ra,8(sp)
    800013f4:	e022                	sd	s0,0(sp)
    800013f6:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while(n-- > 0 && (*s++ = *t++) != 0)
    800013f8:	87aa                	mv	a5,a0
    800013fa:	a011                	j	800013fe <strncpy+0xe>
    800013fc:	8636                	mv	a2,a3
    800013fe:	02c05863          	blez	a2,8000142e <strncpy+0x3e>
    80001402:	fff6069b          	addiw	a3,a2,-1
    80001406:	8836                	mv	a6,a3
    80001408:	0785                	addi	a5,a5,1
    8000140a:	0005c703          	lbu	a4,0(a1)
    8000140e:	fee78fa3          	sb	a4,-1(a5)
    80001412:	0585                	addi	a1,a1,1
    80001414:	f765                	bnez	a4,800013fc <strncpy+0xc>
    ;
  while(n-- > 0)
    80001416:	873e                	mv	a4,a5
    80001418:	01005b63          	blez	a6,8000142e <strncpy+0x3e>
    8000141c:	9fb1                	addw	a5,a5,a2
    8000141e:	37fd                	addiw	a5,a5,-1
    *s++ = 0;
    80001420:	0705                	addi	a4,a4,1
    80001422:	fe070fa3          	sb	zero,-1(a4)
  while(n-- > 0)
    80001426:	40e786bb          	subw	a3,a5,a4
    8000142a:	fed04be3          	bgtz	a3,80001420 <strncpy+0x30>
  return os;
}
    8000142e:	60a2                	ld	ra,8(sp)
    80001430:	6402                	ld	s0,0(sp)
    80001432:	0141                	addi	sp,sp,16
    80001434:	8082                	ret

0000000080001436 <safestrcpy>:

// Like strncpy but guaranteed to NUL-terminate.
char*
safestrcpy(char *s, const char *t, int n)
{
    80001436:	1141                	addi	sp,sp,-16
    80001438:	e406                	sd	ra,8(sp)
    8000143a:	e022                	sd	s0,0(sp)
    8000143c:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  if(n <= 0)
    8000143e:	02c05363          	blez	a2,80001464 <safestrcpy+0x2e>
    80001442:	fff6069b          	addiw	a3,a2,-1
    80001446:	1682                	slli	a3,a3,0x20
    80001448:	9281                	srli	a3,a3,0x20
    8000144a:	96ae                	add	a3,a3,a1
    8000144c:	87aa                	mv	a5,a0
    return os;
  while(--n > 0 && (*s++ = *t++) != 0)
    8000144e:	00d58963          	beq	a1,a3,80001460 <safestrcpy+0x2a>
    80001452:	0585                	addi	a1,a1,1
    80001454:	0785                	addi	a5,a5,1
    80001456:	fff5c703          	lbu	a4,-1(a1)
    8000145a:	fee78fa3          	sb	a4,-1(a5)
    8000145e:	fb65                	bnez	a4,8000144e <safestrcpy+0x18>
    ;
  *s = 0;
    80001460:	00078023          	sb	zero,0(a5)
  return os;
}
    80001464:	60a2                	ld	ra,8(sp)
    80001466:	6402                	ld	s0,0(sp)
    80001468:	0141                	addi	sp,sp,16
    8000146a:	8082                	ret

000000008000146c <strlen>:

int
strlen(const char *s)
{
    8000146c:	1141                	addi	sp,sp,-16
    8000146e:	e406                	sd	ra,8(sp)
    80001470:	e022                	sd	s0,0(sp)
    80001472:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
    80001474:	00054783          	lbu	a5,0(a0)
    80001478:	cf91                	beqz	a5,80001494 <strlen+0x28>
    8000147a:	00150793          	addi	a5,a0,1
    8000147e:	86be                	mv	a3,a5
    80001480:	0785                	addi	a5,a5,1
    80001482:	fff7c703          	lbu	a4,-1(a5)
    80001486:	ff65                	bnez	a4,8000147e <strlen+0x12>
    80001488:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
    8000148c:	60a2                	ld	ra,8(sp)
    8000148e:	6402                	ld	s0,0(sp)
    80001490:	0141                	addi	sp,sp,16
    80001492:	8082                	ret
  for(n = 0; s[n]; n++)
    80001494:	4501                	li	a0,0
    80001496:	bfdd                	j	8000148c <strlen+0x20>

0000000080001498 <test_printf_basic>:
uint64 save_context_start_time = 0;
uint64 save_context_end_time = 0;
uint64 load_context_start_time = 0;
uint64 load_context_end_time = 0;

void test_printf_basic() {
    80001498:	1141                	addi	sp,sp,-16
    8000149a:	e406                	sd	ra,8(sp)
    8000149c:	e022                	sd	s0,0(sp)
    8000149e:	0800                	addi	s0,sp,16
  printf("Testing integer: %d\n", 42);
    800014a0:	02a00593          	li	a1,42
    800014a4:	00007517          	auipc	a0,0x7
    800014a8:	ef450513          	addi	a0,a0,-268 # 80008398 <etext+0x398>
    800014ac:	a70ff0ef          	jal	8000071c <printf>
  printf("Testing negative: %d\n", -123);
    800014b0:	f8500593          	li	a1,-123
    800014b4:	00007517          	auipc	a0,0x7
    800014b8:	efc50513          	addi	a0,a0,-260 # 800083b0 <etext+0x3b0>
    800014bc:	a60ff0ef          	jal	8000071c <printf>
  printf("Testing zero: %d\n", 0);
    800014c0:	4581                	li	a1,0
    800014c2:	00007517          	auipc	a0,0x7
    800014c6:	f0650513          	addi	a0,a0,-250 # 800083c8 <etext+0x3c8>
    800014ca:	a52ff0ef          	jal	8000071c <printf>
  printf("Testing hex: 0x%x\n", 0xABC);
    800014ce:	6585                	lui	a1,0x1
    800014d0:	abc58593          	addi	a1,a1,-1348 # abc <_entry-0x7ffff544>
    800014d4:	00007517          	auipc	a0,0x7
    800014d8:	f0c50513          	addi	a0,a0,-244 # 800083e0 <etext+0x3e0>
    800014dc:	a40ff0ef          	jal	8000071c <printf>
  printf("Testing string: %s\n", "Hello");
    800014e0:	00007597          	auipc	a1,0x7
    800014e4:	f1858593          	addi	a1,a1,-232 # 800083f8 <etext+0x3f8>
    800014e8:	00007517          	auipc	a0,0x7
    800014ec:	f1850513          	addi	a0,a0,-232 # 80008400 <etext+0x400>
    800014f0:	a2cff0ef          	jal	8000071c <printf>
  printf("Testing char: %c\n", 'X');
    800014f4:	05800593          	li	a1,88
    800014f8:	00007517          	auipc	a0,0x7
    800014fc:	f2050513          	addi	a0,a0,-224 # 80008418 <etext+0x418>
    80001500:	a1cff0ef          	jal	8000071c <printf>
  printf("Testing percent: %%\n");
    80001504:	00007517          	auipc	a0,0x7
    80001508:	f2c50513          	addi	a0,a0,-212 # 80008430 <etext+0x430>
    8000150c:	a10ff0ef          	jal	8000071c <printf>
}
    80001510:	60a2                	ld	ra,8(sp)
    80001512:	6402                	ld	s0,0(sp)
    80001514:	0141                	addi	sp,sp,16
    80001516:	8082                	ret

0000000080001518 <test_printf_edge_cases>:
void test_printf_edge_cases() {
    80001518:	1141                	addi	sp,sp,-16
    8000151a:	e406                	sd	ra,8(sp)
    8000151c:	e022                	sd	s0,0(sp)
    8000151e:	0800                	addi	s0,sp,16
  printf("INT_MAX: %d\n", 2147483647);
    80001520:	800005b7          	lui	a1,0x80000
    80001524:	fff5c593          	not	a1,a1
    80001528:	00007517          	auipc	a0,0x7
    8000152c:	f2050513          	addi	a0,a0,-224 # 80008448 <etext+0x448>
    80001530:	9ecff0ef          	jal	8000071c <printf>
  printf("INT_MIN: %d\n", -2147483648);
    80001534:	800005b7          	lui	a1,0x80000
    80001538:	00007517          	auipc	a0,0x7
    8000153c:	f2050513          	addi	a0,a0,-224 # 80008458 <etext+0x458>
    80001540:	9dcff0ef          	jal	8000071c <printf>
  printf("NULL string: %s\n", (char *)0);
    80001544:	4581                	li	a1,0
    80001546:	00007517          	auipc	a0,0x7
    8000154a:	f2250513          	addi	a0,a0,-222 # 80008468 <etext+0x468>
    8000154e:	9ceff0ef          	jal	8000071c <printf>
  printf("Empty string: %s\n", "");
    80001552:	00007597          	auipc	a1,0x7
    80001556:	0ce58593          	addi	a1,a1,206 # 80008620 <etext+0x620>
    8000155a:	00007517          	auipc	a0,0x7
    8000155e:	f2650513          	addi	a0,a0,-218 # 80008480 <etext+0x480>
    80001562:	9baff0ef          	jal	8000071c <printf>
}
    80001566:	60a2                	ld	ra,8(sp)
    80001568:	6402                	ld	s0,0(sp)
    8000156a:	0141                	addi	sp,sp,16
    8000156c:	8082                	ret

000000008000156e <test_clear_line>:
void test_clear_line() {
    8000156e:	1141                	addi	sp,sp,-16
    80001570:	e406                	sd	ra,8(sp)
    80001572:	e022                	sd	s0,0(sp)
    80001574:	0800                	addi	s0,sp,16
  printf("CLEAR_LINE TESTS START:\n");
    80001576:	00007517          	auipc	a0,0x7
    8000157a:	f2250513          	addi	a0,a0,-222 # 80008498 <etext+0x498>
    8000157e:	99eff0ef          	jal	8000071c <printf>
  printf("This line will be cleared.");
    80001582:	00007517          	auipc	a0,0x7
    80001586:	f3650513          	addi	a0,a0,-202 # 800084b8 <etext+0x4b8>
    8000158a:	992ff0ef          	jal	8000071c <printf>
  clear_line();
    8000158e:	d18ff0ef          	jal	80000aa6 <clear_line>
  printf("Line cleared!\n");
    80001592:	00007517          	auipc	a0,0x7
    80001596:	f4650513          	addi	a0,a0,-186 # 800084d8 <etext+0x4d8>
    8000159a:	982ff0ef          	jal	8000071c <printf>
  printf("CLEAR_LINE TESTS END:\n\n");
    8000159e:	00007517          	auipc	a0,0x7
    800015a2:	f4a50513          	addi	a0,a0,-182 # 800084e8 <etext+0x4e8>
    800015a6:	976ff0ef          	jal	8000071c <printf>
}
    800015aa:	60a2                	ld	ra,8(sp)
    800015ac:	6402                	ld	s0,0(sp)
    800015ae:	0141                	addi	sp,sp,16
    800015b0:	8082                	ret

00000000800015b2 <test_printf_color>:
void test_printf_color() {
    800015b2:	1141                	addi	sp,sp,-16
    800015b4:	e406                	sd	ra,8(sp)
    800015b6:	e022                	sd	s0,0(sp)
    800015b8:	0800                	addi	s0,sp,16
  printf("PRINTF_COLOR TESTS START:\n");
    800015ba:	00007517          	auipc	a0,0x7
    800015be:	f4650513          	addi	a0,a0,-186 # 80008500 <etext+0x500>
    800015c2:	95aff0ef          	jal	8000071c <printf>
  printf_color(RED, "This is red text.\n");
    800015c6:	00007597          	auipc	a1,0x7
    800015ca:	f5a58593          	addi	a1,a1,-166 # 80008520 <etext+0x520>
    800015ce:	457d                	li	a0,31
    800015d0:	e82ff0ef          	jal	80000c52 <printf_color>
  printf_color(GREEN, "This is green text.\n");
    800015d4:	00007597          	auipc	a1,0x7
    800015d8:	f6458593          	addi	a1,a1,-156 # 80008538 <etext+0x538>
    800015dc:	02000513          	li	a0,32
    800015e0:	e72ff0ef          	jal	80000c52 <printf_color>
  printf_color(BLUE, "This is blue text.\n");
    800015e4:	00007597          	auipc	a1,0x7
    800015e8:	f6c58593          	addi	a1,a1,-148 # 80008550 <etext+0x550>
    800015ec:	02200513          	li	a0,34
    800015f0:	e62ff0ef          	jal	80000c52 <printf_color>
  printf_color(CYAN, "This is cyan text.\n");
    800015f4:	00007597          	auipc	a1,0x7
    800015f8:	f7458593          	addi	a1,a1,-140 # 80008568 <etext+0x568>
    800015fc:	02400513          	li	a0,36
    80001600:	e52ff0ef          	jal	80000c52 <printf_color>
  printf("PRINTF_COLOR TESTS END\n\n");
    80001604:	00007517          	auipc	a0,0x7
    80001608:	f7c50513          	addi	a0,a0,-132 # 80008580 <etext+0x580>
    8000160c:	910ff0ef          	jal	8000071c <printf>
}
    80001610:	60a2                	ld	ra,8(sp)
    80001612:	6402                	ld	s0,0(sp)
    80001614:	0141                	addi	sp,sp,16
    80001616:	8082                	ret

0000000080001618 <test_clear_screen>:
void test_clear_screen() {
    80001618:	1101                	addi	sp,sp,-32
    8000161a:	ec06                	sd	ra,24(sp)
    8000161c:	e822                	sd	s0,16(sp)
    8000161e:	1000                	addi	s0,sp,32
  printf("CLEAR_SCREEN TESTS START:\n");
    80001620:	00007517          	auipc	a0,0x7
    80001624:	f8050513          	addi	a0,a0,-128 # 800085a0 <etext+0x5a0>
    80001628:	8f4ff0ef          	jal	8000071c <printf>
  printf("This screen will be cleared in seconds...\n");
    8000162c:	00007517          	auipc	a0,0x7
    80001630:	f9450513          	addi	a0,a0,-108 # 800085c0 <etext+0x5c0>
    80001634:	8e8ff0ef          	jal	8000071c <printf>
  // Simulate delay
  for (volatile int i = 0; i < 300000000; i++)
    80001638:	fe042623          	sw	zero,-20(s0)
    8000163c:	fec42703          	lw	a4,-20(s0)
    80001640:	2701                	sext.w	a4,a4
    80001642:	11e1a7b7          	lui	a5,0x11e1a
    80001646:	2ff78793          	addi	a5,a5,767 # 11e1a2ff <_entry-0x6e1e5d01>
    8000164a:	00e7cd63          	blt	a5,a4,80001664 <test_clear_screen+0x4c>
    8000164e:	873e                	mv	a4,a5
    80001650:	fec42783          	lw	a5,-20(s0)
    80001654:	2785                	addiw	a5,a5,1
    80001656:	fef42623          	sw	a5,-20(s0)
    8000165a:	fec42783          	lw	a5,-20(s0)
    8000165e:	2781                	sext.w	a5,a5
    80001660:	fef758e3          	bge	a4,a5,80001650 <test_clear_screen+0x38>
    ;
  clear_screen();
    80001664:	c5eff0ef          	jal	80000ac2 <clear_screen>
  printf("Screen cleared!\n");
    80001668:	00007517          	auipc	a0,0x7
    8000166c:	f8850513          	addi	a0,a0,-120 # 800085f0 <etext+0x5f0>
    80001670:	8acff0ef          	jal	8000071c <printf>
  printf("CLEAR_SCREEN TESTS END\n\n");
    80001674:	00007517          	auipc	a0,0x7
    80001678:	f9450513          	addi	a0,a0,-108 # 80008608 <etext+0x608>
    8000167c:	8a0ff0ef          	jal	8000071c <printf>
}
    80001680:	60e2                	ld	ra,24(sp)
    80001682:	6442                	ld	s0,16(sp)
    80001684:	6105                	addi	sp,sp,32
    80001686:	8082                	ret

0000000080001688 <test_lab1>:

void test_lab1() { uart_puts("Hello OS from Hypnotised\n"); }
    80001688:	1141                	addi	sp,sp,-16
    8000168a:	e406                	sd	ra,8(sp)
    8000168c:	e022                	sd	s0,0(sp)
    8000168e:	0800                	addi	s0,sp,16
    80001690:	00007517          	auipc	a0,0x7
    80001694:	f9850513          	addi	a0,a0,-104 # 80008628 <etext+0x628>
    80001698:	f64ff0ef          	jal	80000dfc <uart_puts>
    8000169c:	60a2                	ld	ra,8(sp)
    8000169e:	6402                	ld	s0,0(sp)
    800016a0:	0141                	addi	sp,sp,16
    800016a2:	8082                	ret

00000000800016a4 <test_lab2>:

void test_lab2() {
    800016a4:	1141                	addi	sp,sp,-16
    800016a6:	e406                	sd	ra,8(sp)
    800016a8:	e022                	sd	s0,0(sp)
    800016aa:	0800                	addi	s0,sp,16
  printf("LAB2 TEST STARTS:\n");
    800016ac:	00007517          	auipc	a0,0x7
    800016b0:	f9c50513          	addi	a0,a0,-100 # 80008648 <etext+0x648>
    800016b4:	868ff0ef          	jal	8000071c <printf>
  test_printf_basic();
    800016b8:	de1ff0ef          	jal	80001498 <test_printf_basic>
  test_printf_edge_cases();
    800016bc:	e5dff0ef          	jal	80001518 <test_printf_edge_cases>
  test_clear_line();
    800016c0:	eafff0ef          	jal	8000156e <test_clear_line>
  test_printf_color();
    800016c4:	eefff0ef          	jal	800015b2 <test_printf_color>
  test_clear_screen();
    800016c8:	f51ff0ef          	jal	80001618 <test_clear_screen>
  printf("LAB2 TEST over:\n\n");
    800016cc:	00007517          	auipc	a0,0x7
    800016d0:	f9450513          	addi	a0,a0,-108 # 80008660 <etext+0x660>
    800016d4:	848ff0ef          	jal	8000071c <printf>
}
    800016d8:	60a2                	ld	ra,8(sp)
    800016da:	6402                	ld	s0,0(sp)
    800016dc:	0141                	addi	sp,sp,16
    800016de:	8082                	ret

00000000800016e0 <test_physical_memory>:

void test_physical_memory(void) {
    800016e0:	1101                	addi	sp,sp,-32
    800016e2:	ec06                	sd	ra,24(sp)
    800016e4:	e822                	sd	s0,16(sp)
    800016e6:	e426                	sd	s1,8(sp)
    800016e8:	e04a                	sd	s2,0(sp)
    800016ea:	1000                	addi	s0,sp,32
  printf_color(RED, "test_physical_memory starts:\n");
    800016ec:	00007597          	auipc	a1,0x7
    800016f0:	f8c58593          	addi	a1,a1,-116 # 80008678 <etext+0x678>
    800016f4:	457d                	li	a0,31
    800016f6:	d5cff0ef          	jal	80000c52 <printf_color>
  void *page1 = kalloc();
    800016fa:	a5bff0ef          	jal	80001154 <kalloc>
    800016fe:	84aa                	mv	s1,a0
  printf("page1 allocated at %p\n", page1);
    80001700:	85aa                	mv	a1,a0
    80001702:	00007517          	auipc	a0,0x7
    80001706:	f9650513          	addi	a0,a0,-106 # 80008698 <etext+0x698>
    8000170a:	812ff0ef          	jal	8000071c <printf>
  void *page2 = kalloc();
    8000170e:	a47ff0ef          	jal	80001154 <kalloc>
    80001712:	892a                	mv	s2,a0
  printf("page2 allocated at %p\n", page2);
    80001714:	85aa                	mv	a1,a0
    80001716:	00007517          	auipc	a0,0x7
    8000171a:	f9a50513          	addi	a0,a0,-102 # 800086b0 <etext+0x6b0>
    8000171e:	ffffe0ef          	jal	8000071c <printf>
  assert(page1 != page2);
    80001722:	07248663          	beq	s1,s2,8000178e <test_physical_memory+0xae>
  printf("page1 != page2\n");
    80001726:	00007517          	auipc	a0,0x7
    8000172a:	fc250513          	addi	a0,a0,-62 # 800086e8 <etext+0x6e8>
    8000172e:	feffe0ef          	jal	8000071c <printf>
  assert(((uint64)page1 & 0xFFF) == 0);
    80001732:	03449793          	slli	a5,s1,0x34
    80001736:	efad                	bnez	a5,800017b0 <test_physical_memory+0xd0>
  printf("page1 is page aligned\n");
    80001738:	00007517          	auipc	a0,0x7
    8000173c:	fe050513          	addi	a0,a0,-32 # 80008718 <etext+0x718>
    80001740:	fddfe0ef          	jal	8000071c <printf>

  *(int *)page1 = 0x12345678;
    80001744:	123457b7          	lui	a5,0x12345
    80001748:	67878793          	addi	a5,a5,1656 # 12345678 <_entry-0x6dcba988>
    8000174c:	c09c                	sw	a5,0(s1)
  assert(*(int *)page1 == 0x12345678);

  kfree(page1);
    8000174e:	8526                	mv	a0,s1
    80001750:	8adff0ef          	jal	80000ffc <kfree>
  void *page3 = kalloc();
    80001754:	a01ff0ef          	jal	80001154 <kalloc>
    80001758:	84aa                	mv	s1,a0
  printf("page3 allocated at %p\n", page3);
    8000175a:	85aa                	mv	a1,a0
    8000175c:	00007517          	auipc	a0,0x7
    80001760:	fd450513          	addi	a0,a0,-44 # 80008730 <etext+0x730>
    80001764:	fb9fe0ef          	jal	8000071c <printf>

  kfree(page2);
    80001768:	854a                	mv	a0,s2
    8000176a:	893ff0ef          	jal	80000ffc <kfree>
  kfree((page3));
    8000176e:	8526                	mv	a0,s1
    80001770:	88dff0ef          	jal	80000ffc <kfree>

  printf_color(RED, "test_physical_memory ends:\n\n");
    80001774:	00007597          	auipc	a1,0x7
    80001778:	fd458593          	addi	a1,a1,-44 # 80008748 <etext+0x748>
    8000177c:	457d                	li	a0,31
    8000177e:	cd4ff0ef          	jal	80000c52 <printf_color>
}
    80001782:	60e2                	ld	ra,24(sp)
    80001784:	6442                	ld	s0,16(sp)
    80001786:	64a2                	ld	s1,8(sp)
    80001788:	6902                	ld	s2,0(sp)
    8000178a:	6105                	addi	sp,sp,32
    8000178c:	8082                	ret
  assert(page1 != page2);
    8000178e:	00008697          	auipc	a3,0x8
    80001792:	26268693          	addi	a3,a3,610 # 800099f0 <__func__.1>
    80001796:	04b00613          	li	a2,75
    8000179a:	00007597          	auipc	a1,0x7
    8000179e:	f2e58593          	addi	a1,a1,-210 # 800086c8 <etext+0x6c8>
    800017a2:	00007517          	auipc	a0,0x7
    800017a6:	f3650513          	addi	a0,a0,-202 # 800086d8 <etext+0x6d8>
    800017aa:	482050ef          	jal	80006c2c <__assert_fail>
    800017ae:	bfa5                	j	80001726 <test_physical_memory+0x46>
  assert(((uint64)page1 & 0xFFF) == 0);
    800017b0:	00008697          	auipc	a3,0x8
    800017b4:	24068693          	addi	a3,a3,576 # 800099f0 <__func__.1>
    800017b8:	04d00613          	li	a2,77
    800017bc:	00007597          	auipc	a1,0x7
    800017c0:	f0c58593          	addi	a1,a1,-244 # 800086c8 <etext+0x6c8>
    800017c4:	00007517          	auipc	a0,0x7
    800017c8:	f3450513          	addi	a0,a0,-204 # 800086f8 <etext+0x6f8>
    800017cc:	460050ef          	jal	80006c2c <__assert_fail>
    800017d0:	b7a5                	j	80001738 <test_physical_memory+0x58>

00000000800017d2 <test_pagetable>:

void test_pagetable(void) {
    800017d2:	1101                	addi	sp,sp,-32
    800017d4:	ec06                	sd	ra,24(sp)
    800017d6:	e822                	sd	s0,16(sp)
    800017d8:	1000                	addi	s0,sp,32
  printf_color(RED, "test_pagetable starts:\n");
    800017da:	00007597          	auipc	a1,0x7
    800017de:	f8e58593          	addi	a1,a1,-114 # 80008768 <etext+0x768>
    800017e2:	457d                	li	a0,31
    800017e4:	c6eff0ef          	jal	80000c52 <printf_color>

  pagetable_t pt = uvmcreate();
    800017e8:	0df000ef          	jal	800020c6 <uvmcreate>

  if (!pt) {
    800017ec:	c551                	beqz	a0,80001878 <test_pagetable+0xa6>
    800017ee:	e426                	sd	s1,8(sp)
    800017f0:	e04a                	sd	s2,0(sp)
    800017f2:	84aa                	mv	s1,a0
    printf("test_pagetable:error to create pagetable\n");
    return;
  }
  uint64 va = 0x1000000;
  uint64 pa = (uint64)kalloc();
    800017f4:	961ff0ef          	jal	80001154 <kalloc>
    800017f8:	86aa                	mv	a3,a0
    800017fa:	892a                	mv	s2,a0
  assert(mappages(pt, va, PGSIZE, pa, PTE_R | PTE_W) == 0);
    800017fc:	4719                	li	a4,6
    800017fe:	6605                	lui	a2,0x1
    80001800:	010005b7          	lui	a1,0x1000
    80001804:	8526                	mv	a0,s1
    80001806:	718000ef          	jal	80001f1e <mappages>
    8000180a:	ed35                	bnez	a0,80001886 <test_pagetable+0xb4>

  pte_t *pte = walk(pt, va, 0);
    8000180c:	4601                	li	a2,0
    8000180e:	010005b7          	lui	a1,0x1000
    80001812:	8526                	mv	a0,s1
    80001814:	636000ef          	jal	80001e4a <walk>
    80001818:	84aa                	mv	s1,a0
  assert(pte != 0 && (*pte & PTE_V));
    8000181a:	c501                	beqz	a0,80001822 <test_pagetable+0x50>
    8000181c:	611c                	ld	a5,0(a0)
    8000181e:	8b85                	andi	a5,a5,1
    80001820:	e38d                	bnez	a5,80001842 <test_pagetable+0x70>
    80001822:	00008697          	auipc	a3,0x8
    80001826:	1e668693          	addi	a3,a3,486 # 80009a08 <__func__.0>
    8000182a:	06b00613          	li	a2,107
    8000182e:	00007597          	auipc	a1,0x7
    80001832:	e9a58593          	addi	a1,a1,-358 # 800086c8 <etext+0x6c8>
    80001836:	00007517          	auipc	a0,0x7
    8000183a:	fb250513          	addi	a0,a0,-78 # 800087e8 <etext+0x7e8>
    8000183e:	3ee050ef          	jal	80006c2c <__assert_fail>
  assert(PTE2PA(*pte) == pa);
    80001842:	609c                	ld	a5,0(s1)
    80001844:	83a9                	srli	a5,a5,0xa
    80001846:	07b2                	slli	a5,a5,0xc
    80001848:	07279063          	bne	a5,s2,800018a8 <test_pagetable+0xd6>

  assert(*pte & PTE_R);
    8000184c:	609c                	ld	a5,0(s1)
    8000184e:	8b89                	andi	a5,a5,2
    80001850:	cfad                	beqz	a5,800018ca <test_pagetable+0xf8>
  assert(*pte & PTE_W);
    80001852:	609c                	ld	a5,0(s1)
    80001854:	8b91                	andi	a5,a5,4
    80001856:	cbd9                	beqz	a5,800018ec <test_pagetable+0x11a>
  assert(!(*pte & PTE_X));
    80001858:	609c                	ld	a5,0(s1)
    8000185a:	8ba1                	andi	a5,a5,8
    8000185c:	ebcd                	bnez	a5,8000190e <test_pagetable+0x13c>

  printf_color(RED, "test_pagetable ends\n\n");
    8000185e:	00007597          	auipc	a1,0x7
    80001862:	ff258593          	addi	a1,a1,-14 # 80008850 <etext+0x850>
    80001866:	457d                	li	a0,31
    80001868:	beaff0ef          	jal	80000c52 <printf_color>
    8000186c:	64a2                	ld	s1,8(sp)
    8000186e:	6902                	ld	s2,0(sp)
}
    80001870:	60e2                	ld	ra,24(sp)
    80001872:	6442                	ld	s0,16(sp)
    80001874:	6105                	addi	sp,sp,32
    80001876:	8082                	ret
    printf("test_pagetable:error to create pagetable\n");
    80001878:	00007517          	auipc	a0,0x7
    8000187c:	f0850513          	addi	a0,a0,-248 # 80008780 <etext+0x780>
    80001880:	e9dfe0ef          	jal	8000071c <printf>
    return;
    80001884:	b7f5                	j	80001870 <test_pagetable+0x9e>
  assert(mappages(pt, va, PGSIZE, pa, PTE_R | PTE_W) == 0);
    80001886:	00008697          	auipc	a3,0x8
    8000188a:	18268693          	addi	a3,a3,386 # 80009a08 <__func__.0>
    8000188e:	06800613          	li	a2,104
    80001892:	00007597          	auipc	a1,0x7
    80001896:	e3658593          	addi	a1,a1,-458 # 800086c8 <etext+0x6c8>
    8000189a:	00007517          	auipc	a0,0x7
    8000189e:	f1650513          	addi	a0,a0,-234 # 800087b0 <etext+0x7b0>
    800018a2:	38a050ef          	jal	80006c2c <__assert_fail>
    800018a6:	b79d                	j	8000180c <test_pagetable+0x3a>
  assert(PTE2PA(*pte) == pa);
    800018a8:	00008697          	auipc	a3,0x8
    800018ac:	16068693          	addi	a3,a3,352 # 80009a08 <__func__.0>
    800018b0:	06c00613          	li	a2,108
    800018b4:	00007597          	auipc	a1,0x7
    800018b8:	e1458593          	addi	a1,a1,-492 # 800086c8 <etext+0x6c8>
    800018bc:	00007517          	auipc	a0,0x7
    800018c0:	f4c50513          	addi	a0,a0,-180 # 80008808 <etext+0x808>
    800018c4:	368050ef          	jal	80006c2c <__assert_fail>
    800018c8:	b751                	j	8000184c <test_pagetable+0x7a>
  assert(*pte & PTE_R);
    800018ca:	00008697          	auipc	a3,0x8
    800018ce:	13e68693          	addi	a3,a3,318 # 80009a08 <__func__.0>
    800018d2:	06e00613          	li	a2,110
    800018d6:	00007597          	auipc	a1,0x7
    800018da:	df258593          	addi	a1,a1,-526 # 800086c8 <etext+0x6c8>
    800018de:	00007517          	auipc	a0,0x7
    800018e2:	f4250513          	addi	a0,a0,-190 # 80008820 <etext+0x820>
    800018e6:	346050ef          	jal	80006c2c <__assert_fail>
    800018ea:	b7a5                	j	80001852 <test_pagetable+0x80>
  assert(*pte & PTE_W);
    800018ec:	00008697          	auipc	a3,0x8
    800018f0:	11c68693          	addi	a3,a3,284 # 80009a08 <__func__.0>
    800018f4:	06f00613          	li	a2,111
    800018f8:	00007597          	auipc	a1,0x7
    800018fc:	dd058593          	addi	a1,a1,-560 # 800086c8 <etext+0x6c8>
    80001900:	00007517          	auipc	a0,0x7
    80001904:	f3050513          	addi	a0,a0,-208 # 80008830 <etext+0x830>
    80001908:	324050ef          	jal	80006c2c <__assert_fail>
    8000190c:	b7b1                	j	80001858 <test_pagetable+0x86>
  assert(!(*pte & PTE_X));
    8000190e:	00008697          	auipc	a3,0x8
    80001912:	0fa68693          	addi	a3,a3,250 # 80009a08 <__func__.0>
    80001916:	07000613          	li	a2,112
    8000191a:	00007597          	auipc	a1,0x7
    8000191e:	dae58593          	addi	a1,a1,-594 # 800086c8 <etext+0x6c8>
    80001922:	00007517          	auipc	a0,0x7
    80001926:	f1e50513          	addi	a0,a0,-226 # 80008840 <etext+0x840>
    8000192a:	302050ef          	jal	80006c2c <__assert_fail>
    8000192e:	bf05                	j	8000185e <test_pagetable+0x8c>

0000000080001930 <test_lab3>:

void test_lab3() {
    80001930:	1141                	addi	sp,sp,-16
    80001932:	e406                	sd	ra,8(sp)
    80001934:	e022                	sd	s0,0(sp)
    80001936:	0800                	addi	s0,sp,16
  printf("LAB3 TEST STARTS:\n");
    80001938:	00007517          	auipc	a0,0x7
    8000193c:	f3050513          	addi	a0,a0,-208 # 80008868 <etext+0x868>
    80001940:	dddfe0ef          	jal	8000071c <printf>
  kinit();
    80001944:	f80ff0ef          	jal	800010c4 <kinit>
  kvminit();
    80001948:	762000ef          	jal	800020aa <kvminit>
  kvminithart();
    8000194c:	4d2000ef          	jal	80001e1e <kvminithart>
  dump_kernel_pagetable();
    80001950:	5cd000ef          	jal	8000271c <dump_kernel_pagetable>
  test_physical_memory();
    80001954:	d8dff0ef          	jal	800016e0 <test_physical_memory>
  test_pagetable();
    80001958:	e7bff0ef          	jal	800017d2 <test_pagetable>
  printf("LAB3 TEST over:\n\n");
    8000195c:	00007517          	auipc	a0,0x7
    80001960:	f2450513          	addi	a0,a0,-220 # 80008880 <etext+0x880>
    80001964:	db9fe0ef          	jal	8000071c <printf>
}
    80001968:	60a2                	ld	ra,8(sp)
    8000196a:	6402                	ld	s0,0(sp)
    8000196c:	0141                	addi	sp,sp,16
    8000196e:	8082                	ret

0000000080001970 <test_timer_interrupt>:

void test_timer_interrupt() {
    80001970:	715d                	addi	sp,sp,-80
    80001972:	e486                	sd	ra,72(sp)
    80001974:	e0a2                	sd	s0,64(sp)
    80001976:	0880                	addi	s0,sp,80
  printf_color(RED, "test_timer_interrupt starts:\n");
    80001978:	00007597          	auipc	a1,0x7
    8000197c:	f2058593          	addi	a1,a1,-224 # 80008898 <etext+0x898>
    80001980:	457d                	li	a0,31
    80001982:	ad0ff0ef          	jal	80000c52 <printf_color>
  asm volatile("csrr %0, time" : "=r" (x) );
    80001986:	c01025f3          	rdtime	a1

  uint64 start_time = r_time();
  printf("Start time: %d\n", start_time);
    8000198a:	00007517          	auipc	a0,0x7
    8000198e:	f2e50513          	addi	a0,a0,-210 # 800088b8 <etext+0x8b8>
    80001992:	d8bfe0ef          	jal	8000071c <printf>
  // int interrupt_count = 0;

  // volatile int *test_flag = &interrupt_count;

  while (ticks < 5) {
    80001996:	00008597          	auipc	a1,0x8
    8000199a:	2025a583          	lw	a1,514(a1) # 80009b98 <ticks>
    8000199e:	4791                	li	a5,4
    800019a0:	08b7e563          	bltu	a5,a1,80001a2a <test_timer_interrupt+0xba>
    800019a4:	fc26                	sd	s1,56(sp)
    800019a6:	f84a                	sd	s2,48(sp)
    800019a8:	f44e                	sd	s3,40(sp)
    800019aa:	f052                	sd	s4,32(sp)
    800019ac:	ec56                	sd	s5,24(sp)
    800019ae:	e85a                	sd	s6,16(sp)
    printf("Waiting for timer interrupts... Current count: %d\n", ticks);
    800019b0:	00007b17          	auipc	s6,0x7
    800019b4:	f18b0b13          	addi	s6,s6,-232 # 800088c8 <etext+0x8c8>
    printf("Current time: %d\n", r_time());
    800019b8:	00007a97          	auipc	s5,0x7
    800019bc:	f48a8a93          	addi	s5,s5,-184 # 80008900 <etext+0x900>
    printf("stimecmp register: %d\n", r_stimecmp());
    800019c0:	00007a17          	auipc	s4,0x7
    800019c4:	f58a0a13          	addi	s4,s4,-168 # 80008918 <etext+0x918>
    // 延时
    for (volatile int i = 0; i < 10000000; i++)
    800019c8:	009894b7          	lui	s1,0x989
    800019cc:	67f48493          	addi	s1,s1,1663 # 98967f <_entry-0x7f676981>
  while (ticks < 5) {
    800019d0:	00008997          	auipc	s3,0x8
    800019d4:	1c898993          	addi	s3,s3,456 # 80009b98 <ticks>
    800019d8:	893e                	mv	s2,a5
    printf("Waiting for timer interrupts... Current count: %d\n", ticks);
    800019da:	855a                	mv	a0,s6
    800019dc:	d41fe0ef          	jal	8000071c <printf>
    800019e0:	c01025f3          	rdtime	a1
    printf("Current time: %d\n", r_time());
    800019e4:	8556                	mv	a0,s5
    800019e6:	d37fe0ef          	jal	8000071c <printf>
  asm volatile("csrr %0, 0x14d" : "=r" (x) );
    800019ea:	14d025f3          	csrr	a1,stimecmp
    printf("stimecmp register: %d\n", r_stimecmp());
    800019ee:	8552                	mv	a0,s4
    800019f0:	d2dfe0ef          	jal	8000071c <printf>
    for (volatile int i = 0; i < 10000000; i++)
    800019f4:	fa042e23          	sw	zero,-68(s0)
    800019f8:	fbc42783          	lw	a5,-68(s0)
    800019fc:	2781                	sext.w	a5,a5
    800019fe:	00f4cc63          	blt	s1,a5,80001a16 <test_timer_interrupt+0xa6>
    80001a02:	fbc42783          	lw	a5,-68(s0)
    80001a06:	2785                	addiw	a5,a5,1
    80001a08:	faf42e23          	sw	a5,-68(s0)
    80001a0c:	fbc42783          	lw	a5,-68(s0)
    80001a10:	2781                	sext.w	a5,a5
    80001a12:	fef4d8e3          	bge	s1,a5,80001a02 <test_timer_interrupt+0x92>
  while (ticks < 5) {
    80001a16:	0009a583          	lw	a1,0(s3)
    80001a1a:	fcb970e3          	bgeu	s2,a1,800019da <test_timer_interrupt+0x6a>
    80001a1e:	74e2                	ld	s1,56(sp)
    80001a20:	7942                	ld	s2,48(sp)
    80001a22:	79a2                	ld	s3,40(sp)
    80001a24:	7a02                	ld	s4,32(sp)
    80001a26:	6ae2                	ld	s5,24(sp)
    80001a28:	6b42                	ld	s6,16(sp)
  asm volatile("csrr %0, time" : "=r" (x) );
    80001a2a:	c01025f3          	rdtime	a1
      ;
  }
  uint64 end_time = r_time();
  printf("End time: %d\n", end_time);
    80001a2e:	00007517          	auipc	a0,0x7
    80001a32:	f0250513          	addi	a0,a0,-254 # 80008930 <etext+0x930>
    80001a36:	ce7fe0ef          	jal	8000071c <printf>

  printf_color(RED, "test_timer_interrupt ends:\n\n");
    80001a3a:	00007597          	auipc	a1,0x7
    80001a3e:	f0658593          	addi	a1,a1,-250 # 80008940 <etext+0x940>
    80001a42:	457d                	li	a0,31
    80001a44:	a0eff0ef          	jal	80000c52 <printf_color>
}
    80001a48:	60a6                	ld	ra,72(sp)
    80001a4a:	6406                	ld	s0,64(sp)
    80001a4c:	6161                	addi	sp,sp,80
    80001a4e:	8082                	ret

0000000080001a50 <test_exception_handling>:

void test_exception_handling() {
    80001a50:	1141                	addi	sp,sp,-16
    80001a52:	e406                	sd	ra,8(sp)
    80001a54:	e022                	sd	s0,0(sp)
    80001a56:	0800                	addi	s0,sp,16
  printf_color(RED, "test_exception_handling starts:\n");
    80001a58:	00007597          	auipc	a1,0x7
    80001a5c:	f0858593          	addi	a1,a1,-248 # 80008960 <etext+0x960>
    80001a60:	457d                	li	a0,31
    80001a62:	9f0ff0ef          	jal	80000c52 <printf_color>
  // 内存访问异常
  // volatile uint64 *invalid_addr = (uint64 *)0xFFFFFFFFFFFF; // 一个无效地址
  // uint64 val = *invalid_addr; // 尝试读该地址，触发 load page fault
  // printf("Read value: %p\n", val);

  printf_color(RED, "test_exception_handling ends:\n\n");
    80001a66:	00007597          	auipc	a1,0x7
    80001a6a:	f2258593          	addi	a1,a1,-222 # 80008988 <etext+0x988>
    80001a6e:	457d                	li	a0,31
    80001a70:	9e2ff0ef          	jal	80000c52 <printf_color>
}
    80001a74:	60a2                	ld	ra,8(sp)
    80001a76:	6402                	ld	s0,0(sp)
    80001a78:	0141                	addi	sp,sp,16
    80001a7a:	8082                	ret

0000000080001a7c <test_interrupt_overhead>:

void test_interrupt_overhead(void) {
    80001a7c:	1141                	addi	sp,sp,-16
    80001a7e:	e406                	sd	ra,8(sp)
    80001a80:	e022                	sd	s0,0(sp)
    80001a82:	0800                	addi	s0,sp,16
  printf_color(RED, "test_interrupt_overhead starts:\n");
    80001a84:	00007597          	auipc	a1,0x7
    80001a88:	f2458593          	addi	a1,a1,-220 # 800089a8 <etext+0x9a8>
    80001a8c:	457d                	li	a0,31
    80001a8e:	9c4ff0ef          	jal	80000c52 <printf_color>
  // 测量中断处理的时间开销
  printf("interrupt consumes: %d\n", interrupt_end_time - interrupt_start_time);
    80001a92:	00008597          	auipc	a1,0x8
    80001a96:	0e65b583          	ld	a1,230(a1) # 80009b78 <interrupt_end_time>
    80001a9a:	00008797          	auipc	a5,0x8
    80001a9e:	0e67b783          	ld	a5,230(a5) # 80009b80 <interrupt_start_time>
    80001aa2:	8d9d                	sub	a1,a1,a5
    80001aa4:	00007517          	auipc	a0,0x7
    80001aa8:	f2c50513          	addi	a0,a0,-212 # 800089d0 <etext+0x9d0>
    80001aac:	c71fe0ef          	jal	8000071c <printf>
  // 测量上下文切换的成本
  printf("save context consumes: %d\n",
    80001ab0:	00008597          	auipc	a1,0x8
    80001ab4:	0b85b583          	ld	a1,184(a1) # 80009b68 <save_context_end_time>
    80001ab8:	00008797          	auipc	a5,0x8
    80001abc:	0b87b783          	ld	a5,184(a5) # 80009b70 <save_context_start_time>
    80001ac0:	8d9d                	sub	a1,a1,a5
    80001ac2:	00007517          	auipc	a0,0x7
    80001ac6:	f2650513          	addi	a0,a0,-218 # 800089e8 <etext+0x9e8>
    80001aca:	c53fe0ef          	jal	8000071c <printf>
         save_context_end_time - save_context_start_time);
  printf("load context consumes: %d\n",
    80001ace:	00008597          	auipc	a1,0x8
    80001ad2:	08a5b583          	ld	a1,138(a1) # 80009b58 <load_context_end_time>
    80001ad6:	00008797          	auipc	a5,0x8
    80001ada:	08a7b783          	ld	a5,138(a5) # 80009b60 <load_context_start_time>
    80001ade:	8d9d                	sub	a1,a1,a5
    80001ae0:	00007517          	auipc	a0,0x7
    80001ae4:	f2850513          	addi	a0,a0,-216 # 80008a08 <etext+0xa08>
    80001ae8:	c35fe0ef          	jal	8000071c <printf>
         load_context_end_time - load_context_start_time);
  // 分析中断频率对系统性能的影响
  printf_color(RED, "test_interrupt_overhead ends:\n\n");
    80001aec:	00007597          	auipc	a1,0x7
    80001af0:	f3c58593          	addi	a1,a1,-196 # 80008a28 <etext+0xa28>
    80001af4:	457d                	li	a0,31
    80001af6:	95cff0ef          	jal	80000c52 <printf_color>
}
    80001afa:	60a2                	ld	ra,8(sp)
    80001afc:	6402                	ld	s0,0(sp)
    80001afe:	0141                	addi	sp,sp,16
    80001b00:	8082                	ret

0000000080001b02 <test_lab4>:

void test_lab4() {
    80001b02:	1141                	addi	sp,sp,-16
    80001b04:	e406                	sd	ra,8(sp)
    80001b06:	e022                	sd	s0,0(sp)
    80001b08:	0800                	addi	s0,sp,16
  printf_color(RED, "LAB4 TEST STARTS:\n");
    80001b0a:	00007597          	auipc	a1,0x7
    80001b0e:	f3e58593          	addi	a1,a1,-194 # 80008a48 <etext+0xa48>
    80001b12:	457d                	li	a0,31
    80001b14:	93eff0ef          	jal	80000c52 <printf_color>
  test_timer_interrupt();
    80001b18:	e59ff0ef          	jal	80001970 <test_timer_interrupt>
  test_exception_handling();
    80001b1c:	f35ff0ef          	jal	80001a50 <test_exception_handling>
  test_interrupt_overhead();
    80001b20:	f5dff0ef          	jal	80001a7c <test_interrupt_overhead>
  printf_color(RED, "LAB4 TEST over:\n\n");
    80001b24:	00007597          	auipc	a1,0x7
    80001b28:	f3c58593          	addi	a1,a1,-196 # 80008a60 <etext+0xa60>
    80001b2c:	457d                	li	a0,31
    80001b2e:	924ff0ef          	jal	80000c52 <printf_color>
}
    80001b32:	60a2                	ld	ra,8(sp)
    80001b34:	6402                	ld	s0,0(sp)
    80001b36:	0141                	addi	sp,sp,16
    80001b38:	8082                	ret

0000000080001b3a <cpu_intensive_task>:
//   }

//   printf_color(YELLOW, "test_process_creation test finish\n");
// }

void cpu_intensive_task() {
    80001b3a:	1141                	addi	sp,sp,-16
    80001b3c:	e406                	sd	ra,8(sp)
    80001b3e:	e022                	sd	s0,0(sp)
    80001b40:	0800                	addi	s0,sp,16
  printf("start executing...\n");
    80001b42:	00007517          	auipc	a0,0x7
    80001b46:	f3650513          	addi	a0,a0,-202 # 80008a78 <etext+0xa78>
    80001b4a:	bd3fe0ef          	jal	8000071c <printf>
    80001b4e:	67e1                	lui	a5,0x18
    80001b50:	6a078793          	addi	a5,a5,1696 # 186a0 <_entry-0x7ffe7960>
  int whatever = 0;
  for (int i = 0; i < 100000; i++) {
    80001b54:	37fd                	addiw	a5,a5,-1
    80001b56:	fffd                	bnez	a5,80001b54 <cpu_intensive_task+0x1a>
    int whatver = 2 * i - i;
  }
  printf("complete task: outcome is %d\n", whatever);
    80001b58:	4581                	li	a1,0
    80001b5a:	00007517          	auipc	a0,0x7
    80001b5e:	f3650513          	addi	a0,a0,-202 # 80008a90 <etext+0xa90>
    80001b62:	bbbfe0ef          	jal	8000071c <printf>
}
    80001b66:	60a2                	ld	ra,8(sp)
    80001b68:	6402                	ld	s0,0(sp)
    80001b6a:	0141                	addi	sp,sp,16
    80001b6c:	8082                	ret

0000000080001b6e <shared_buffer_init>:
  struct spinlock lk;
};

struct shared_buffer sbuf;

void shared_buffer_init() {
    80001b6e:	1141                	addi	sp,sp,-16
    80001b70:	e406                	sd	ra,8(sp)
    80001b72:	e022                	sd	s0,0(sp)
    80001b74:	0800                	addi	s0,sp,16
  initlock(&sbuf.lk, "shared_buffer");
    80001b76:	00007597          	auipc	a1,0x7
    80001b7a:	f3a58593          	addi	a1,a1,-198 # 80008ab0 <etext+0xab0>
    80001b7e:	00009517          	auipc	a0,0x9
    80001b82:	14a50513          	addi	a0,a0,330 # 8000acc8 <sbuf+0x40>
    80001b86:	e96ff0ef          	jal	8000121c <initlock>
  acquire(&sbuf.lk);
    80001b8a:	00009517          	auipc	a0,0x9
    80001b8e:	13e50513          	addi	a0,a0,318 # 8000acc8 <sbuf+0x40>
    80001b92:	ed0ff0ef          	jal	80001262 <acquire>
  for (int i = 0; i < 16; i++) {
    80001b96:	00009797          	auipc	a5,0x9
    80001b9a:	0f278793          	addi	a5,a5,242 # 8000ac88 <sbuf>
    80001b9e:	00009717          	auipc	a4,0x9
    80001ba2:	12a70713          	addi	a4,a4,298 # 8000acc8 <sbuf+0x40>
    sbuf.buf[i] = 0;
    80001ba6:	0007a023          	sw	zero,0(a5)
  for (int i = 0; i < 16; i++) {
    80001baa:	0791                	addi	a5,a5,4
    80001bac:	fee79de3          	bne	a5,a4,80001ba6 <shared_buffer_init+0x38>
  }
  release(&sbuf.lk);
    80001bb0:	00009517          	auipc	a0,0x9
    80001bb4:	11850513          	addi	a0,a0,280 # 8000acc8 <sbuf+0x40>
    80001bb8:	eeeff0ef          	jal	800012a6 <release>
}
    80001bbc:	60a2                	ld	ra,8(sp)
    80001bbe:	6402                	ld	s0,0(sp)
    80001bc0:	0141                	addi	sp,sp,16
    80001bc2:	8082                	ret

0000000080001bc4 <shared_buffer_put>:

void shared_buffer_put(int num, int index) {
    80001bc4:	1101                	addi	sp,sp,-32
    80001bc6:	ec06                	sd	ra,24(sp)
    80001bc8:	e822                	sd	s0,16(sp)
    80001bca:	e426                	sd	s1,8(sp)
    80001bcc:	e04a                	sd	s2,0(sp)
    80001bce:	1000                	addi	s0,sp,32
    80001bd0:	892a                	mv	s2,a0
    80001bd2:	84ae                	mv	s1,a1
  acquire(&sbuf.lk);
    80001bd4:	00009517          	auipc	a0,0x9
    80001bd8:	0f450513          	addi	a0,a0,244 # 8000acc8 <sbuf+0x40>
    80001bdc:	e86ff0ef          	jal	80001262 <acquire>
  sbuf.buf[index] = num;
    80001be0:	00249593          	slli	a1,s1,0x2
    80001be4:	00009797          	auipc	a5,0x9
    80001be8:	0a478793          	addi	a5,a5,164 # 8000ac88 <sbuf>
    80001bec:	97ae                	add	a5,a5,a1
    80001bee:	0127a023          	sw	s2,0(a5)
  release(&sbuf.lk);
    80001bf2:	00009517          	auipc	a0,0x9
    80001bf6:	0d650513          	addi	a0,a0,214 # 8000acc8 <sbuf+0x40>
    80001bfa:	eacff0ef          	jal	800012a6 <release>
}
    80001bfe:	60e2                	ld	ra,24(sp)
    80001c00:	6442                	ld	s0,16(sp)
    80001c02:	64a2                	ld	s1,8(sp)
    80001c04:	6902                	ld	s2,0(sp)
    80001c06:	6105                	addi	sp,sp,32
    80001c08:	8082                	ret

0000000080001c0a <shared_buffer_get>:
int shared_buffer_get(int index) {
    80001c0a:	1101                	addi	sp,sp,-32
    80001c0c:	ec06                	sd	ra,24(sp)
    80001c0e:	e822                	sd	s0,16(sp)
    80001c10:	e426                	sd	s1,8(sp)
    80001c12:	1000                	addi	s0,sp,32
    80001c14:	84aa                	mv	s1,a0
  int result;
  acquire(&sbuf.lk);
    80001c16:	00009517          	auipc	a0,0x9
    80001c1a:	0b250513          	addi	a0,a0,178 # 8000acc8 <sbuf+0x40>
    80001c1e:	e44ff0ef          	jal	80001262 <acquire>
  result = sbuf.buf[index];
    80001c22:	00249513          	slli	a0,s1,0x2
    80001c26:	00009797          	auipc	a5,0x9
    80001c2a:	06278793          	addi	a5,a5,98 # 8000ac88 <sbuf>
    80001c2e:	97aa                	add	a5,a5,a0
    80001c30:	439c                	lw	a5,0(a5)
    80001c32:	84be                	mv	s1,a5
  release(&sbuf.lk);
    80001c34:	00009517          	auipc	a0,0x9
    80001c38:	09450513          	addi	a0,a0,148 # 8000acc8 <sbuf+0x40>
    80001c3c:	e6aff0ef          	jal	800012a6 <release>
  return result;
}
    80001c40:	8526                	mv	a0,s1
    80001c42:	60e2                	ld	ra,24(sp)
    80001c44:	6442                	ld	s0,16(sp)
    80001c46:	64a2                	ld	s1,8(sp)
    80001c48:	6105                	addi	sp,sp,32
    80001c4a:	8082                	ret

0000000080001c4c <producer_task>:

void producer_task() {
    80001c4c:	7179                	addi	sp,sp,-48
    80001c4e:	f406                	sd	ra,40(sp)
    80001c50:	f022                	sd	s0,32(sp)
    80001c52:	ec26                	sd	s1,24(sp)
    80001c54:	e84a                	sd	s2,16(sp)
    80001c56:	e44e                	sd	s3,8(sp)
    80001c58:	1800                	addi	s0,sp,48
  for (int i = 0; i < 16; i++) {
    80001c5a:	4481                	li	s1,0
    shared_buffer_put(i, i);
    printf("put num %d at position %d\n", i, i);
    80001c5c:	00007997          	auipc	s3,0x7
    80001c60:	e6498993          	addi	s3,s3,-412 # 80008ac0 <etext+0xac0>
  for (int i = 0; i < 16; i++) {
    80001c64:	4941                	li	s2,16
    shared_buffer_put(i, i);
    80001c66:	85a6                	mv	a1,s1
    80001c68:	8526                	mv	a0,s1
    80001c6a:	f5bff0ef          	jal	80001bc4 <shared_buffer_put>
    printf("put num %d at position %d\n", i, i);
    80001c6e:	8626                	mv	a2,s1
    80001c70:	85a6                	mv	a1,s1
    80001c72:	854e                	mv	a0,s3
    80001c74:	aa9fe0ef          	jal	8000071c <printf>
  for (int i = 0; i < 16; i++) {
    80001c78:	2485                	addiw	s1,s1,1
    80001c7a:	ff2496e3          	bne	s1,s2,80001c66 <producer_task+0x1a>
  }
}
    80001c7e:	70a2                	ld	ra,40(sp)
    80001c80:	7402                	ld	s0,32(sp)
    80001c82:	64e2                	ld	s1,24(sp)
    80001c84:	6942                	ld	s2,16(sp)
    80001c86:	69a2                	ld	s3,8(sp)
    80001c88:	6145                	addi	sp,sp,48
    80001c8a:	8082                	ret

0000000080001c8c <consumer_task>:
void consumer_task() {
    80001c8c:	7179                	addi	sp,sp,-48
    80001c8e:	f406                	sd	ra,40(sp)
    80001c90:	f022                	sd	s0,32(sp)
    80001c92:	ec26                	sd	s1,24(sp)
    80001c94:	e84a                	sd	s2,16(sp)
    80001c96:	e44e                	sd	s3,8(sp)
    80001c98:	1800                	addi	s0,sp,48
  for (int i = 0; i < 16; i++) {
    80001c9a:	4481                	li	s1,0
    shared_buffer_get(i);
    printf("get num %d at position %d\n", shared_buffer_get(i), i);
    80001c9c:	00007997          	auipc	s3,0x7
    80001ca0:	e4498993          	addi	s3,s3,-444 # 80008ae0 <etext+0xae0>
  for (int i = 0; i < 16; i++) {
    80001ca4:	4941                	li	s2,16
    shared_buffer_get(i);
    80001ca6:	8526                	mv	a0,s1
    80001ca8:	f63ff0ef          	jal	80001c0a <shared_buffer_get>
    printf("get num %d at position %d\n", shared_buffer_get(i), i);
    80001cac:	8526                	mv	a0,s1
    80001cae:	f5dff0ef          	jal	80001c0a <shared_buffer_get>
    80001cb2:	85aa                	mv	a1,a0
    80001cb4:	8626                	mv	a2,s1
    80001cb6:	854e                	mv	a0,s3
    80001cb8:	a65fe0ef          	jal	8000071c <printf>
  for (int i = 0; i < 16; i++) {
    80001cbc:	2485                	addiw	s1,s1,1
    80001cbe:	ff2494e3          	bne	s1,s2,80001ca6 <consumer_task+0x1a>
  }
}
    80001cc2:	70a2                	ld	ra,40(sp)
    80001cc4:	7402                	ld	s0,32(sp)
    80001cc6:	64e2                	ld	s1,24(sp)
    80001cc8:	6942                	ld	s2,16(sp)
    80001cca:	69a2                	ld	s3,8(sp)
    80001ccc:	6145                	addi	sp,sp,48
    80001cce:	8082                	ret

0000000080001cd0 <test_synchronization>:

void test_synchronization(void) {
    80001cd0:	1141                	addi	sp,sp,-16
    80001cd2:	e406                	sd	ra,8(sp)
    80001cd4:	e022                	sd	s0,0(sp)
    80001cd6:	0800                	addi	s0,sp,16
  printf_color(YELLOW, "test_synchronization test begin\n");
    80001cd8:	00007597          	auipc	a1,0x7
    80001cdc:	e2858593          	addi	a1,a1,-472 # 80008b00 <etext+0xb00>
    80001ce0:	02100513          	li	a0,33
    80001ce4:	f6ffe0ef          	jal	80000c52 <printf_color>


  // TODO: wait process to finish

  printf_color(YELLOW, "test_synchronization test end\n");
    80001ce8:	00007597          	auipc	a1,0x7
    80001cec:	e4058593          	addi	a1,a1,-448 # 80008b28 <etext+0xb28>
    80001cf0:	02100513          	li	a0,33
    80001cf4:	f5ffe0ef          	jal	80000c52 <printf_color>
}
    80001cf8:	60a2                	ld	ra,8(sp)
    80001cfa:	6402                	ld	s0,0(sp)
    80001cfc:	0141                	addi	sp,sp,16
    80001cfe:	8082                	ret

0000000080001d00 <debug_proc_table>:

void debug_proc_table(void) {
    80001d00:	7179                	addi	sp,sp,-48
    80001d02:	f406                	sd	ra,40(sp)
    80001d04:	f022                	sd	s0,32(sp)
    80001d06:	ec26                	sd	s1,24(sp)
    80001d08:	e84a                	sd	s2,16(sp)
    80001d0a:	e44e                	sd	s3,8(sp)
    80001d0c:	1800                	addi	s0,sp,48
  printf("=== Process Table ===\n");
    80001d0e:	00007517          	auipc	a0,0x7
    80001d12:	e3a50513          	addi	a0,a0,-454 # 80008b48 <etext+0xb48>
    80001d16:	a07fe0ef          	jal	8000071c <printf>
  for (int i = 0; i < NPROC; i++) {
    80001d1a:	00009497          	auipc	s1,0x9
    80001d1e:	54e48493          	addi	s1,s1,1358 # 8000b268 <proc+0x158>
    80001d22:	0000a917          	auipc	s2,0xa
    80001d26:	08690913          	addi	s2,s2,134 # 8000bda8 <bcache+0x158>
    struct proc *p = &proc[i];
    if (p->state != UNUSED) {
      printf("PID:%d State:%d Name:%s\n", p->pid, p->state, p->name);
    80001d2a:	00007997          	auipc	s3,0x7
    80001d2e:	e3698993          	addi	s3,s3,-458 # 80008b60 <etext+0xb60>
    80001d32:	a029                	j	80001d3c <debug_proc_table+0x3c>
  for (int i = 0; i < NPROC; i++) {
    80001d34:	16848493          	addi	s1,s1,360
    80001d38:	01248c63          	beq	s1,s2,80001d50 <debug_proc_table+0x50>
    if (p->state != UNUSED) {
    80001d3c:	ec04a603          	lw	a2,-320(s1)
    80001d40:	da75                	beqz	a2,80001d34 <debug_proc_table+0x34>
      printf("PID:%d State:%d Name:%s\n", p->pid, p->state, p->name);
    80001d42:	86a6                	mv	a3,s1
    80001d44:	ed84a583          	lw	a1,-296(s1)
    80001d48:	854e                	mv	a0,s3
    80001d4a:	9d3fe0ef          	jal	8000071c <printf>
    80001d4e:	b7dd                	j	80001d34 <debug_proc_table+0x34>
    }
  }
}
    80001d50:	70a2                	ld	ra,40(sp)
    80001d52:	7402                	ld	s0,32(sp)
    80001d54:	64e2                	ld	s1,24(sp)
    80001d56:	6942                	ld	s2,16(sp)
    80001d58:	69a2                	ld	s3,8(sp)
    80001d5a:	6145                	addi	sp,sp,48
    80001d5c:	8082                	ret

0000000080001d5e <test_lab5>:

void test_lab5() {
    80001d5e:	1141                	addi	sp,sp,-16
    80001d60:	e406                	sd	ra,8(sp)
    80001d62:	e022                	sd	s0,0(sp)
    80001d64:	0800                	addi	s0,sp,16
  printf_color(RED, "LAB5 TEST STARTS:\n");
    80001d66:	00007597          	auipc	a1,0x7
    80001d6a:	e1a58593          	addi	a1,a1,-486 # 80008b80 <etext+0xb80>
    80001d6e:	457d                	li	a0,31
    80001d70:	ee3fe0ef          	jal	80000c52 <printf_color>
//  test_process_creation();
  printf_color(RED, "LAB5 TEST ENDS:\n");
    80001d74:	00007597          	auipc	a1,0x7
    80001d78:	e2458593          	addi	a1,a1,-476 # 80008b98 <etext+0xb98>
    80001d7c:	457d                	li	a0,31
    80001d7e:	ed5fe0ef          	jal	80000c52 <printf_color>
}
    80001d82:	60a2                	ld	ra,8(sp)
    80001d84:	6402                	ld	s0,0(sp)
    80001d86:	0141                	addi	sp,sp,16
    80001d88:	8082                	ret

0000000080001d8a <test_lab7>:
  //}

  //printf("Concurrent access test completed");
//}

void test_lab7() {}
    80001d8a:	1141                	addi	sp,sp,-16
    80001d8c:	e406                	sd	ra,8(sp)
    80001d8e:	e022                	sd	s0,0(sp)
    80001d90:	0800                	addi	s0,sp,16
    80001d92:	60a2                	ld	ra,8(sp)
    80001d94:	6402                	ld	s0,0(sp)
    80001d96:	0141                	addi	sp,sp,16
    80001d98:	8082                	ret

0000000080001d9a <main>:

void main() {
    80001d9a:	1141                	addi	sp,sp,-16
    80001d9c:	e406                	sd	ra,8(sp)
    80001d9e:	e022                	sd	s0,0(sp)
    80001da0:	0800                	addi	s0,sp,16
  printf("\n");
    80001da2:	00007517          	auipc	a0,0x7
    80001da6:	8ce50513          	addi	a0,a0,-1842 # 80008670 <etext+0x670>
    80001daa:	973fe0ef          	jal	8000071c <printf>
  printf_color(CYAN, "xv6 kernel is booting~~~\n");
    80001dae:	00007597          	auipc	a1,0x7
    80001db2:	e0258593          	addi	a1,a1,-510 # 80008bb0 <etext+0xbb0>
    80001db6:	02400513          	li	a0,36
    80001dba:	e99fe0ef          	jal	80000c52 <printf_color>
  printf("\n");
    80001dbe:	00007517          	auipc	a0,0x7
    80001dc2:	8b250513          	addi	a0,a0,-1870 # 80008670 <etext+0x670>
    80001dc6:	957fe0ef          	jal	8000071c <printf>

  consoleinit();
    80001dca:	879fe0ef          	jal	80000642 <consoleinit>
  printfinit();
    80001dce:	cb5fe0ef          	jal	80000a82 <printfinit>

  // virtual memory
  kinit();
    80001dd2:	af2ff0ef          	jal	800010c4 <kinit>
  kvminit();
    80001dd6:	2d4000ef          	jal	800020aa <kvminit>
  kvminithart();
    80001dda:	044000ef          	jal	80001e1e <kvminithart>

  // proc
  procinit();
    80001dde:	197000ef          	jal	80002774 <procinit>

  // trap
  trapinithart();
    80001de2:	61a010ef          	jal	800033fc <trapinithart>

  plicinit();
    80001de6:	0c9040ef          	jal	800066ae <plicinit>
  plicinithart();
    80001dea:	0eb040ef          	jal	800066d4 <plicinithart>

  // file system
  binit();
    80001dee:	4c1010ef          	jal	80003aae <binit>
  iinit();
    80001df2:	212020ef          	jal	80004004 <iinit>
  fileinit();
    80001df6:	1f2030ef          	jal	80004fe8 <fileinit>
  virtio_disk_init();
    80001dfa:	1ad040ef          	jal	800067a6 <virtio_disk_init>
  userinit();
    80001dfe:	5cf000ef          	jal	80002bcc <userinit>

  // 其实多核才需要这条命令
  __sync_synchronize();
    80001e02:	0330000f          	fence	rw,rw

  test_lab1();
    80001e06:	883ff0ef          	jal	80001688 <test_lab1>
  test_lab2();
    80001e0a:	89bff0ef          	jal	800016a4 <test_lab2>
  test_lab3();
    80001e0e:	b23ff0ef          	jal	80001930 <test_lab3>
  test_lab4();
    80001e12:	cf1ff0ef          	jal	80001b02 <test_lab4>


  //scheduler();
    80001e16:	60a2                	ld	ra,8(sp)
    80001e18:	6402                	ld	s0,0(sp)
    80001e1a:	0141                	addi	sp,sp,16
    80001e1c:	8082                	ret

0000000080001e1e <kvminithart>:

// Switch the current CPU's h/w page table register to
// the kernel's page table, and enable paging.
void
kvminithart()
{
    80001e1e:	1141                	addi	sp,sp,-16
    80001e20:	e406                	sd	ra,8(sp)
    80001e22:	e022                	sd	s0,0(sp)
    80001e24:	0800                	addi	s0,sp,16
// flush the TLB.
static inline void
sfence_vma()
{
  // the zero, zero means flush all TLB entries.
  asm volatile("sfence.vma zero, zero");
    80001e26:	12000073          	sfence.vma
  // wait for any previous writes to the page table memory to finish.
  sfence_vma();

  w_satp(MAKE_SATP(kernel_pagetable));
    80001e2a:	00008797          	auipc	a5,0x8
    80001e2e:	d5e7b783          	ld	a5,-674(a5) # 80009b88 <kernel_pagetable>
    80001e32:	83b1                	srli	a5,a5,0xc
    80001e34:	577d                	li	a4,-1
    80001e36:	177e                	slli	a4,a4,0x3f
    80001e38:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r" (x));
    80001e3a:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma zero, zero");
    80001e3e:	12000073          	sfence.vma

  // flush stale entries from the TLB.
  sfence_vma();
}
    80001e42:	60a2                	ld	ra,8(sp)
    80001e44:	6402                	ld	s0,0(sp)
    80001e46:	0141                	addi	sp,sp,16
    80001e48:	8082                	ret

0000000080001e4a <walk>:
//   21..29 -- 9 bits of level-1 index.
//   12..20 -- 9 bits of level-0 index.
//    0..11 -- 12 bits of byte offset within the page.
pte_t *
walk(pagetable_t pagetable, uint64 va, int alloc)
{
    80001e4a:	7139                	addi	sp,sp,-64
    80001e4c:	fc06                	sd	ra,56(sp)
    80001e4e:	f822                	sd	s0,48(sp)
    80001e50:	f426                	sd	s1,40(sp)
    80001e52:	f04a                	sd	s2,32(sp)
    80001e54:	ec4e                	sd	s3,24(sp)
    80001e56:	e852                	sd	s4,16(sp)
    80001e58:	e456                	sd	s5,8(sp)
    80001e5a:	e05a                	sd	s6,0(sp)
    80001e5c:	0080                	addi	s0,sp,64
    80001e5e:	84aa                	mv	s1,a0
    80001e60:	89ae                	mv	s3,a1
    80001e62:	8b32                	mv	s6,a2
  if(va >= MAXVA)
    80001e64:	57fd                	li	a5,-1
    80001e66:	83e9                	srli	a5,a5,0x1a
    80001e68:	4a79                	li	s4,30
    panic("walk");

  for(int level = 2; level > 0; level--) {
    80001e6a:	4ab1                	li	s5,12
  if(va >= MAXVA)
    80001e6c:	04b7e263          	bltu	a5,a1,80001eb0 <walk+0x66>
    pte_t *pte = &pagetable[PX(level, va)];
    80001e70:	0149d933          	srl	s2,s3,s4
    80001e74:	1ff97913          	andi	s2,s2,511
    80001e78:	090e                	slli	s2,s2,0x3
    80001e7a:	9926                	add	s2,s2,s1
    if(*pte & PTE_V) {
    80001e7c:	00093483          	ld	s1,0(s2)
    80001e80:	0014f793          	andi	a5,s1,1
    80001e84:	cf85                	beqz	a5,80001ebc <walk+0x72>
      pagetable = (pagetable_t)PTE2PA(*pte);
    80001e86:	80a9                	srli	s1,s1,0xa
    80001e88:	04b2                	slli	s1,s1,0xc
  for(int level = 2; level > 0; level--) {
    80001e8a:	3a5d                	addiw	s4,s4,-9
    80001e8c:	ff5a12e3          	bne	s4,s5,80001e70 <walk+0x26>
        return 0;
      memset(pagetable, 0, PGSIZE);
      *pte = PA2PTE(pagetable) | PTE_V;
    }
  }
  return &pagetable[PX(0, va)];
    80001e90:	00c9d513          	srli	a0,s3,0xc
    80001e94:	1ff57513          	andi	a0,a0,511
    80001e98:	050e                	slli	a0,a0,0x3
    80001e9a:	9526                	add	a0,a0,s1
}
    80001e9c:	70e2                	ld	ra,56(sp)
    80001e9e:	7442                	ld	s0,48(sp)
    80001ea0:	74a2                	ld	s1,40(sp)
    80001ea2:	7902                	ld	s2,32(sp)
    80001ea4:	69e2                	ld	s3,24(sp)
    80001ea6:	6a42                	ld	s4,16(sp)
    80001ea8:	6aa2                	ld	s5,8(sp)
    80001eaa:	6b02                	ld	s6,0(sp)
    80001eac:	6121                	addi	sp,sp,64
    80001eae:	8082                	ret
    panic("walk");
    80001eb0:	00007517          	auipc	a0,0x7
    80001eb4:	d2050513          	addi	a0,a0,-736 # 80008bd0 <etext+0xbd0>
    80001eb8:	b8ffe0ef          	jal	80000a46 <panic>
      if(!alloc || (pagetable = (pde_t*)kalloc()) == 0)
    80001ebc:	020b0263          	beqz	s6,80001ee0 <walk+0x96>
    80001ec0:	a94ff0ef          	jal	80001154 <kalloc>
    80001ec4:	84aa                	mv	s1,a0
    80001ec6:	d979                	beqz	a0,80001e9c <walk+0x52>
      memset(pagetable, 0, PGSIZE);
    80001ec8:	6605                	lui	a2,0x1
    80001eca:	4581                	li	a1,0
    80001ecc:	c16ff0ef          	jal	800012e2 <memset>
      *pte = PA2PTE(pagetable) | PTE_V;
    80001ed0:	00c4d793          	srli	a5,s1,0xc
    80001ed4:	07aa                	slli	a5,a5,0xa
    80001ed6:	0017e793          	ori	a5,a5,1
    80001eda:	00f93023          	sd	a5,0(s2)
    80001ede:	b775                	j	80001e8a <walk+0x40>
        return 0;
    80001ee0:	4501                	li	a0,0
    80001ee2:	bf6d                	j	80001e9c <walk+0x52>

0000000080001ee4 <walkaddr>:
walkaddr(pagetable_t pagetable, uint64 va)
{
  pte_t *pte;
  uint64 pa;

  if(va >= MAXVA)
    80001ee4:	57fd                	li	a5,-1
    80001ee6:	83e9                	srli	a5,a5,0x1a
    80001ee8:	00b7f463          	bgeu	a5,a1,80001ef0 <walkaddr+0xc>
    return 0;
    80001eec:	4501                	li	a0,0
    return 0;
  if((*pte & PTE_U) == 0)
    return 0;
  pa = PTE2PA(*pte);
  return pa;
}
    80001eee:	8082                	ret
{
    80001ef0:	1141                	addi	sp,sp,-16
    80001ef2:	e406                	sd	ra,8(sp)
    80001ef4:	e022                	sd	s0,0(sp)
    80001ef6:	0800                	addi	s0,sp,16
  pte = walk(pagetable, va, 0);
    80001ef8:	4601                	li	a2,0
    80001efa:	f51ff0ef          	jal	80001e4a <walk>
  if(pte == 0)
    80001efe:	c901                	beqz	a0,80001f0e <walkaddr+0x2a>
  if((*pte & PTE_V) == 0)
    80001f00:	611c                	ld	a5,0(a0)
  if((*pte & PTE_U) == 0)
    80001f02:	0117f693          	andi	a3,a5,17
    80001f06:	4745                	li	a4,17
    return 0;
    80001f08:	4501                	li	a0,0
  if((*pte & PTE_U) == 0)
    80001f0a:	00e68663          	beq	a3,a4,80001f16 <walkaddr+0x32>
}
    80001f0e:	60a2                	ld	ra,8(sp)
    80001f10:	6402                	ld	s0,0(sp)
    80001f12:	0141                	addi	sp,sp,16
    80001f14:	8082                	ret
  pa = PTE2PA(*pte);
    80001f16:	83a9                	srli	a5,a5,0xa
    80001f18:	00c79513          	slli	a0,a5,0xc
  return pa;
    80001f1c:	bfcd                	j	80001f0e <walkaddr+0x2a>

0000000080001f1e <mappages>:
// va and size MUST be page-aligned.
// Returns 0 on success, -1 if walk() couldn't
// allocate a needed page-table page.
int
mappages(pagetable_t pagetable, uint64 va, uint64 size, uint64 pa, int perm)
{
    80001f1e:	715d                	addi	sp,sp,-80
    80001f20:	e486                	sd	ra,72(sp)
    80001f22:	e0a2                	sd	s0,64(sp)
    80001f24:	fc26                	sd	s1,56(sp)
    80001f26:	f84a                	sd	s2,48(sp)
    80001f28:	f44e                	sd	s3,40(sp)
    80001f2a:	f052                	sd	s4,32(sp)
    80001f2c:	ec56                	sd	s5,24(sp)
    80001f2e:	e85a                	sd	s6,16(sp)
    80001f30:	e45e                	sd	s7,8(sp)
    80001f32:	0880                	addi	s0,sp,80
  uint64 a, last;
  pte_t *pte;

  if((va % PGSIZE) != 0)
    80001f34:	03459793          	slli	a5,a1,0x34
    80001f38:	eba1                	bnez	a5,80001f88 <mappages+0x6a>
    80001f3a:	8a2a                	mv	s4,a0
    80001f3c:	8aba                	mv	s5,a4
    panic("mappages: va not aligned");

  if((size % PGSIZE) != 0)
    80001f3e:	03461793          	slli	a5,a2,0x34
    80001f42:	eba9                	bnez	a5,80001f94 <mappages+0x76>
    panic("mappages: size not aligned");

  if(size == 0)
    80001f44:	ce31                	beqz	a2,80001fa0 <mappages+0x82>
    panic("mappages: size");
  
  a = va;
  last = va + size - PGSIZE;
    80001f46:	80060613          	addi	a2,a2,-2048 # 800 <_entry-0x7ffff800>
    80001f4a:	80060613          	addi	a2,a2,-2048
    80001f4e:	00b60933          	add	s2,a2,a1
  a = va;
    80001f52:	84ae                	mv	s1,a1
  for(;;){
    if((pte = walk(pagetable, a, 1)) == 0)
    80001f54:	4b05                	li	s6,1
    80001f56:	40b689b3          	sub	s3,a3,a1
    if(*pte & PTE_V)
      panic("mappages: remap");
    *pte = PA2PTE(pa) | perm | PTE_V;
    if(a == last)
      break;
    a += PGSIZE;
    80001f5a:	6b85                	lui	s7,0x1
    if((pte = walk(pagetable, a, 1)) == 0)
    80001f5c:	865a                	mv	a2,s6
    80001f5e:	85a6                	mv	a1,s1
    80001f60:	8552                	mv	a0,s4
    80001f62:	ee9ff0ef          	jal	80001e4a <walk>
    80001f66:	c929                	beqz	a0,80001fb8 <mappages+0x9a>
    if(*pte & PTE_V)
    80001f68:	611c                	ld	a5,0(a0)
    80001f6a:	8b85                	andi	a5,a5,1
    80001f6c:	e3a1                	bnez	a5,80001fac <mappages+0x8e>
    *pte = PA2PTE(pa) | perm | PTE_V;
    80001f6e:	013487b3          	add	a5,s1,s3
    80001f72:	83b1                	srli	a5,a5,0xc
    80001f74:	07aa                	slli	a5,a5,0xa
    80001f76:	0157e7b3          	or	a5,a5,s5
    80001f7a:	0017e793          	ori	a5,a5,1
    80001f7e:	e11c                	sd	a5,0(a0)
    if(a == last)
    80001f80:	05248863          	beq	s1,s2,80001fd0 <mappages+0xb2>
    a += PGSIZE;
    80001f84:	94de                	add	s1,s1,s7
    if((pte = walk(pagetable, a, 1)) == 0)
    80001f86:	bfd9                	j	80001f5c <mappages+0x3e>
    panic("mappages: va not aligned");
    80001f88:	00007517          	auipc	a0,0x7
    80001f8c:	c5050513          	addi	a0,a0,-944 # 80008bd8 <etext+0xbd8>
    80001f90:	ab7fe0ef          	jal	80000a46 <panic>
    panic("mappages: size not aligned");
    80001f94:	00007517          	auipc	a0,0x7
    80001f98:	c6450513          	addi	a0,a0,-924 # 80008bf8 <etext+0xbf8>
    80001f9c:	aabfe0ef          	jal	80000a46 <panic>
    panic("mappages: size");
    80001fa0:	00007517          	auipc	a0,0x7
    80001fa4:	c7850513          	addi	a0,a0,-904 # 80008c18 <etext+0xc18>
    80001fa8:	a9ffe0ef          	jal	80000a46 <panic>
      panic("mappages: remap");
    80001fac:	00007517          	auipc	a0,0x7
    80001fb0:	c7c50513          	addi	a0,a0,-900 # 80008c28 <etext+0xc28>
    80001fb4:	a93fe0ef          	jal	80000a46 <panic>
      return -1;
    80001fb8:	557d                	li	a0,-1
    pa += PGSIZE;
  }
  return 0;
}
    80001fba:	60a6                	ld	ra,72(sp)
    80001fbc:	6406                	ld	s0,64(sp)
    80001fbe:	74e2                	ld	s1,56(sp)
    80001fc0:	7942                	ld	s2,48(sp)
    80001fc2:	79a2                	ld	s3,40(sp)
    80001fc4:	7a02                	ld	s4,32(sp)
    80001fc6:	6ae2                	ld	s5,24(sp)
    80001fc8:	6b42                	ld	s6,16(sp)
    80001fca:	6ba2                	ld	s7,8(sp)
    80001fcc:	6161                	addi	sp,sp,80
    80001fce:	8082                	ret
  return 0;
    80001fd0:	4501                	li	a0,0
    80001fd2:	b7e5                	j	80001fba <mappages+0x9c>

0000000080001fd4 <kvmmap>:
{
    80001fd4:	1141                	addi	sp,sp,-16
    80001fd6:	e406                	sd	ra,8(sp)
    80001fd8:	e022                	sd	s0,0(sp)
    80001fda:	0800                	addi	s0,sp,16
    80001fdc:	87b6                	mv	a5,a3
  if(mappages(kpgtbl, va, sz, pa, perm) != 0)
    80001fde:	86b2                	mv	a3,a2
    80001fe0:	863e                	mv	a2,a5
    80001fe2:	f3dff0ef          	jal	80001f1e <mappages>
    80001fe6:	e509                	bnez	a0,80001ff0 <kvmmap+0x1c>
}
    80001fe8:	60a2                	ld	ra,8(sp)
    80001fea:	6402                	ld	s0,0(sp)
    80001fec:	0141                	addi	sp,sp,16
    80001fee:	8082                	ret
    panic("kvmmap");
    80001ff0:	00007517          	auipc	a0,0x7
    80001ff4:	c4850513          	addi	a0,a0,-952 # 80008c38 <etext+0xc38>
    80001ff8:	a4ffe0ef          	jal	80000a46 <panic>

0000000080001ffc <kvmmake>:
{
    80001ffc:	1101                	addi	sp,sp,-32
    80001ffe:	ec06                	sd	ra,24(sp)
    80002000:	e822                	sd	s0,16(sp)
    80002002:	e426                	sd	s1,8(sp)
    80002004:	1000                	addi	s0,sp,32
  kpgtbl = (pagetable_t) kalloc();
    80002006:	94eff0ef          	jal	80001154 <kalloc>
    8000200a:	84aa                	mv	s1,a0
  memset(kpgtbl, 0, PGSIZE);
    8000200c:	6605                	lui	a2,0x1
    8000200e:	4581                	li	a1,0
    80002010:	ad2ff0ef          	jal	800012e2 <memset>
  kvmmap(kpgtbl, UART0, UART0, PGSIZE, PTE_R | PTE_W);
    80002014:	4719                	li	a4,6
    80002016:	6685                	lui	a3,0x1
    80002018:	10000637          	lui	a2,0x10000
    8000201c:	85b2                	mv	a1,a2
    8000201e:	8526                	mv	a0,s1
    80002020:	fb5ff0ef          	jal	80001fd4 <kvmmap>
  kvmmap(kpgtbl, VIRTIO0, VIRTIO0, PGSIZE, PTE_R | PTE_W);
    80002024:	4719                	li	a4,6
    80002026:	6685                	lui	a3,0x1
    80002028:	10001637          	lui	a2,0x10001
    8000202c:	85b2                	mv	a1,a2
    8000202e:	8526                	mv	a0,s1
    80002030:	fa5ff0ef          	jal	80001fd4 <kvmmap>
  kvmmap(kpgtbl, PLIC, PLIC, 0x4000000, PTE_R | PTE_W);
    80002034:	4719                	li	a4,6
    80002036:	040006b7          	lui	a3,0x4000
    8000203a:	0c000637          	lui	a2,0xc000
    8000203e:	85b2                	mv	a1,a2
    80002040:	8526                	mv	a0,s1
    80002042:	f93ff0ef          	jal	80001fd4 <kvmmap>
  kvmmap(kpgtbl, KERNBASE, KERNBASE, (uint64)etext-KERNBASE, PTE_R | PTE_X);
    80002046:	4729                	li	a4,10
    80002048:	80006697          	auipc	a3,0x80006
    8000204c:	fb868693          	addi	a3,a3,-72 # 8000 <_entry-0x7fff8000>
    80002050:	4605                	li	a2,1
    80002052:	067e                	slli	a2,a2,0x1f
    80002054:	85b2                	mv	a1,a2
    80002056:	8526                	mv	a0,s1
    80002058:	f7dff0ef          	jal	80001fd4 <kvmmap>
  kvmmap(kpgtbl, (uint64)etext, (uint64)etext, PHYSTOP-(uint64)etext, PTE_R | PTE_W);
    8000205c:	4719                	li	a4,6
    8000205e:	00006697          	auipc	a3,0x6
    80002062:	fa268693          	addi	a3,a3,-94 # 80008000 <etext>
    80002066:	47c5                	li	a5,17
    80002068:	07ee                	slli	a5,a5,0x1b
    8000206a:	40d786b3          	sub	a3,a5,a3
    8000206e:	00006617          	auipc	a2,0x6
    80002072:	f9260613          	addi	a2,a2,-110 # 80008000 <etext>
    80002076:	85b2                	mv	a1,a2
    80002078:	8526                	mv	a0,s1
    8000207a:	f5bff0ef          	jal	80001fd4 <kvmmap>
  kvmmap(kpgtbl, TRAMPOLINE, (uint64)trampoline, PGSIZE, PTE_R | PTE_X);
    8000207e:	4729                	li	a4,10
    80002080:	6685                	lui	a3,0x1
    80002082:	00005617          	auipc	a2,0x5
    80002086:	f7e60613          	addi	a2,a2,-130 # 80007000 <_trampoline>
    8000208a:	040005b7          	lui	a1,0x4000
    8000208e:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80002090:	05b2                	slli	a1,a1,0xc
    80002092:	8526                	mv	a0,s1
    80002094:	f41ff0ef          	jal	80001fd4 <kvmmap>
  proc_mapstacks(kpgtbl);
    80002098:	8526                	mv	a0,s1
    8000209a:	28f000ef          	jal	80002b28 <proc_mapstacks>
}
    8000209e:	8526                	mv	a0,s1
    800020a0:	60e2                	ld	ra,24(sp)
    800020a2:	6442                	ld	s0,16(sp)
    800020a4:	64a2                	ld	s1,8(sp)
    800020a6:	6105                	addi	sp,sp,32
    800020a8:	8082                	ret

00000000800020aa <kvminit>:
{
    800020aa:	1141                	addi	sp,sp,-16
    800020ac:	e406                	sd	ra,8(sp)
    800020ae:	e022                	sd	s0,0(sp)
    800020b0:	0800                	addi	s0,sp,16
  kernel_pagetable = kvmmake();
    800020b2:	f4bff0ef          	jal	80001ffc <kvmmake>
    800020b6:	00008797          	auipc	a5,0x8
    800020ba:	aca7b923          	sd	a0,-1326(a5) # 80009b88 <kernel_pagetable>
}
    800020be:	60a2                	ld	ra,8(sp)
    800020c0:	6402                	ld	s0,0(sp)
    800020c2:	0141                	addi	sp,sp,16
    800020c4:	8082                	ret

00000000800020c6 <uvmcreate>:

// create an empty user page table.
// returns 0 if out of memory.
pagetable_t
uvmcreate()
{
    800020c6:	1101                	addi	sp,sp,-32
    800020c8:	ec06                	sd	ra,24(sp)
    800020ca:	e822                	sd	s0,16(sp)
    800020cc:	e426                	sd	s1,8(sp)
    800020ce:	1000                	addi	s0,sp,32
  pagetable_t pagetable;
  pagetable = (pagetable_t) kalloc();
    800020d0:	884ff0ef          	jal	80001154 <kalloc>
    800020d4:	84aa                	mv	s1,a0
  if(pagetable == 0)
    800020d6:	c509                	beqz	a0,800020e0 <uvmcreate+0x1a>
    return 0;
  memset(pagetable, 0, PGSIZE);
    800020d8:	6605                	lui	a2,0x1
    800020da:	4581                	li	a1,0
    800020dc:	a06ff0ef          	jal	800012e2 <memset>
  return pagetable;
}
    800020e0:	8526                	mv	a0,s1
    800020e2:	60e2                	ld	ra,24(sp)
    800020e4:	6442                	ld	s0,16(sp)
    800020e6:	64a2                	ld	s1,8(sp)
    800020e8:	6105                	addi	sp,sp,32
    800020ea:	8082                	ret

00000000800020ec <uvmunmap>:
// Remove npages of mappings starting from va. va must be
// page-aligned. It's OK if the mappings don't exist.
// Optionally free the physical memory.
void
uvmunmap(pagetable_t pagetable, uint64 va, uint64 npages, int do_free)
{
    800020ec:	7139                	addi	sp,sp,-64
    800020ee:	fc06                	sd	ra,56(sp)
    800020f0:	f822                	sd	s0,48(sp)
    800020f2:	0080                	addi	s0,sp,64
  uint64 a;
  pte_t *pte;

  if((va % PGSIZE) != 0)
    800020f4:	03459793          	slli	a5,a1,0x34
    800020f8:	e38d                	bnez	a5,8000211a <uvmunmap+0x2e>
    800020fa:	f04a                	sd	s2,32(sp)
    800020fc:	ec4e                	sd	s3,24(sp)
    800020fe:	e852                	sd	s4,16(sp)
    80002100:	e456                	sd	s5,8(sp)
    80002102:	e05a                	sd	s6,0(sp)
    80002104:	8a2a                	mv	s4,a0
    80002106:	892e                	mv	s2,a1
    80002108:	8ab6                	mv	s5,a3
    panic("uvmunmap: not aligned");

  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    8000210a:	0632                	slli	a2,a2,0xc
    8000210c:	00b609b3          	add	s3,a2,a1
    80002110:	6b05                	lui	s6,0x1
    80002112:	0535f963          	bgeu	a1,s3,80002164 <uvmunmap+0x78>
    80002116:	f426                	sd	s1,40(sp)
    80002118:	a015                	j	8000213c <uvmunmap+0x50>
    8000211a:	f426                	sd	s1,40(sp)
    8000211c:	f04a                	sd	s2,32(sp)
    8000211e:	ec4e                	sd	s3,24(sp)
    80002120:	e852                	sd	s4,16(sp)
    80002122:	e456                	sd	s5,8(sp)
    80002124:	e05a                	sd	s6,0(sp)
    panic("uvmunmap: not aligned");
    80002126:	00007517          	auipc	a0,0x7
    8000212a:	b1a50513          	addi	a0,a0,-1254 # 80008c40 <etext+0xc40>
    8000212e:	919fe0ef          	jal	80000a46 <panic>
      continue;
    if(do_free){
      uint64 pa = PTE2PA(*pte);
      kfree((void*)pa);
    }
    *pte = 0;
    80002132:	0004b023          	sd	zero,0(s1)
  for(a = va; a < va + npages*PGSIZE; a += PGSIZE){
    80002136:	995a                	add	s2,s2,s6
    80002138:	03397563          	bgeu	s2,s3,80002162 <uvmunmap+0x76>
    if((pte = walk(pagetable, a, 0)) == 0) // leaf page table entry allocated?
    8000213c:	4601                	li	a2,0
    8000213e:	85ca                	mv	a1,s2
    80002140:	8552                	mv	a0,s4
    80002142:	d09ff0ef          	jal	80001e4a <walk>
    80002146:	84aa                	mv	s1,a0
    80002148:	d57d                	beqz	a0,80002136 <uvmunmap+0x4a>
    if((*pte & PTE_V) == 0)  // has physical page been allocated?
    8000214a:	611c                	ld	a5,0(a0)
    8000214c:	0017f713          	andi	a4,a5,1
    80002150:	d37d                	beqz	a4,80002136 <uvmunmap+0x4a>
    if(do_free){
    80002152:	fe0a80e3          	beqz	s5,80002132 <uvmunmap+0x46>
      uint64 pa = PTE2PA(*pte);
    80002156:	83a9                	srli	a5,a5,0xa
      kfree((void*)pa);
    80002158:	00c79513          	slli	a0,a5,0xc
    8000215c:	ea1fe0ef          	jal	80000ffc <kfree>
    80002160:	bfc9                	j	80002132 <uvmunmap+0x46>
    80002162:	74a2                	ld	s1,40(sp)
    80002164:	7902                	ld	s2,32(sp)
    80002166:	69e2                	ld	s3,24(sp)
    80002168:	6a42                	ld	s4,16(sp)
    8000216a:	6aa2                	ld	s5,8(sp)
    8000216c:	6b02                	ld	s6,0(sp)
  }
}
    8000216e:	70e2                	ld	ra,56(sp)
    80002170:	7442                	ld	s0,48(sp)
    80002172:	6121                	addi	sp,sp,64
    80002174:	8082                	ret

0000000080002176 <uvmdealloc>:
// newsz.  oldsz and newsz need not be page-aligned, nor does newsz
// need to be less than oldsz.  oldsz can be larger than the actual
// process size.  Returns the new process size.
uint64
uvmdealloc(pagetable_t pagetable, uint64 oldsz, uint64 newsz)
{
    80002176:	1101                	addi	sp,sp,-32
    80002178:	ec06                	sd	ra,24(sp)
    8000217a:	e822                	sd	s0,16(sp)
    8000217c:	e426                	sd	s1,8(sp)
    8000217e:	1000                	addi	s0,sp,32
  if(newsz >= oldsz)
    return oldsz;
    80002180:	84ae                	mv	s1,a1
  if(newsz >= oldsz)
    80002182:	00b67d63          	bgeu	a2,a1,8000219c <uvmdealloc+0x26>
    80002186:	84b2                	mv	s1,a2

  if(PGROUNDUP(newsz) < PGROUNDUP(oldsz)){
    80002188:	6785                	lui	a5,0x1
    8000218a:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    8000218c:	00f60733          	add	a4,a2,a5
    80002190:	76fd                	lui	a3,0xfffff
    80002192:	8f75                	and	a4,a4,a3
    80002194:	97ae                	add	a5,a5,a1
    80002196:	8ff5                	and	a5,a5,a3
    80002198:	00f76863          	bltu	a4,a5,800021a8 <uvmdealloc+0x32>
    int npages = (PGROUNDUP(oldsz) - PGROUNDUP(newsz)) / PGSIZE;
    uvmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
  }

  return newsz;
}
    8000219c:	8526                	mv	a0,s1
    8000219e:	60e2                	ld	ra,24(sp)
    800021a0:	6442                	ld	s0,16(sp)
    800021a2:	64a2                	ld	s1,8(sp)
    800021a4:	6105                	addi	sp,sp,32
    800021a6:	8082                	ret
    int npages = (PGROUNDUP(oldsz) - PGROUNDUP(newsz)) / PGSIZE;
    800021a8:	8f99                	sub	a5,a5,a4
    800021aa:	83b1                	srli	a5,a5,0xc
    uvmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
    800021ac:	4685                	li	a3,1
    800021ae:	0007861b          	sext.w	a2,a5
    800021b2:	85ba                	mv	a1,a4
    800021b4:	f39ff0ef          	jal	800020ec <uvmunmap>
    800021b8:	b7d5                	j	8000219c <uvmdealloc+0x26>

00000000800021ba <uvmalloc>:
  if(newsz < oldsz)
    800021ba:	0ab66163          	bltu	a2,a1,8000225c <uvmalloc+0xa2>
{
    800021be:	715d                	addi	sp,sp,-80
    800021c0:	e486                	sd	ra,72(sp)
    800021c2:	e0a2                	sd	s0,64(sp)
    800021c4:	f84a                	sd	s2,48(sp)
    800021c6:	f052                	sd	s4,32(sp)
    800021c8:	ec56                	sd	s5,24(sp)
    800021ca:	e45e                	sd	s7,8(sp)
    800021cc:	0880                	addi	s0,sp,80
    800021ce:	8aaa                	mv	s5,a0
    800021d0:	8a32                	mv	s4,a2
  oldsz = PGROUNDUP(oldsz);
    800021d2:	6785                	lui	a5,0x1
    800021d4:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    800021d6:	95be                	add	a1,a1,a5
    800021d8:	77fd                	lui	a5,0xfffff
    800021da:	00f5f933          	and	s2,a1,a5
    800021de:	8bca                	mv	s7,s2
  for(a = oldsz; a < newsz; a += PGSIZE){
    800021e0:	08c97063          	bgeu	s2,a2,80002260 <uvmalloc+0xa6>
    800021e4:	fc26                	sd	s1,56(sp)
    800021e6:	f44e                	sd	s3,40(sp)
    800021e8:	e85a                	sd	s6,16(sp)
    memset(mem, 0, PGSIZE);
    800021ea:	6985                	lui	s3,0x1
    if(mappages(pagetable, a, PGSIZE, (uint64)mem, PTE_R|PTE_U|xperm) != 0){
    800021ec:	0126eb13          	ori	s6,a3,18
    mem = kalloc();
    800021f0:	f65fe0ef          	jal	80001154 <kalloc>
    800021f4:	84aa                	mv	s1,a0
    if(mem == 0){
    800021f6:	c50d                	beqz	a0,80002220 <uvmalloc+0x66>
    memset(mem, 0, PGSIZE);
    800021f8:	864e                	mv	a2,s3
    800021fa:	4581                	li	a1,0
    800021fc:	8e6ff0ef          	jal	800012e2 <memset>
    if(mappages(pagetable, a, PGSIZE, (uint64)mem, PTE_R|PTE_U|xperm) != 0){
    80002200:	875a                	mv	a4,s6
    80002202:	86a6                	mv	a3,s1
    80002204:	864e                	mv	a2,s3
    80002206:	85ca                	mv	a1,s2
    80002208:	8556                	mv	a0,s5
    8000220a:	d15ff0ef          	jal	80001f1e <mappages>
    8000220e:	e915                	bnez	a0,80002242 <uvmalloc+0x88>
  for(a = oldsz; a < newsz; a += PGSIZE){
    80002210:	994e                	add	s2,s2,s3
    80002212:	fd496fe3          	bltu	s2,s4,800021f0 <uvmalloc+0x36>
  return newsz;
    80002216:	8552                	mv	a0,s4
    80002218:	74e2                	ld	s1,56(sp)
    8000221a:	79a2                	ld	s3,40(sp)
    8000221c:	6b42                	ld	s6,16(sp)
    8000221e:	a811                	j	80002232 <uvmalloc+0x78>
      uvmdealloc(pagetable, a, oldsz);
    80002220:	865e                	mv	a2,s7
    80002222:	85ca                	mv	a1,s2
    80002224:	8556                	mv	a0,s5
    80002226:	f51ff0ef          	jal	80002176 <uvmdealloc>
      return 0;
    8000222a:	4501                	li	a0,0
    8000222c:	74e2                	ld	s1,56(sp)
    8000222e:	79a2                	ld	s3,40(sp)
    80002230:	6b42                	ld	s6,16(sp)
}
    80002232:	60a6                	ld	ra,72(sp)
    80002234:	6406                	ld	s0,64(sp)
    80002236:	7942                	ld	s2,48(sp)
    80002238:	7a02                	ld	s4,32(sp)
    8000223a:	6ae2                	ld	s5,24(sp)
    8000223c:	6ba2                	ld	s7,8(sp)
    8000223e:	6161                	addi	sp,sp,80
    80002240:	8082                	ret
      kfree(mem);
    80002242:	8526                	mv	a0,s1
    80002244:	db9fe0ef          	jal	80000ffc <kfree>
      uvmdealloc(pagetable, a, oldsz);
    80002248:	865e                	mv	a2,s7
    8000224a:	85ca                	mv	a1,s2
    8000224c:	8556                	mv	a0,s5
    8000224e:	f29ff0ef          	jal	80002176 <uvmdealloc>
      return 0;
    80002252:	4501                	li	a0,0
    80002254:	74e2                	ld	s1,56(sp)
    80002256:	79a2                	ld	s3,40(sp)
    80002258:	6b42                	ld	s6,16(sp)
    8000225a:	bfe1                	j	80002232 <uvmalloc+0x78>
    return oldsz;
    8000225c:	852e                	mv	a0,a1
}
    8000225e:	8082                	ret
  return newsz;
    80002260:	8532                	mv	a0,a2
    80002262:	bfc1                	j	80002232 <uvmalloc+0x78>

0000000080002264 <freewalk>:

// Recursively free page-table pages.
// All leaf mappings must already have been removed.
void
freewalk(pagetable_t pagetable)
{
    80002264:	7179                	addi	sp,sp,-48
    80002266:	f406                	sd	ra,40(sp)
    80002268:	f022                	sd	s0,32(sp)
    8000226a:	ec26                	sd	s1,24(sp)
    8000226c:	e84a                	sd	s2,16(sp)
    8000226e:	e44e                	sd	s3,8(sp)
    80002270:	1800                	addi	s0,sp,48
    80002272:	89aa                	mv	s3,a0
  // there are 2^9 = 512 PTEs in a page table.
  for(int i = 0; i < 512; i++){
    80002274:	84aa                	mv	s1,a0
    80002276:	6905                	lui	s2,0x1
    80002278:	992a                	add	s2,s2,a0
    8000227a:	a811                	j	8000228e <freewalk+0x2a>
      // this PTE points to a lower-level page table.
      uint64 child = PTE2PA(pte);
      freewalk((pagetable_t)child);
      pagetable[i] = 0;
    } else if(pte & PTE_V){
      panic("freewalk: leaf");
    8000227c:	00007517          	auipc	a0,0x7
    80002280:	9dc50513          	addi	a0,a0,-1572 # 80008c58 <etext+0xc58>
    80002284:	fc2fe0ef          	jal	80000a46 <panic>
  for(int i = 0; i < 512; i++){
    80002288:	04a1                	addi	s1,s1,8
    8000228a:	03248163          	beq	s1,s2,800022ac <freewalk+0x48>
    pte_t pte = pagetable[i];
    8000228e:	609c                	ld	a5,0(s1)
    if((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0){
    80002290:	0017f713          	andi	a4,a5,1
    80002294:	db75                	beqz	a4,80002288 <freewalk+0x24>
    80002296:	00e7f713          	andi	a4,a5,14
    8000229a:	f36d                	bnez	a4,8000227c <freewalk+0x18>
      uint64 child = PTE2PA(pte);
    8000229c:	83a9                	srli	a5,a5,0xa
      freewalk((pagetable_t)child);
    8000229e:	00c79513          	slli	a0,a5,0xc
    800022a2:	fc3ff0ef          	jal	80002264 <freewalk>
      pagetable[i] = 0;
    800022a6:	0004b023          	sd	zero,0(s1)
    if((pte & PTE_V) && (pte & (PTE_R|PTE_W|PTE_X)) == 0){
    800022aa:	bff9                	j	80002288 <freewalk+0x24>
    }
  }
  kfree((void*)pagetable);
    800022ac:	854e                	mv	a0,s3
    800022ae:	d4ffe0ef          	jal	80000ffc <kfree>
}
    800022b2:	70a2                	ld	ra,40(sp)
    800022b4:	7402                	ld	s0,32(sp)
    800022b6:	64e2                	ld	s1,24(sp)
    800022b8:	6942                	ld	s2,16(sp)
    800022ba:	69a2                	ld	s3,8(sp)
    800022bc:	6145                	addi	sp,sp,48
    800022be:	8082                	ret

00000000800022c0 <uvmfree>:

// Free user memory pages,
// then free page-table pages.
void
uvmfree(pagetable_t pagetable, uint64 sz)
{
    800022c0:	1101                	addi	sp,sp,-32
    800022c2:	ec06                	sd	ra,24(sp)
    800022c4:	e822                	sd	s0,16(sp)
    800022c6:	e426                	sd	s1,8(sp)
    800022c8:	1000                	addi	s0,sp,32
    800022ca:	84aa                	mv	s1,a0
  if(sz > 0)
    800022cc:	e989                	bnez	a1,800022de <uvmfree+0x1e>
    uvmunmap(pagetable, 0, PGROUNDUP(sz)/PGSIZE, 1);
  freewalk(pagetable);
    800022ce:	8526                	mv	a0,s1
    800022d0:	f95ff0ef          	jal	80002264 <freewalk>
}
    800022d4:	60e2                	ld	ra,24(sp)
    800022d6:	6442                	ld	s0,16(sp)
    800022d8:	64a2                	ld	s1,8(sp)
    800022da:	6105                	addi	sp,sp,32
    800022dc:	8082                	ret
    uvmunmap(pagetable, 0, PGROUNDUP(sz)/PGSIZE, 1);
    800022de:	6785                	lui	a5,0x1
    800022e0:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    800022e2:	95be                	add	a1,a1,a5
    800022e4:	4685                	li	a3,1
    800022e6:	00c5d613          	srli	a2,a1,0xc
    800022ea:	4581                	li	a1,0
    800022ec:	e01ff0ef          	jal	800020ec <uvmunmap>
    800022f0:	bff9                	j	800022ce <uvmfree+0xe>

00000000800022f2 <uvmcopy>:
  pte_t *pte;
  uint64 pa, i;
  uint flags;
  char *mem;

  for(i = 0; i < sz; i += PGSIZE){
    800022f2:	ca59                	beqz	a2,80002388 <uvmcopy+0x96>
{
    800022f4:	715d                	addi	sp,sp,-80
    800022f6:	e486                	sd	ra,72(sp)
    800022f8:	e0a2                	sd	s0,64(sp)
    800022fa:	fc26                	sd	s1,56(sp)
    800022fc:	f84a                	sd	s2,48(sp)
    800022fe:	f44e                	sd	s3,40(sp)
    80002300:	f052                	sd	s4,32(sp)
    80002302:	ec56                	sd	s5,24(sp)
    80002304:	e85a                	sd	s6,16(sp)
    80002306:	e45e                	sd	s7,8(sp)
    80002308:	0880                	addi	s0,sp,80
    8000230a:	8b2a                	mv	s6,a0
    8000230c:	8bae                	mv	s7,a1
    8000230e:	8ab2                	mv	s5,a2
  for(i = 0; i < sz; i += PGSIZE){
    80002310:	4481                	li	s1,0
      continue;   // physical page hasn't been allocated
    pa = PTE2PA(*pte);
    flags = PTE_FLAGS(*pte);
    if((mem = kalloc()) == 0)
      goto err;
    memmove(mem, (char*)pa, PGSIZE);
    80002312:	6a05                	lui	s4,0x1
    80002314:	a021                	j	8000231c <uvmcopy+0x2a>
  for(i = 0; i < sz; i += PGSIZE){
    80002316:	94d2                	add	s1,s1,s4
    80002318:	0554fc63          	bgeu	s1,s5,80002370 <uvmcopy+0x7e>
    if((pte = walk(old, i, 0)) == 0)
    8000231c:	4601                	li	a2,0
    8000231e:	85a6                	mv	a1,s1
    80002320:	855a                	mv	a0,s6
    80002322:	b29ff0ef          	jal	80001e4a <walk>
    80002326:	d965                	beqz	a0,80002316 <uvmcopy+0x24>
    if((*pte & PTE_V) == 0)
    80002328:	00053983          	ld	s3,0(a0)
    8000232c:	0019f793          	andi	a5,s3,1
    80002330:	d3fd                	beqz	a5,80002316 <uvmcopy+0x24>
    if((mem = kalloc()) == 0)
    80002332:	e23fe0ef          	jal	80001154 <kalloc>
    80002336:	892a                	mv	s2,a0
    80002338:	c11d                	beqz	a0,8000235e <uvmcopy+0x6c>
    pa = PTE2PA(*pte);
    8000233a:	00a9d593          	srli	a1,s3,0xa
    memmove(mem, (char*)pa, PGSIZE);
    8000233e:	8652                	mv	a2,s4
    80002340:	05b2                	slli	a1,a1,0xc
    80002342:	800ff0ef          	jal	80001342 <memmove>
    if(mappages(new, i, PGSIZE, (uint64)mem, flags) != 0){
    80002346:	3ff9f713          	andi	a4,s3,1023
    8000234a:	86ca                	mv	a3,s2
    8000234c:	8652                	mv	a2,s4
    8000234e:	85a6                	mv	a1,s1
    80002350:	855e                	mv	a0,s7
    80002352:	bcdff0ef          	jal	80001f1e <mappages>
    80002356:	d161                	beqz	a0,80002316 <uvmcopy+0x24>
      kfree(mem);
    80002358:	854a                	mv	a0,s2
    8000235a:	ca3fe0ef          	jal	80000ffc <kfree>
    }
  }
  return 0;

 err:
  uvmunmap(new, 0, i / PGSIZE, 1);
    8000235e:	4685                	li	a3,1
    80002360:	00c4d613          	srli	a2,s1,0xc
    80002364:	4581                	li	a1,0
    80002366:	855e                	mv	a0,s7
    80002368:	d85ff0ef          	jal	800020ec <uvmunmap>
  return -1;
    8000236c:	557d                	li	a0,-1
    8000236e:	a011                	j	80002372 <uvmcopy+0x80>
  return 0;
    80002370:	4501                	li	a0,0
}
    80002372:	60a6                	ld	ra,72(sp)
    80002374:	6406                	ld	s0,64(sp)
    80002376:	74e2                	ld	s1,56(sp)
    80002378:	7942                	ld	s2,48(sp)
    8000237a:	79a2                	ld	s3,40(sp)
    8000237c:	7a02                	ld	s4,32(sp)
    8000237e:	6ae2                	ld	s5,24(sp)
    80002380:	6b42                	ld	s6,16(sp)
    80002382:	6ba2                	ld	s7,8(sp)
    80002384:	6161                	addi	sp,sp,80
    80002386:	8082                	ret
  return 0;
    80002388:	4501                	li	a0,0
}
    8000238a:	8082                	ret

000000008000238c <uvmclear>:

// mark a PTE invalid for user access.
// used by exec for the user stack guard page.
void
uvmclear(pagetable_t pagetable, uint64 va)
{
    8000238c:	1141                	addi	sp,sp,-16
    8000238e:	e406                	sd	ra,8(sp)
    80002390:	e022                	sd	s0,0(sp)
    80002392:	0800                	addi	s0,sp,16
  pte_t *pte;
  
  pte = walk(pagetable, va, 0);
    80002394:	4601                	li	a2,0
    80002396:	ab5ff0ef          	jal	80001e4a <walk>
  if(pte == 0)
    8000239a:	c901                	beqz	a0,800023aa <uvmclear+0x1e>
    panic("uvmclear");
  *pte &= ~PTE_U;
    8000239c:	611c                	ld	a5,0(a0)
    8000239e:	9bbd                	andi	a5,a5,-17
    800023a0:	e11c                	sd	a5,0(a0)
}
    800023a2:	60a2                	ld	ra,8(sp)
    800023a4:	6402                	ld	s0,0(sp)
    800023a6:	0141                	addi	sp,sp,16
    800023a8:	8082                	ret
    panic("uvmclear");
    800023aa:	00007517          	auipc	a0,0x7
    800023ae:	8be50513          	addi	a0,a0,-1858 # 80008c68 <etext+0xc68>
    800023b2:	e94fe0ef          	jal	80000a46 <panic>

00000000800023b6 <copyinstr>:
copyinstr(pagetable_t pagetable, char *dst, uint64 srcva, uint64 max)
{
  uint64 n, va0, pa0;
  int got_null = 0;

  while(got_null == 0 && max > 0){
    800023b6:	cac5                	beqz	a3,80002466 <copyinstr+0xb0>
{
    800023b8:	715d                	addi	sp,sp,-80
    800023ba:	e486                	sd	ra,72(sp)
    800023bc:	e0a2                	sd	s0,64(sp)
    800023be:	fc26                	sd	s1,56(sp)
    800023c0:	f84a                	sd	s2,48(sp)
    800023c2:	f44e                	sd	s3,40(sp)
    800023c4:	f052                	sd	s4,32(sp)
    800023c6:	ec56                	sd	s5,24(sp)
    800023c8:	e85a                	sd	s6,16(sp)
    800023ca:	e45e                	sd	s7,8(sp)
    800023cc:	0880                	addi	s0,sp,80
    800023ce:	8aaa                	mv	s5,a0
    800023d0:	84ae                	mv	s1,a1
    800023d2:	8bb2                	mv	s7,a2
    800023d4:	89b6                	mv	s3,a3
    va0 = PGROUNDDOWN(srcva);
    800023d6:	7b7d                	lui	s6,0xfffff
    pa0 = walkaddr(pagetable, va0);
    if(pa0 == 0)
      return -1;
    n = PGSIZE - (srcva - va0);
    800023d8:	6a05                	lui	s4,0x1
    800023da:	a82d                	j	80002414 <copyinstr+0x5e>
      n = max;

    char *p = (char *) (pa0 + (srcva - va0));
    while(n > 0){
      if(*p == '\0'){
        *dst = '\0';
    800023dc:	00078023          	sb	zero,0(a5)
        got_null = 1;
    800023e0:	4785                	li	a5,1
      dst++;
    }

    srcva = va0 + PGSIZE;
  }
  if(got_null){
    800023e2:	0017c793          	xori	a5,a5,1
    800023e6:	40f0053b          	negw	a0,a5
    return 0;
  } else {
    return -1;
  }
}
    800023ea:	60a6                	ld	ra,72(sp)
    800023ec:	6406                	ld	s0,64(sp)
    800023ee:	74e2                	ld	s1,56(sp)
    800023f0:	7942                	ld	s2,48(sp)
    800023f2:	79a2                	ld	s3,40(sp)
    800023f4:	7a02                	ld	s4,32(sp)
    800023f6:	6ae2                	ld	s5,24(sp)
    800023f8:	6b42                	ld	s6,16(sp)
    800023fa:	6ba2                	ld	s7,8(sp)
    800023fc:	6161                	addi	sp,sp,80
    800023fe:	8082                	ret
    80002400:	fff98713          	addi	a4,s3,-1 # fff <_entry-0x7ffff001>
    80002404:	9726                	add	a4,a4,s1
      --max;
    80002406:	40b709b3          	sub	s3,a4,a1
    srcva = va0 + PGSIZE;
    8000240a:	01490bb3          	add	s7,s2,s4
  while(got_null == 0 && max > 0){
    8000240e:	04e58463          	beq	a1,a4,80002456 <copyinstr+0xa0>
{
    80002412:	84be                	mv	s1,a5
    va0 = PGROUNDDOWN(srcva);
    80002414:	016bf933          	and	s2,s7,s6
    pa0 = walkaddr(pagetable, va0);
    80002418:	85ca                	mv	a1,s2
    8000241a:	8556                	mv	a0,s5
    8000241c:	ac9ff0ef          	jal	80001ee4 <walkaddr>
    if(pa0 == 0)
    80002420:	cd0d                	beqz	a0,8000245a <copyinstr+0xa4>
    n = PGSIZE - (srcva - va0);
    80002422:	417906b3          	sub	a3,s2,s7
    80002426:	96d2                	add	a3,a3,s4
    if(n > max)
    80002428:	00d9f363          	bgeu	s3,a3,8000242e <copyinstr+0x78>
    8000242c:	86ce                	mv	a3,s3
    while(n > 0){
    8000242e:	ca85                	beqz	a3,8000245e <copyinstr+0xa8>
    char *p = (char *) (pa0 + (srcva - va0));
    80002430:	01750633          	add	a2,a0,s7
    80002434:	41260633          	sub	a2,a2,s2
    80002438:	87a6                	mv	a5,s1
      if(*p == '\0'){
    8000243a:	8e05                	sub	a2,a2,s1
    while(n > 0){
    8000243c:	96a6                	add	a3,a3,s1
    8000243e:	85be                	mv	a1,a5
      if(*p == '\0'){
    80002440:	00f60733          	add	a4,a2,a5
    80002444:	00074703          	lbu	a4,0(a4)
    80002448:	db51                	beqz	a4,800023dc <copyinstr+0x26>
        *dst = *p;
    8000244a:	00e78023          	sb	a4,0(a5)
      dst++;
    8000244e:	0785                	addi	a5,a5,1
    while(n > 0){
    80002450:	fed797e3          	bne	a5,a3,8000243e <copyinstr+0x88>
    80002454:	b775                	j	80002400 <copyinstr+0x4a>
    80002456:	4781                	li	a5,0
    80002458:	b769                	j	800023e2 <copyinstr+0x2c>
      return -1;
    8000245a:	557d                	li	a0,-1
    8000245c:	b779                	j	800023ea <copyinstr+0x34>
    srcva = va0 + PGSIZE;
    8000245e:	6b85                	lui	s7,0x1
    80002460:	9bca                	add	s7,s7,s2
    80002462:	87a6                	mv	a5,s1
    80002464:	b77d                	j	80002412 <copyinstr+0x5c>
  int got_null = 0;
    80002466:	4781                	li	a5,0
  if(got_null){
    80002468:	0017c793          	xori	a5,a5,1
    8000246c:	40f0053b          	negw	a0,a5
}
    80002470:	8082                	ret

0000000080002472 <ismapped>:
  return mem;
}

int
ismapped(pagetable_t pagetable, uint64 va)
{
    80002472:	1141                	addi	sp,sp,-16
    80002474:	e406                	sd	ra,8(sp)
    80002476:	e022                	sd	s0,0(sp)
    80002478:	0800                	addi	s0,sp,16
  pte_t *pte = walk(pagetable, va, 0);
    8000247a:	4601                	li	a2,0
    8000247c:	9cfff0ef          	jal	80001e4a <walk>
  if (pte == 0) {
    80002480:	c119                	beqz	a0,80002486 <ismapped+0x14>
    return 0;
  }
  if (*pte & PTE_V){
    80002482:	6108                	ld	a0,0(a0)
    80002484:	8905                	andi	a0,a0,1
    return 1;
  }
  return 0;
}
    80002486:	60a2                	ld	ra,8(sp)
    80002488:	6402                	ld	s0,0(sp)
    8000248a:	0141                	addi	sp,sp,16
    8000248c:	8082                	ret

000000008000248e <vmfault>:
{
    8000248e:	7179                	addi	sp,sp,-48
    80002490:	f406                	sd	ra,40(sp)
    80002492:	f022                	sd	s0,32(sp)
    80002494:	e84a                	sd	s2,16(sp)
    80002496:	e44e                	sd	s3,8(sp)
    80002498:	1800                	addi	s0,sp,48
    8000249a:	89aa                	mv	s3,a0
    8000249c:	892e                	mv	s2,a1
  struct proc *p = myproc();
    8000249e:	3c0000ef          	jal	8000285e <myproc>
  if (va >= p->sz)
    800024a2:	653c                	ld	a5,72(a0)
    800024a4:	00f96a63          	bltu	s2,a5,800024b8 <vmfault+0x2a>
    return 0;
    800024a8:	4981                	li	s3,0
}
    800024aa:	854e                	mv	a0,s3
    800024ac:	70a2                	ld	ra,40(sp)
    800024ae:	7402                	ld	s0,32(sp)
    800024b0:	6942                	ld	s2,16(sp)
    800024b2:	69a2                	ld	s3,8(sp)
    800024b4:	6145                	addi	sp,sp,48
    800024b6:	8082                	ret
    800024b8:	ec26                	sd	s1,24(sp)
    800024ba:	e052                	sd	s4,0(sp)
    800024bc:	84aa                	mv	s1,a0
  va = PGROUNDDOWN(va);
    800024be:	77fd                	lui	a5,0xfffff
    800024c0:	00f97a33          	and	s4,s2,a5
  if(ismapped(pagetable, va)) {
    800024c4:	85d2                	mv	a1,s4
    800024c6:	854e                	mv	a0,s3
    800024c8:	fabff0ef          	jal	80002472 <ismapped>
    return 0;
    800024cc:	4981                	li	s3,0
  if(ismapped(pagetable, va)) {
    800024ce:	c501                	beqz	a0,800024d6 <vmfault+0x48>
    800024d0:	64e2                	ld	s1,24(sp)
    800024d2:	6a02                	ld	s4,0(sp)
    800024d4:	bfd9                	j	800024aa <vmfault+0x1c>
  mem = (uint64) kalloc();
    800024d6:	c7ffe0ef          	jal	80001154 <kalloc>
    800024da:	892a                	mv	s2,a0
  if(mem == 0)
    800024dc:	c905                	beqz	a0,8000250c <vmfault+0x7e>
  mem = (uint64) kalloc();
    800024de:	89aa                	mv	s3,a0
  memset((void *) mem, 0, PGSIZE);
    800024e0:	6605                	lui	a2,0x1
    800024e2:	4581                	li	a1,0
    800024e4:	dfffe0ef          	jal	800012e2 <memset>
  if (mappages(p->pagetable, va, PGSIZE, mem, PTE_W|PTE_U|PTE_R) != 0) {
    800024e8:	4759                	li	a4,22
    800024ea:	86ca                	mv	a3,s2
    800024ec:	6605                	lui	a2,0x1
    800024ee:	85d2                	mv	a1,s4
    800024f0:	68a8                	ld	a0,80(s1)
    800024f2:	a2dff0ef          	jal	80001f1e <mappages>
    800024f6:	e501                	bnez	a0,800024fe <vmfault+0x70>
    800024f8:	64e2                	ld	s1,24(sp)
    800024fa:	6a02                	ld	s4,0(sp)
    800024fc:	b77d                	j	800024aa <vmfault+0x1c>
    kfree((void *)mem);
    800024fe:	854a                	mv	a0,s2
    80002500:	afdfe0ef          	jal	80000ffc <kfree>
    return 0;
    80002504:	4981                	li	s3,0
    80002506:	64e2                	ld	s1,24(sp)
    80002508:	6a02                	ld	s4,0(sp)
    8000250a:	b745                	j	800024aa <vmfault+0x1c>
    8000250c:	64e2                	ld	s1,24(sp)
    8000250e:	6a02                	ld	s4,0(sp)
    80002510:	bf69                	j	800024aa <vmfault+0x1c>

0000000080002512 <copyout>:
  while(len > 0){
    80002512:	cad1                	beqz	a3,800025a6 <copyout+0x94>
{
    80002514:	711d                	addi	sp,sp,-96
    80002516:	ec86                	sd	ra,88(sp)
    80002518:	e8a2                	sd	s0,80(sp)
    8000251a:	e4a6                	sd	s1,72(sp)
    8000251c:	e0ca                	sd	s2,64(sp)
    8000251e:	fc4e                	sd	s3,56(sp)
    80002520:	f852                	sd	s4,48(sp)
    80002522:	f456                	sd	s5,40(sp)
    80002524:	f05a                	sd	s6,32(sp)
    80002526:	ec5e                	sd	s7,24(sp)
    80002528:	e862                	sd	s8,16(sp)
    8000252a:	e466                	sd	s9,8(sp)
    8000252c:	e06a                	sd	s10,0(sp)
    8000252e:	1080                	addi	s0,sp,96
    80002530:	8baa                	mv	s7,a0
    80002532:	8a2e                	mv	s4,a1
    80002534:	8b32                	mv	s6,a2
    80002536:	8ab6                	mv	s5,a3
    va0 = PGROUNDDOWN(dstva);
    80002538:	7d7d                	lui	s10,0xfffff
    if(va0 >= MAXVA)
    8000253a:	5cfd                	li	s9,-1
    8000253c:	01acdc93          	srli	s9,s9,0x1a
    n = PGSIZE - (dstva - va0);
    80002540:	6c05                	lui	s8,0x1
    80002542:	a005                	j	80002562 <copyout+0x50>
    memmove((void *)(pa0 + (dstva - va0)), src, n);
    80002544:	409a0533          	sub	a0,s4,s1
    80002548:	0009061b          	sext.w	a2,s2
    8000254c:	85da                	mv	a1,s6
    8000254e:	954e                	add	a0,a0,s3
    80002550:	df3fe0ef          	jal	80001342 <memmove>
    len -= n;
    80002554:	412a8ab3          	sub	s5,s5,s2
    src += n;
    80002558:	9b4a                	add	s6,s6,s2
    dstva = va0 + PGSIZE;
    8000255a:	01848a33          	add	s4,s1,s8
  while(len > 0){
    8000255e:	040a8263          	beqz	s5,800025a2 <copyout+0x90>
    va0 = PGROUNDDOWN(dstva);
    80002562:	01aa74b3          	and	s1,s4,s10
    if(va0 >= MAXVA)
    80002566:	049ce263          	bltu	s9,s1,800025aa <copyout+0x98>
    pa0 = walkaddr(pagetable, va0);
    8000256a:	85a6                	mv	a1,s1
    8000256c:	855e                	mv	a0,s7
    8000256e:	977ff0ef          	jal	80001ee4 <walkaddr>
    80002572:	89aa                	mv	s3,a0
    if(pa0 == 0) {
    80002574:	e901                	bnez	a0,80002584 <copyout+0x72>
      if((pa0 = vmfault(pagetable, va0, 0)) == 0) {
    80002576:	4601                	li	a2,0
    80002578:	85a6                	mv	a1,s1
    8000257a:	855e                	mv	a0,s7
    8000257c:	f13ff0ef          	jal	8000248e <vmfault>
    80002580:	89aa                	mv	s3,a0
    80002582:	c139                	beqz	a0,800025c8 <copyout+0xb6>
    pte = walk(pagetable, va0, 0);
    80002584:	4601                	li	a2,0
    80002586:	85a6                	mv	a1,s1
    80002588:	855e                	mv	a0,s7
    8000258a:	8c1ff0ef          	jal	80001e4a <walk>
    if((*pte & PTE_W) == 0)
    8000258e:	611c                	ld	a5,0(a0)
    80002590:	8b91                	andi	a5,a5,4
    80002592:	cf8d                	beqz	a5,800025cc <copyout+0xba>
    n = PGSIZE - (dstva - va0);
    80002594:	41448933          	sub	s2,s1,s4
    80002598:	9962                	add	s2,s2,s8
    if(n > len)
    8000259a:	fb2af5e3          	bgeu	s5,s2,80002544 <copyout+0x32>
    8000259e:	8956                	mv	s2,s5
    800025a0:	b755                	j	80002544 <copyout+0x32>
  return 0;
    800025a2:	4501                	li	a0,0
    800025a4:	a021                	j	800025ac <copyout+0x9a>
    800025a6:	4501                	li	a0,0
}
    800025a8:	8082                	ret
      return -1;
    800025aa:	557d                	li	a0,-1
}
    800025ac:	60e6                	ld	ra,88(sp)
    800025ae:	6446                	ld	s0,80(sp)
    800025b0:	64a6                	ld	s1,72(sp)
    800025b2:	6906                	ld	s2,64(sp)
    800025b4:	79e2                	ld	s3,56(sp)
    800025b6:	7a42                	ld	s4,48(sp)
    800025b8:	7aa2                	ld	s5,40(sp)
    800025ba:	7b02                	ld	s6,32(sp)
    800025bc:	6be2                	ld	s7,24(sp)
    800025be:	6c42                	ld	s8,16(sp)
    800025c0:	6ca2                	ld	s9,8(sp)
    800025c2:	6d02                	ld	s10,0(sp)
    800025c4:	6125                	addi	sp,sp,96
    800025c6:	8082                	ret
        return -1;
    800025c8:	557d                	li	a0,-1
    800025ca:	b7cd                	j	800025ac <copyout+0x9a>
      return -1;
    800025cc:	557d                	li	a0,-1
    800025ce:	bff9                	j	800025ac <copyout+0x9a>

00000000800025d0 <copyin>:
  while(len > 0){
    800025d0:	cec1                	beqz	a3,80002668 <copyin+0x98>
{
    800025d2:	715d                	addi	sp,sp,-80
    800025d4:	e486                	sd	ra,72(sp)
    800025d6:	e0a2                	sd	s0,64(sp)
    800025d8:	fc26                	sd	s1,56(sp)
    800025da:	f84a                	sd	s2,48(sp)
    800025dc:	f44e                	sd	s3,40(sp)
    800025de:	f052                	sd	s4,32(sp)
    800025e0:	ec56                	sd	s5,24(sp)
    800025e2:	e85a                	sd	s6,16(sp)
    800025e4:	e45e                	sd	s7,8(sp)
    800025e6:	e062                	sd	s8,0(sp)
    800025e8:	0880                	addi	s0,sp,80
    800025ea:	8baa                	mv	s7,a0
    800025ec:	8aae                	mv	s5,a1
    800025ee:	8932                	mv	s2,a2
    800025f0:	8a36                	mv	s4,a3
    va0 = PGROUNDDOWN(srcva);
    800025f2:	7c7d                	lui	s8,0xfffff
    n = PGSIZE - (srcva - va0);
    800025f4:	6b05                	lui	s6,0x1
    800025f6:	a035                	j	80002622 <copyin+0x52>
    800025f8:	412984b3          	sub	s1,s3,s2
    800025fc:	94da                	add	s1,s1,s6
    if(n > len)
    800025fe:	009a7363          	bgeu	s4,s1,80002604 <copyin+0x34>
    80002602:	84d2                	mv	s1,s4
    memmove(dst, (void *)(pa0 + (srcva - va0)), n);
    80002604:	413905b3          	sub	a1,s2,s3
    80002608:	0004861b          	sext.w	a2,s1
    8000260c:	95aa                	add	a1,a1,a0
    8000260e:	8556                	mv	a0,s5
    80002610:	d33fe0ef          	jal	80001342 <memmove>
    len -= n;
    80002614:	409a0a33          	sub	s4,s4,s1
    dst += n;
    80002618:	9aa6                	add	s5,s5,s1
    srcva = va0 + PGSIZE;
    8000261a:	01698933          	add	s2,s3,s6
  while(len > 0){
    8000261e:	020a0863          	beqz	s4,8000264e <copyin+0x7e>
    va0 = PGROUNDDOWN(srcva);
    80002622:	018979b3          	and	s3,s2,s8
    pa0 = walkaddr(pagetable, va0);
    80002626:	85ce                	mv	a1,s3
    80002628:	855e                	mv	a0,s7
    8000262a:	8bbff0ef          	jal	80001ee4 <walkaddr>
    if(pa0 == 0) {
    8000262e:	f569                	bnez	a0,800025f8 <copyin+0x28>
      if((pa0 = vmfault(pagetable, va0, 0)) == 0) {
    80002630:	4601                	li	a2,0
    80002632:	85ce                	mv	a1,s3
    80002634:	855e                	mv	a0,s7
    80002636:	e59ff0ef          	jal	8000248e <vmfault>
    8000263a:	fd5d                	bnez	a0,800025f8 <copyin+0x28>
         printf("[copyin] walkaddr failed: va=0x%p\n", va0);
    8000263c:	85ce                	mv	a1,s3
    8000263e:	00006517          	auipc	a0,0x6
    80002642:	63a50513          	addi	a0,a0,1594 # 80008c78 <etext+0xc78>
    80002646:	8d6fe0ef          	jal	8000071c <printf>
        return -1;
    8000264a:	557d                	li	a0,-1
    8000264c:	a011                	j	80002650 <copyin+0x80>
  return 0;
    8000264e:	4501                	li	a0,0
}
    80002650:	60a6                	ld	ra,72(sp)
    80002652:	6406                	ld	s0,64(sp)
    80002654:	74e2                	ld	s1,56(sp)
    80002656:	7942                	ld	s2,48(sp)
    80002658:	79a2                	ld	s3,40(sp)
    8000265a:	7a02                	ld	s4,32(sp)
    8000265c:	6ae2                	ld	s5,24(sp)
    8000265e:	6b42                	ld	s6,16(sp)
    80002660:	6ba2                	ld	s7,8(sp)
    80002662:	6c02                	ld	s8,0(sp)
    80002664:	6161                	addi	sp,sp,80
    80002666:	8082                	ret
  return 0;
    80002668:	4501                	li	a0,0
}
    8000266a:	8082                	ret

000000008000266c <dump_pagetable>:

void dump_pagetable(pagetable_t pagetable, int level) {
    8000266c:	7159                	addi	sp,sp,-112
    8000266e:	f486                	sd	ra,104(sp)
    80002670:	f0a2                	sd	s0,96(sp)
    80002672:	eca6                	sd	s1,88(sp)
    80002674:	e8ca                	sd	s2,80(sp)
    80002676:	e4ce                	sd	s3,72(sp)
    80002678:	e0d2                	sd	s4,64(sp)
    8000267a:	fc56                	sd	s5,56(sp)
    8000267c:	f85a                	sd	s6,48(sp)
    8000267e:	f45e                	sd	s7,40(sp)
    80002680:	f062                	sd	s8,32(sp)
    80002682:	ec66                	sd	s9,24(sp)
    80002684:	e86a                	sd	s10,16(sp)
    80002686:	e46e                	sd	s11,8(sp)
    80002688:	1880                	addi	s0,sp,112
    8000268a:	8c2e                	mv	s8,a1
  for (int i = 0; i < 512; i++) {
    8000268c:	89aa                	mv	s3,a0
    8000268e:	4901                	li	s2,0
    pte_t pte = pagetable[i];
    if (pte & PTE_V) {
      for (int j = level; j < 2; j++)
    80002690:	4c85                	li	s9,1
        printf("  ");
      printf("%d: pte %p pa %p\n", i, (void *)pte, (void *)PTE2PA(pte));
    80002692:	00006d17          	auipc	s10,0x6
    80002696:	616d0d13          	addi	s10,s10,1558 # 80008ca8 <etext+0xca8>
        printf("  ");
    8000269a:	00006b17          	auipc	s6,0x6
    8000269e:	606b0b13          	addi	s6,s6,1542 # 80008ca0 <etext+0xca0>
      for (int j = level; j < 2; j++)
    800026a2:	4a89                	li	s5,2
      if (level < 2) {
        pagetable_t next = (pagetable_t)PTE2PA(pte);
        dump_pagetable(next, level - 1);
    800026a4:	fff58d9b          	addiw	s11,a1,-1
  for (int i = 0; i < 512; i++) {
    800026a8:	20000b93          	li	s7,512
    800026ac:	a829                	j	800026c6 <dump_pagetable+0x5a>
      printf("%d: pte %p pa %p\n", i, (void *)pte, (void *)PTE2PA(pte));
    800026ae:	00aa5693          	srli	a3,s4,0xa
    800026b2:	06b2                	slli	a3,a3,0xc
    800026b4:	8652                	mv	a2,s4
    800026b6:	85ca                	mv	a1,s2
    800026b8:	856a                	mv	a0,s10
    800026ba:	862fe0ef          	jal	8000071c <printf>
  for (int i = 0; i < 512; i++) {
    800026be:	2905                	addiw	s2,s2,1 # 1001 <_entry-0x7fffefff>
    800026c0:	09a1                	addi	s3,s3,8
    800026c2:	03790e63          	beq	s2,s7,800026fe <dump_pagetable+0x92>
    pte_t pte = pagetable[i];
    800026c6:	0009ba03          	ld	s4,0(s3)
    if (pte & PTE_V) {
    800026ca:	001a7793          	andi	a5,s4,1
    800026ce:	dbe5                	beqz	a5,800026be <dump_pagetable+0x52>
      for (int j = level; j < 2; j++)
    800026d0:	fd8ccfe3          	blt	s9,s8,800026ae <dump_pagetable+0x42>
    800026d4:	84e2                	mv	s1,s8
        printf("  ");
    800026d6:	855a                	mv	a0,s6
    800026d8:	844fe0ef          	jal	8000071c <printf>
      for (int j = level; j < 2; j++)
    800026dc:	2485                	addiw	s1,s1,1
    800026de:	ff549ce3          	bne	s1,s5,800026d6 <dump_pagetable+0x6a>
      printf("%d: pte %p pa %p\n", i, (void *)pte, (void *)PTE2PA(pte));
    800026e2:	00aa5493          	srli	s1,s4,0xa
    800026e6:	04b2                	slli	s1,s1,0xc
    800026e8:	86a6                	mv	a3,s1
    800026ea:	8652                	mv	a2,s4
    800026ec:	85ca                	mv	a1,s2
    800026ee:	856a                	mv	a0,s10
    800026f0:	82cfe0ef          	jal	8000071c <printf>
        dump_pagetable(next, level - 1);
    800026f4:	85ee                	mv	a1,s11
    800026f6:	8526                	mv	a0,s1
    800026f8:	f75ff0ef          	jal	8000266c <dump_pagetable>
    800026fc:	b7c9                	j	800026be <dump_pagetable+0x52>
      }
    }
  }
}
    800026fe:	70a6                	ld	ra,104(sp)
    80002700:	7406                	ld	s0,96(sp)
    80002702:	64e6                	ld	s1,88(sp)
    80002704:	6946                	ld	s2,80(sp)
    80002706:	69a6                	ld	s3,72(sp)
    80002708:	6a06                	ld	s4,64(sp)
    8000270a:	7ae2                	ld	s5,56(sp)
    8000270c:	7b42                	ld	s6,48(sp)
    8000270e:	7ba2                	ld	s7,40(sp)
    80002710:	7c02                	ld	s8,32(sp)
    80002712:	6ce2                	ld	s9,24(sp)
    80002714:	6d42                	ld	s10,16(sp)
    80002716:	6da2                	ld	s11,8(sp)
    80002718:	6165                	addi	sp,sp,112
    8000271a:	8082                	ret

000000008000271c <dump_kernel_pagetable>:

void dump_kernel_pagetable() {
    8000271c:	1141                	addi	sp,sp,-16
    8000271e:	e406                	sd	ra,8(sp)
    80002720:	e022                	sd	s0,0(sp)
    80002722:	0800                	addi	s0,sp,16
  printf("kernel pagetable:\n");
    80002724:	00006517          	auipc	a0,0x6
    80002728:	59c50513          	addi	a0,a0,1436 # 80008cc0 <etext+0xcc0>
    8000272c:	ff1fd0ef          	jal	8000071c <printf>
  dump_pagetable(kernel_pagetable, 2);
    80002730:	4589                	li	a1,2
    80002732:	00007517          	auipc	a0,0x7
    80002736:	45653503          	ld	a0,1110(a0) # 80009b88 <kernel_pagetable>
    8000273a:	f33ff0ef          	jal	8000266c <dump_pagetable>
}
    8000273e:	60a2                	ld	ra,8(sp)
    80002740:	6402                	ld	s0,0(sp)
    80002742:	0141                	addi	sp,sp,16
    80002744:	8082                	ret

0000000080002746 <print_noff>:

extern pagetable_t kernel_pagetable;

extern char trampoline[];

void print_noff() { printf("noff: %d\n", mycpu()->noff); }
    80002746:	1141                	addi	sp,sp,-16
    80002748:	e406                	sd	ra,8(sp)
    8000274a:	e022                	sd	s0,0(sp)
    8000274c:	0800                	addi	s0,sp,16
  asm volatile("mv %0, tp" : "=r" (x) );
    8000274e:	8792                	mv	a5,tp
    80002750:	2781                	sext.w	a5,a5
    80002752:	079e                	slli	a5,a5,0x7
    80002754:	00008717          	auipc	a4,0x8
    80002758:	58c70713          	addi	a4,a4,1420 # 8000ace0 <cpus>
    8000275c:	97ba                	add	a5,a5,a4
    8000275e:	5fac                	lw	a1,120(a5)
    80002760:	00006517          	auipc	a0,0x6
    80002764:	57850513          	addi	a0,a0,1400 # 80008cd8 <etext+0xcd8>
    80002768:	fb5fd0ef          	jal	8000071c <printf>
    8000276c:	60a2                	ld	ra,8(sp)
    8000276e:	6402                	ld	s0,0(sp)
    80002770:	0141                	addi	sp,sp,16
    80002772:	8082                	ret

0000000080002774 <procinit>:
int nextpid = 1;
struct spinlock pid_lock;

struct spinlock wait_lock;

void procinit(void) {
    80002774:	7139                	addi	sp,sp,-64
    80002776:	fc06                	sd	ra,56(sp)
    80002778:	f822                	sd	s0,48(sp)
    8000277a:	f426                	sd	s1,40(sp)
    8000277c:	f04a                	sd	s2,32(sp)
    8000277e:	ec4e                	sd	s3,24(sp)
    80002780:	e852                	sd	s4,16(sp)
    80002782:	e456                	sd	s5,8(sp)
    80002784:	e05a                	sd	s6,0(sp)
    80002786:	0080                	addi	s0,sp,64
  struct proc *p;

  initlock(&pid_lock, "nextpid");
    80002788:	00006597          	auipc	a1,0x6
    8000278c:	56058593          	addi	a1,a1,1376 # 80008ce8 <etext+0xce8>
    80002790:	00009517          	auipc	a0,0x9
    80002794:	95050513          	addi	a0,a0,-1712 # 8000b0e0 <pid_lock>
    80002798:	a85fe0ef          	jal	8000121c <initlock>
  initlock(&wait_lock, "wait_lock");
    8000279c:	00006597          	auipc	a1,0x6
    800027a0:	55458593          	addi	a1,a1,1364 # 80008cf0 <etext+0xcf0>
    800027a4:	00009517          	auipc	a0,0x9
    800027a8:	95450513          	addi	a0,a0,-1708 # 8000b0f8 <wait_lock>
    800027ac:	a71fe0ef          	jal	8000121c <initlock>

  for (p = proc; p < &proc[NPROC]; p++) {
    800027b0:	00009497          	auipc	s1,0x9
    800027b4:	96048493          	addi	s1,s1,-1696 # 8000b110 <proc>
    initlock(&p->lock, "proc");
    800027b8:	00006b17          	auipc	s6,0x6
    800027bc:	548b0b13          	addi	s6,s6,1352 # 80008d00 <etext+0xd00>
    p->state = UNUSED;
    p->kstack = KSTACK((int)(p - proc));
    800027c0:	8aa6                	mv	s5,s1
    800027c2:	000a57b7          	lui	a5,0xa5
    800027c6:	fa578793          	addi	a5,a5,-91 # a4fa5 <_entry-0x7ff5b05b>
    800027ca:	07b2                	slli	a5,a5,0xc
    800027cc:	fa578793          	addi	a5,a5,-91
    800027d0:	4fa50937          	lui	s2,0x4fa50
    800027d4:	a4f90913          	addi	s2,s2,-1457 # 4fa4fa4f <_entry-0x305b05b1>
    800027d8:	1902                	slli	s2,s2,0x20
    800027da:	993e                	add	s2,s2,a5
    800027dc:	040009b7          	lui	s3,0x4000
    800027e0:	19fd                	addi	s3,s3,-1 # 3ffffff <_entry-0x7c000001>
    800027e2:	09b2                	slli	s3,s3,0xc
  for (p = proc; p < &proc[NPROC]; p++) {
    800027e4:	00009a17          	auipc	s4,0x9
    800027e8:	46ca0a13          	addi	s4,s4,1132 # 8000bc50 <bcache>
    initlock(&p->lock, "proc");
    800027ec:	85da                	mv	a1,s6
    800027ee:	8526                	mv	a0,s1
    800027f0:	a2dfe0ef          	jal	8000121c <initlock>
    p->state = UNUSED;
    800027f4:	0004ac23          	sw	zero,24(s1)
    p->kstack = KSTACK((int)(p - proc));
    800027f8:	415487b3          	sub	a5,s1,s5
    800027fc:	878d                	srai	a5,a5,0x3
    800027fe:	032787b3          	mul	a5,a5,s2
    80002802:	07b6                	slli	a5,a5,0xd
    80002804:	6709                	lui	a4,0x2
    80002806:	9fb9                	addw	a5,a5,a4
    80002808:	40f987b3          	sub	a5,s3,a5
    8000280c:	e0bc                	sd	a5,64(s1)
  for (p = proc; p < &proc[NPROC]; p++) {
    8000280e:	16848493          	addi	s1,s1,360
    80002812:	fd449de3          	bne	s1,s4,800027ec <procinit+0x78>
  }
}
    80002816:	70e2                	ld	ra,56(sp)
    80002818:	7442                	ld	s0,48(sp)
    8000281a:	74a2                	ld	s1,40(sp)
    8000281c:	7902                	ld	s2,32(sp)
    8000281e:	69e2                	ld	s3,24(sp)
    80002820:	6a42                	ld	s4,16(sp)
    80002822:	6aa2                	ld	s5,8(sp)
    80002824:	6b02                	ld	s6,0(sp)
    80002826:	6121                	addi	sp,sp,64
    80002828:	8082                	ret

000000008000282a <cpuid>:

int cpuid() {
    8000282a:	1141                	addi	sp,sp,-16
    8000282c:	e406                	sd	ra,8(sp)
    8000282e:	e022                	sd	s0,0(sp)
    80002830:	0800                	addi	s0,sp,16
    80002832:	8512                	mv	a0,tp
  int id = r_tp();
  return id;
}
    80002834:	2501                	sext.w	a0,a0
    80002836:	60a2                	ld	ra,8(sp)
    80002838:	6402                	ld	s0,0(sp)
    8000283a:	0141                	addi	sp,sp,16
    8000283c:	8082                	ret

000000008000283e <mycpu>:

struct cpu *mycpu(void) {
    8000283e:	1141                	addi	sp,sp,-16
    80002840:	e406                	sd	ra,8(sp)
    80002842:	e022                	sd	s0,0(sp)
    80002844:	0800                	addi	s0,sp,16
    80002846:	8792                	mv	a5,tp
  int id = cpuid();
  return &cpus[id];
    80002848:	2781                	sext.w	a5,a5
    8000284a:	079e                	slli	a5,a5,0x7
}
    8000284c:	00008517          	auipc	a0,0x8
    80002850:	49450513          	addi	a0,a0,1172 # 8000ace0 <cpus>
    80002854:	953e                	add	a0,a0,a5
    80002856:	60a2                	ld	ra,8(sp)
    80002858:	6402                	ld	s0,0(sp)
    8000285a:	0141                	addi	sp,sp,16
    8000285c:	8082                	ret

000000008000285e <myproc>:

struct proc *myproc(void) {
    8000285e:	1101                	addi	sp,sp,-32
    80002860:	ec06                	sd	ra,24(sp)
    80002862:	e822                	sd	s0,16(sp)
    80002864:	e426                	sd	s1,8(sp)
    80002866:	1000                	addi	s0,sp,32
  push_off();
    80002868:	921fe0ef          	jal	80001188 <push_off>
    8000286c:	8792                	mv	a5,tp
  struct cpu *c = mycpu();
  struct proc *p = c->proc;
    8000286e:	2781                	sext.w	a5,a5
    80002870:	079e                	slli	a5,a5,0x7
    80002872:	00008717          	auipc	a4,0x8
    80002876:	46e70713          	addi	a4,a4,1134 # 8000ace0 <cpus>
    8000287a:	97ba                	add	a5,a5,a4
    8000287c:	639c                	ld	a5,0(a5)
    8000287e:	84be                	mv	s1,a5
  pop_off();
    80002880:	94dfe0ef          	jal	800011cc <pop_off>
  return p;
}
    80002884:	8526                	mv	a0,s1
    80002886:	60e2                	ld	ra,24(sp)
    80002888:	6442                	ld	s0,16(sp)
    8000288a:	64a2                	ld	s1,8(sp)
    8000288c:	6105                	addi	sp,sp,32
    8000288e:	8082                	ret

0000000080002890 <forkret>:

  return pid;
  ;
}

void forkret(void) {
    80002890:	7179                	addi	sp,sp,-48
    80002892:	f406                	sd	ra,40(sp)
    80002894:	f022                	sd	s0,32(sp)
    80002896:	ec26                	sd	s1,24(sp)
    80002898:	1800                	addi	s0,sp,48
  // 直到调用fork复制该进程
  // forkret会将uservec写入到stvec寄存器
  // 这样用户态就能够通过uservec跳转回内核态
  extern char userret[];
  static int first = 1;
  struct proc *p = myproc();
    8000289a:	fc5ff0ef          	jal	8000285e <myproc>
    8000289e:	84aa                	mv	s1,a0

  release(&p->lock);
    800028a0:	a07fe0ef          	jal	800012a6 <release>

  if (first) {
    800028a4:	00007797          	auipc	a5,0x7
    800028a8:	28c7a783          	lw	a5,652(a5) # 80009b30 <first.1>
    800028ac:	cf95                	beqz	a5,800028e8 <forkret+0x58>
    // File system initialization must be run in the context of a
    // regular process (e.g., because it calls sleep), and thus cannot
    // be run from main().
    // printf("first proc:\n");
    fsinit(ROOTDEV);
    800028ae:	4505                	li	a0,1
    800028b0:	411010ef          	jal	800044c0 <fsinit>
    // printf("fsinit finished:\n");

    first = 0;
    800028b4:	00007797          	auipc	a5,0x7
    800028b8:	2607ae23          	sw	zero,636(a5) # 80009b30 <first.1>
    // ensure other cores see first=0.
    __sync_synchronize();
    800028bc:	0330000f          	fence	rw,rw

    p->trapframe->a0 = kexec("/init", (char *[]){ "/init", 0 });
    800028c0:	00006797          	auipc	a5,0x6
    800028c4:	44878793          	addi	a5,a5,1096 # 80008d08 <etext+0xd08>
    800028c8:	fcf43823          	sd	a5,-48(s0)
    800028cc:	fc043c23          	sd	zero,-40(s0)
    800028d0:	fd040593          	addi	a1,s0,-48
    800028d4:	853e                	mv	a0,a5
    800028d6:	61f020ef          	jal	800056f4 <kexec>
    800028da:	6cbc                	ld	a5,88(s1)
    800028dc:	fba8                	sd	a0,112(a5)
    // printf("kexec finished:\n");
    if (p->trapframe->a0 == -1) {
    800028de:	6cbc                	ld	a5,88(s1)
    800028e0:	7bb8                	ld	a4,112(a5)
    800028e2:	57fd                	li	a5,-1
    800028e4:	02f70d63          	beq	a4,a5,8000291e <forkret+0x8e>
  }

  // 指定该进程要执行的代码

  // return to user space, mimicing usertrap()'s return.
  prepare_return();
    800028e8:	4f5000ef          	jal	800035dc <prepare_return>
  // printf("prepare_return finished:\n");
  uint64 satp = MAKE_SATP(p->pagetable);
    800028ec:	68a8                	ld	a0,80(s1)
    800028ee:	8131                	srli	a0,a0,0xc
  // printf("set satp finished:\n");
  uint64 trampoline_userret = TRAMPOLINE + (userret - trampoline);
    800028f0:	04000737          	lui	a4,0x4000
    800028f4:	177d                	addi	a4,a4,-1 # 3ffffff <_entry-0x7c000001>
    800028f6:	0732                	slli	a4,a4,0xc
    800028f8:	00004797          	auipc	a5,0x4
    800028fc:	7a478793          	addi	a5,a5,1956 # 8000709c <userret>
    80002900:	00004697          	auipc	a3,0x4
    80002904:	70068693          	addi	a3,a3,1792 # 80007000 <_trampoline>
    80002908:	8f95                	sub	a5,a5,a3
    8000290a:	97ba                	add	a5,a5,a4
  // printf("TRAMPOLINE: %lx\n",TRAMPOLINE);
  // printf("userret: %lx\n",(uint64)userret);
  // printf("trampoline: %lx\n",(uint64)trampoline);
  // printf("trampoline_userret: %lx\n",trampoline_userret);
  ((void (*)(uint64))trampoline_userret)(satp);
    8000290c:	577d                	li	a4,-1
    8000290e:	177e                	slli	a4,a4,0x3f
    80002910:	8d59                	or	a0,a0,a4
    80002912:	9782                	jalr	a5
}
    80002914:	70a2                	ld	ra,40(sp)
    80002916:	7402                	ld	s0,32(sp)
    80002918:	64e2                	ld	s1,24(sp)
    8000291a:	6145                	addi	sp,sp,48
    8000291c:	8082                	ret
      panic("exec");
    8000291e:	00006517          	auipc	a0,0x6
    80002922:	3f250513          	addi	a0,a0,1010 # 80008d10 <etext+0xd10>
    80002926:	920fe0ef          	jal	80000a46 <panic>

000000008000292a <proc_pagetable>:
pagetable_t proc_pagetable(struct proc *p) {
    8000292a:	1101                	addi	sp,sp,-32
    8000292c:	ec06                	sd	ra,24(sp)
    8000292e:	e822                	sd	s0,16(sp)
    80002930:	e426                	sd	s1,8(sp)
    80002932:	e04a                	sd	s2,0(sp)
    80002934:	1000                	addi	s0,sp,32
    80002936:	892a                	mv	s2,a0
  pagetable = uvmcreate();
    80002938:	f8eff0ef          	jal	800020c6 <uvmcreate>
    8000293c:	84aa                	mv	s1,a0
  if (pagetable == 0)
    8000293e:	cd05                	beqz	a0,80002976 <proc_pagetable+0x4c>
  if (mappages(pagetable, TRAMPOLINE, PGSIZE, (uint64)trampoline,
    80002940:	4729                	li	a4,10
    80002942:	00004697          	auipc	a3,0x4
    80002946:	6be68693          	addi	a3,a3,1726 # 80007000 <_trampoline>
    8000294a:	6605                	lui	a2,0x1
    8000294c:	040005b7          	lui	a1,0x4000
    80002950:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80002952:	05b2                	slli	a1,a1,0xc
    80002954:	dcaff0ef          	jal	80001f1e <mappages>
    80002958:	02054663          	bltz	a0,80002984 <proc_pagetable+0x5a>
  if (mappages(pagetable, TRAPFRAME, PGSIZE, (uint64)(p->trapframe),
    8000295c:	4719                	li	a4,6
    8000295e:	05893683          	ld	a3,88(s2)
    80002962:	6605                	lui	a2,0x1
    80002964:	020005b7          	lui	a1,0x2000
    80002968:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e000001>
    8000296a:	05b6                	slli	a1,a1,0xd
    8000296c:	8526                	mv	a0,s1
    8000296e:	db0ff0ef          	jal	80001f1e <mappages>
    80002972:	00054f63          	bltz	a0,80002990 <proc_pagetable+0x66>
}
    80002976:	8526                	mv	a0,s1
    80002978:	60e2                	ld	ra,24(sp)
    8000297a:	6442                	ld	s0,16(sp)
    8000297c:	64a2                	ld	s1,8(sp)
    8000297e:	6902                	ld	s2,0(sp)
    80002980:	6105                	addi	sp,sp,32
    80002982:	8082                	ret
    uvmfree(pagetable, 0);
    80002984:	4581                	li	a1,0
    80002986:	8526                	mv	a0,s1
    80002988:	939ff0ef          	jal	800022c0 <uvmfree>
    return 0;
    8000298c:	4481                	li	s1,0
    8000298e:	b7e5                	j	80002976 <proc_pagetable+0x4c>
    uvmunmap(pagetable, TRAMPOLINE, 1, 0);
    80002990:	4681                	li	a3,0
    80002992:	4605                	li	a2,1
    80002994:	040005b7          	lui	a1,0x4000
    80002998:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    8000299a:	05b2                	slli	a1,a1,0xc
    8000299c:	8526                	mv	a0,s1
    8000299e:	f4eff0ef          	jal	800020ec <uvmunmap>
    uvmfree(pagetable, 0);
    800029a2:	4581                	li	a1,0
    800029a4:	8526                	mv	a0,s1
    800029a6:	91bff0ef          	jal	800022c0 <uvmfree>
    return 0;
    800029aa:	4481                	li	s1,0
    800029ac:	b7e9                	j	80002976 <proc_pagetable+0x4c>

00000000800029ae <proc_freepagetable>:
void proc_freepagetable(pagetable_t pagetable, uint64 sz) {
    800029ae:	1101                	addi	sp,sp,-32
    800029b0:	ec06                	sd	ra,24(sp)
    800029b2:	e822                	sd	s0,16(sp)
    800029b4:	e426                	sd	s1,8(sp)
    800029b6:	e04a                	sd	s2,0(sp)
    800029b8:	1000                	addi	s0,sp,32
    800029ba:	84aa                	mv	s1,a0
    800029bc:	892e                	mv	s2,a1
  uvmunmap(pagetable, TRAMPOLINE, 1, 0);
    800029be:	4681                	li	a3,0
    800029c0:	4605                	li	a2,1
    800029c2:	040005b7          	lui	a1,0x4000
    800029c6:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    800029c8:	05b2                	slli	a1,a1,0xc
    800029ca:	f22ff0ef          	jal	800020ec <uvmunmap>
  uvmunmap(pagetable, TRAPFRAME, 1, 0);
    800029ce:	4681                	li	a3,0
    800029d0:	4605                	li	a2,1
    800029d2:	020005b7          	lui	a1,0x2000
    800029d6:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e000001>
    800029d8:	05b6                	slli	a1,a1,0xd
    800029da:	8526                	mv	a0,s1
    800029dc:	f10ff0ef          	jal	800020ec <uvmunmap>
  uvmfree(pagetable, sz);
    800029e0:	85ca                	mv	a1,s2
    800029e2:	8526                	mv	a0,s1
    800029e4:	8ddff0ef          	jal	800022c0 <uvmfree>
}
    800029e8:	60e2                	ld	ra,24(sp)
    800029ea:	6442                	ld	s0,16(sp)
    800029ec:	64a2                	ld	s1,8(sp)
    800029ee:	6902                	ld	s2,0(sp)
    800029f0:	6105                	addi	sp,sp,32
    800029f2:	8082                	ret

00000000800029f4 <freeproc>:
static void freeproc(struct proc *p) {
    800029f4:	1101                	addi	sp,sp,-32
    800029f6:	ec06                	sd	ra,24(sp)
    800029f8:	e822                	sd	s0,16(sp)
    800029fa:	e426                	sd	s1,8(sp)
    800029fc:	1000                	addi	s0,sp,32
    800029fe:	84aa                	mv	s1,a0
  if (p->trapframe)
    80002a00:	6d28                	ld	a0,88(a0)
    80002a02:	c119                	beqz	a0,80002a08 <freeproc+0x14>
    kfree((void *)p->trapframe);
    80002a04:	df8fe0ef          	jal	80000ffc <kfree>
  p->trapframe = 0;
    80002a08:	0404bc23          	sd	zero,88(s1)
  if (p->pagetable)
    80002a0c:	68a8                	ld	a0,80(s1)
    80002a0e:	c501                	beqz	a0,80002a16 <freeproc+0x22>
    proc_freepagetable(p->pagetable, p->sz);
    80002a10:	64ac                	ld	a1,72(s1)
    80002a12:	f9dff0ef          	jal	800029ae <proc_freepagetable>
  p->pagetable = 0;
    80002a16:	0404b823          	sd	zero,80(s1)
  p->sz = 0;
    80002a1a:	0404b423          	sd	zero,72(s1)
  p->pid = 0;
    80002a1e:	0204a823          	sw	zero,48(s1)
  p->parent = 0;
    80002a22:	0204bc23          	sd	zero,56(s1)
  p->name[0] = 0;
    80002a26:	14048c23          	sb	zero,344(s1)
  p->killed = 0;
    80002a2a:	0204a423          	sw	zero,40(s1)
  p->xstate = 0;
    80002a2e:	0204a623          	sw	zero,44(s1)
  p->chan = 0;
    80002a32:	0204b023          	sd	zero,32(s1)
  p->state = UNUSED;
    80002a36:	0004ac23          	sw	zero,24(s1)
}
    80002a3a:	60e2                	ld	ra,24(sp)
    80002a3c:	6442                	ld	s0,16(sp)
    80002a3e:	64a2                	ld	s1,8(sp)
    80002a40:	6105                	addi	sp,sp,32
    80002a42:	8082                	ret

0000000080002a44 <allocpid>:
int allocpid() {
    80002a44:	1101                	addi	sp,sp,-32
    80002a46:	ec06                	sd	ra,24(sp)
    80002a48:	e822                	sd	s0,16(sp)
    80002a4a:	e426                	sd	s1,8(sp)
    80002a4c:	1000                	addi	s0,sp,32
  acquire(&pid_lock);
    80002a4e:	00008517          	auipc	a0,0x8
    80002a52:	69250513          	addi	a0,a0,1682 # 8000b0e0 <pid_lock>
    80002a56:	80dfe0ef          	jal	80001262 <acquire>
  pid = nextpid;
    80002a5a:	00007797          	auipc	a5,0x7
    80002a5e:	0da78793          	addi	a5,a5,218 # 80009b34 <nextpid>
    80002a62:	4384                	lw	s1,0(a5)
  nextpid++;
    80002a64:	0014871b          	addiw	a4,s1,1
    80002a68:	c398                	sw	a4,0(a5)
  release(&pid_lock);
    80002a6a:	00008517          	auipc	a0,0x8
    80002a6e:	67650513          	addi	a0,a0,1654 # 8000b0e0 <pid_lock>
    80002a72:	835fe0ef          	jal	800012a6 <release>
}
    80002a76:	8526                	mv	a0,s1
    80002a78:	60e2                	ld	ra,24(sp)
    80002a7a:	6442                	ld	s0,16(sp)
    80002a7c:	64a2                	ld	s1,8(sp)
    80002a7e:	6105                	addi	sp,sp,32
    80002a80:	8082                	ret

0000000080002a82 <allocproc>:

static struct proc *allocproc(void) {
    80002a82:	1101                	addi	sp,sp,-32
    80002a84:	ec06                	sd	ra,24(sp)
    80002a86:	e822                	sd	s0,16(sp)
    80002a88:	e426                	sd	s1,8(sp)
    80002a8a:	e04a                	sd	s2,0(sp)
    80002a8c:	1000                	addi	s0,sp,32
  struct proc *p;

  // 查找进程表的空闲进程
  for (p = proc; p < &proc[NPROC]; p++) {
    80002a8e:	00008497          	auipc	s1,0x8
    80002a92:	68248493          	addi	s1,s1,1666 # 8000b110 <proc>
    80002a96:	00009917          	auipc	s2,0x9
    80002a9a:	1ba90913          	addi	s2,s2,442 # 8000bc50 <bcache>
    acquire(&p->lock);
    80002a9e:	8526                	mv	a0,s1
    80002aa0:	fc2fe0ef          	jal	80001262 <acquire>
    if (p->state == UNUSED) {
    80002aa4:	4c9c                	lw	a5,24(s1)
    80002aa6:	c385                	beqz	a5,80002ac6 <allocproc+0x44>
      goto found;
    } else {
      release(&p->lock);
    80002aa8:	8526                	mv	a0,s1
    80002aaa:	ffcfe0ef          	jal	800012a6 <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    80002aae:	16848493          	addi	s1,s1,360
    80002ab2:	ff2496e3          	bne	s1,s2,80002a9e <allocproc+0x1c>
    }
  }
  return 0;
    80002ab6:	4481                	li	s1,0
  memset(&p->context, 0, sizeof(p->context));
  p->context.ra = (uint64)forkret;
  p->context.sp = p->kstack + PGSIZE;

  return p;
}
    80002ab8:	8526                	mv	a0,s1
    80002aba:	60e2                	ld	ra,24(sp)
    80002abc:	6442                	ld	s0,16(sp)
    80002abe:	64a2                	ld	s1,8(sp)
    80002ac0:	6902                	ld	s2,0(sp)
    80002ac2:	6105                	addi	sp,sp,32
    80002ac4:	8082                	ret
  p->pid = allocpid();
    80002ac6:	f7fff0ef          	jal	80002a44 <allocpid>
    80002aca:	d888                	sw	a0,48(s1)
  p->state = USED;
    80002acc:	4785                	li	a5,1
    80002ace:	cc9c                	sw	a5,24(s1)
  if ((p->trapframe = (struct trapframe *)kalloc()) == 0) {
    80002ad0:	e84fe0ef          	jal	80001154 <kalloc>
    80002ad4:	892a                	mv	s2,a0
    80002ad6:	eca8                	sd	a0,88(s1)
    80002ad8:	c905                	beqz	a0,80002b08 <allocproc+0x86>
  p->pagetable = proc_pagetable(p);
    80002ada:	8526                	mv	a0,s1
    80002adc:	e4fff0ef          	jal	8000292a <proc_pagetable>
    80002ae0:	892a                	mv	s2,a0
    80002ae2:	e8a8                	sd	a0,80(s1)
  if (p->pagetable == 0) {
    80002ae4:	c915                	beqz	a0,80002b18 <allocproc+0x96>
  memset(&p->context, 0, sizeof(p->context));
    80002ae6:	07000613          	li	a2,112
    80002aea:	4581                	li	a1,0
    80002aec:	06048513          	addi	a0,s1,96
    80002af0:	ff2fe0ef          	jal	800012e2 <memset>
  p->context.ra = (uint64)forkret;
    80002af4:	00000797          	auipc	a5,0x0
    80002af8:	d9c78793          	addi	a5,a5,-612 # 80002890 <forkret>
    80002afc:	f0bc                	sd	a5,96(s1)
  p->context.sp = p->kstack + PGSIZE;
    80002afe:	60bc                	ld	a5,64(s1)
    80002b00:	6705                	lui	a4,0x1
    80002b02:	97ba                	add	a5,a5,a4
    80002b04:	f4bc                	sd	a5,104(s1)
  return p;
    80002b06:	bf4d                	j	80002ab8 <allocproc+0x36>
    freeproc(p);
    80002b08:	8526                	mv	a0,s1
    80002b0a:	eebff0ef          	jal	800029f4 <freeproc>
    release(&p->lock);
    80002b0e:	8526                	mv	a0,s1
    80002b10:	f96fe0ef          	jal	800012a6 <release>
    return 0;
    80002b14:	84ca                	mv	s1,s2
    80002b16:	b74d                	j	80002ab8 <allocproc+0x36>
    freeproc(p);
    80002b18:	8526                	mv	a0,s1
    80002b1a:	edbff0ef          	jal	800029f4 <freeproc>
    release(&p->lock);
    80002b1e:	8526                	mv	a0,s1
    80002b20:	f86fe0ef          	jal	800012a6 <release>
    return 0;
    80002b24:	84ca                	mv	s1,s2
    80002b26:	bf49                	j	80002ab8 <allocproc+0x36>

0000000080002b28 <proc_mapstacks>:

void proc_mapstacks(pagetable_t kpgtbl) {
    80002b28:	715d                	addi	sp,sp,-80
    80002b2a:	e486                	sd	ra,72(sp)
    80002b2c:	e0a2                	sd	s0,64(sp)
    80002b2e:	fc26                	sd	s1,56(sp)
    80002b30:	f84a                	sd	s2,48(sp)
    80002b32:	f44e                	sd	s3,40(sp)
    80002b34:	f052                	sd	s4,32(sp)
    80002b36:	ec56                	sd	s5,24(sp)
    80002b38:	e85a                	sd	s6,16(sp)
    80002b3a:	e45e                	sd	s7,8(sp)
    80002b3c:	e062                	sd	s8,0(sp)
    80002b3e:	0880                	addi	s0,sp,80
    80002b40:	8a2a                	mv	s4,a0
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    80002b42:	00008497          	auipc	s1,0x8
    80002b46:	5ce48493          	addi	s1,s1,1486 # 8000b110 <proc>
    char *pa = kalloc();
    if (pa == 0)
      panic("kalloc");
    uint64 va = KSTACK((int)(p - proc));
    80002b4a:	8c26                	mv	s8,s1
    80002b4c:	000a57b7          	lui	a5,0xa5
    80002b50:	fa578793          	addi	a5,a5,-91 # a4fa5 <_entry-0x7ff5b05b>
    80002b54:	07b2                	slli	a5,a5,0xc
    80002b56:	fa578793          	addi	a5,a5,-91
    80002b5a:	4fa50937          	lui	s2,0x4fa50
    80002b5e:	a4f90913          	addi	s2,s2,-1457 # 4fa4fa4f <_entry-0x305b05b1>
    80002b62:	1902                	slli	s2,s2,0x20
    80002b64:	993e                	add	s2,s2,a5
    80002b66:	040009b7          	lui	s3,0x4000
    80002b6a:	19fd                	addi	s3,s3,-1 # 3ffffff <_entry-0x7c000001>
    80002b6c:	09b2                	slli	s3,s3,0xc
    kvmmap(kpgtbl, va, (uint64)pa, PGSIZE, PTE_R | PTE_W);
    80002b6e:	4b99                	li	s7,6
    80002b70:	6b05                	lui	s6,0x1
  for (p = proc; p < &proc[NPROC]; p++) {
    80002b72:	00009a97          	auipc	s5,0x9
    80002b76:	0dea8a93          	addi	s5,s5,222 # 8000bc50 <bcache>
    char *pa = kalloc();
    80002b7a:	ddafe0ef          	jal	80001154 <kalloc>
    80002b7e:	862a                	mv	a2,a0
    if (pa == 0)
    80002b80:	c121                	beqz	a0,80002bc0 <proc_mapstacks+0x98>
    uint64 va = KSTACK((int)(p - proc));
    80002b82:	418485b3          	sub	a1,s1,s8
    80002b86:	858d                	srai	a1,a1,0x3
    80002b88:	032585b3          	mul	a1,a1,s2
    80002b8c:	05b6                	slli	a1,a1,0xd
    80002b8e:	6789                	lui	a5,0x2
    80002b90:	9dbd                	addw	a1,a1,a5
    kvmmap(kpgtbl, va, (uint64)pa, PGSIZE, PTE_R | PTE_W);
    80002b92:	875e                	mv	a4,s7
    80002b94:	86da                	mv	a3,s6
    80002b96:	40b985b3          	sub	a1,s3,a1
    80002b9a:	8552                	mv	a0,s4
    80002b9c:	c38ff0ef          	jal	80001fd4 <kvmmap>
  for (p = proc; p < &proc[NPROC]; p++) {
    80002ba0:	16848493          	addi	s1,s1,360
    80002ba4:	fd549be3          	bne	s1,s5,80002b7a <proc_mapstacks+0x52>
  }
}
    80002ba8:	60a6                	ld	ra,72(sp)
    80002baa:	6406                	ld	s0,64(sp)
    80002bac:	74e2                	ld	s1,56(sp)
    80002bae:	7942                	ld	s2,48(sp)
    80002bb0:	79a2                	ld	s3,40(sp)
    80002bb2:	7a02                	ld	s4,32(sp)
    80002bb4:	6ae2                	ld	s5,24(sp)
    80002bb6:	6b42                	ld	s6,16(sp)
    80002bb8:	6ba2                	ld	s7,8(sp)
    80002bba:	6c02                	ld	s8,0(sp)
    80002bbc:	6161                	addi	sp,sp,80
    80002bbe:	8082                	ret
      panic("kalloc");
    80002bc0:	00006517          	auipc	a0,0x6
    80002bc4:	15850513          	addi	a0,a0,344 # 80008d18 <etext+0xd18>
    80002bc8:	e7ffd0ef          	jal	80000a46 <panic>

0000000080002bcc <userinit>:

void userinit(void) {
    80002bcc:	1101                	addi	sp,sp,-32
    80002bce:	ec06                	sd	ra,24(sp)
    80002bd0:	e822                	sd	s0,16(sp)
    80002bd2:	e426                	sd	s1,8(sp)
    80002bd4:	1000                	addi	s0,sp,32
  struct proc *p;

  p = allocproc();
    80002bd6:	eadff0ef          	jal	80002a82 <allocproc>
    80002bda:	84aa                	mv	s1,a0
  initproc = p;
    80002bdc:	00007797          	auipc	a5,0x7
    80002be0:	faa7ba23          	sd	a0,-76(a5) # 80009b90 <initproc>

  //这行代码会增加一个未释放的锁
  p->cwd=namei("/");
    80002be4:	00006517          	auipc	a0,0x6
    80002be8:	13c50513          	addi	a0,a0,316 # 80008d20 <etext+0xd20>
    80002bec:	60f010ef          	jal	800049fa <namei>
    80002bf0:	14a4b823          	sd	a0,336(s1)

  p->state = RUNNABLE;
    80002bf4:	478d                	li	a5,3
    80002bf6:	cc9c                	sw	a5,24(s1)

  release(&p->lock);
    80002bf8:	8526                	mv	a0,s1
    80002bfa:	eacfe0ef          	jal	800012a6 <release>
}
    80002bfe:	60e2                	ld	ra,24(sp)
    80002c00:	6442                	ld	s0,16(sp)
    80002c02:	64a2                	ld	s1,8(sp)
    80002c04:	6105                	addi	sp,sp,32
    80002c06:	8082                	ret

0000000080002c08 <kfork>:

int kfork(void) {
    80002c08:	7139                	addi	sp,sp,-64
    80002c0a:	fc06                	sd	ra,56(sp)
    80002c0c:	f822                	sd	s0,48(sp)
    80002c0e:	f426                	sd	s1,40(sp)
    80002c10:	e456                	sd	s5,8(sp)
    80002c12:	0080                	addi	s0,sp,64
  // 创建子进程，将父进程的相关内容复制给子进程
  int i, pid;
  struct proc *np;
  struct proc *p = myproc();
    80002c14:	c4bff0ef          	jal	8000285e <myproc>
    80002c18:	8aaa                	mv	s5,a0

  if ((np = allocproc()) == 0)
    80002c1a:	e69ff0ef          	jal	80002a82 <allocproc>
    80002c1e:	0e050a63          	beqz	a0,80002d12 <kfork+0x10a>
    80002c22:	e852                	sd	s4,16(sp)
    80002c24:	8a2a                	mv	s4,a0
  {
    return -1;
  }

  // copy parent's memory to child
  if (uvmcopy(p->pagetable, np->pagetable, p->sz) < 0) {
    80002c26:	048ab603          	ld	a2,72(s5)
    80002c2a:	692c                	ld	a1,80(a0)
    80002c2c:	050ab503          	ld	a0,80(s5)
    80002c30:	ec2ff0ef          	jal	800022f2 <uvmcopy>
    80002c34:	04054863          	bltz	a0,80002c84 <kfork+0x7c>
    80002c38:	f04a                	sd	s2,32(sp)
    80002c3a:	ec4e                	sd	s3,24(sp)
    freeproc(np);
    release(&np->lock);
    return -1;
  }

  np->sz = p->sz;
    80002c3c:	048ab783          	ld	a5,72(s5)
    80002c40:	04fa3423          	sd	a5,72(s4)

  *(np->trapframe) = *(p->trapframe);
    80002c44:	058ab683          	ld	a3,88(s5)
    80002c48:	87b6                	mv	a5,a3
    80002c4a:	058a3703          	ld	a4,88(s4)
    80002c4e:	12068693          	addi	a3,a3,288
    80002c52:	6388                	ld	a0,0(a5)
    80002c54:	678c                	ld	a1,8(a5)
    80002c56:	6b90                	ld	a2,16(a5)
    80002c58:	e308                	sd	a0,0(a4)
    80002c5a:	e70c                	sd	a1,8(a4)
    80002c5c:	eb10                	sd	a2,16(a4)
    80002c5e:	6f90                	ld	a2,24(a5)
    80002c60:	ef10                	sd	a2,24(a4)
    80002c62:	02078793          	addi	a5,a5,32
    80002c66:	02070713          	addi	a4,a4,32 # 1020 <_entry-0x7fffefe0>
    80002c6a:	fed794e3          	bne	a5,a3,80002c52 <kfork+0x4a>
  np->trapframe->a0 = 0;
    80002c6e:	058a3783          	ld	a5,88(s4)
    80002c72:	0607b823          	sd	zero,112(a5)

  // increment reference counts on open file descriptors.
  for (i = 0; i < NOFILE; i++)
    80002c76:	0d0a8493          	addi	s1,s5,208
    80002c7a:	0d0a0913          	addi	s2,s4,208
    80002c7e:	150a8993          	addi	s3,s5,336
    80002c82:	a831                	j	80002c9e <kfork+0x96>
    freeproc(np);
    80002c84:	8552                	mv	a0,s4
    80002c86:	d6fff0ef          	jal	800029f4 <freeproc>
    release(&np->lock);
    80002c8a:	8552                	mv	a0,s4
    80002c8c:	e1afe0ef          	jal	800012a6 <release>
    return -1;
    80002c90:	54fd                	li	s1,-1
    80002c92:	6a42                	ld	s4,16(sp)
    80002c94:	a885                	j	80002d04 <kfork+0xfc>
  for (i = 0; i < NOFILE; i++)
    80002c96:	04a1                	addi	s1,s1,8
    80002c98:	0921                	addi	s2,s2,8
    80002c9a:	01348963          	beq	s1,s3,80002cac <kfork+0xa4>
    if (p->ofile[i])
    80002c9e:	6088                	ld	a0,0(s1)
    80002ca0:	d97d                	beqz	a0,80002c96 <kfork+0x8e>
      np->ofile[i] = filedup(p->ofile[i]);
    80002ca2:	3c8020ef          	jal	8000506a <filedup>
    80002ca6:	00a93023          	sd	a0,0(s2)
    80002caa:	b7f5                	j	80002c96 <kfork+0x8e>
  np->cwd = idup(p->cwd);
    80002cac:	150ab503          	ld	a0,336(s5)
    80002cb0:	4e6010ef          	jal	80004196 <idup>
    80002cb4:	14aa3823          	sd	a0,336(s4)

  safestrcpy(np->name, p->name, sizeof(p->name));
    80002cb8:	4641                	li	a2,16
    80002cba:	158a8593          	addi	a1,s5,344
    80002cbe:	158a0513          	addi	a0,s4,344
    80002cc2:	f74fe0ef          	jal	80001436 <safestrcpy>

  pid = np->pid;
    80002cc6:	030a2483          	lw	s1,48(s4)

  release(&np->lock);
    80002cca:	8552                	mv	a0,s4
    80002ccc:	ddafe0ef          	jal	800012a6 <release>

  acquire(&wait_lock);
    80002cd0:	00008517          	auipc	a0,0x8
    80002cd4:	42850513          	addi	a0,a0,1064 # 8000b0f8 <wait_lock>
    80002cd8:	d8afe0ef          	jal	80001262 <acquire>
  np->parent = p;
    80002cdc:	035a3c23          	sd	s5,56(s4)
  release(&wait_lock);
    80002ce0:	00008517          	auipc	a0,0x8
    80002ce4:	41850513          	addi	a0,a0,1048 # 8000b0f8 <wait_lock>
    80002ce8:	dbefe0ef          	jal	800012a6 <release>

  acquire(&np->lock);
    80002cec:	8552                	mv	a0,s4
    80002cee:	d74fe0ef          	jal	80001262 <acquire>
  np->state = RUNNABLE;
    80002cf2:	478d                	li	a5,3
    80002cf4:	00fa2c23          	sw	a5,24(s4)
  release(&np->lock);
    80002cf8:	8552                	mv	a0,s4
    80002cfa:	dacfe0ef          	jal	800012a6 <release>

  return pid;
    80002cfe:	7902                	ld	s2,32(sp)
    80002d00:	69e2                	ld	s3,24(sp)
    80002d02:	6a42                	ld	s4,16(sp)
}
    80002d04:	8526                	mv	a0,s1
    80002d06:	70e2                	ld	ra,56(sp)
    80002d08:	7442                	ld	s0,48(sp)
    80002d0a:	74a2                	ld	s1,40(sp)
    80002d0c:	6aa2                	ld	s5,8(sp)
    80002d0e:	6121                	addi	sp,sp,64
    80002d10:	8082                	ret
    return -1;
    80002d12:	54fd                	li	s1,-1
    80002d14:	bfc5                	j	80002d04 <kfork+0xfc>

0000000080002d16 <sched>:
      wakeup(initproc);
    }
  }
}

void sched(void) {
    80002d16:	7179                	addi	sp,sp,-48
    80002d18:	f406                	sd	ra,40(sp)
    80002d1a:	f022                	sd	s0,32(sp)
    80002d1c:	ec26                	sd	s1,24(sp)
    80002d1e:	e84a                	sd	s2,16(sp)
    80002d20:	e44e                	sd	s3,8(sp)
    80002d22:	1800                	addi	s0,sp,48
  int intena;
  struct proc *p = myproc();
    80002d24:	b3bff0ef          	jal	8000285e <myproc>
    80002d28:	892a                	mv	s2,a0

  // 正常调度的前提：持有进程的锁，
  //  其他进程锁未被持有->noff==1，
  //  进程状态不为running（否则不该进行调度），
  //  中断关闭
  if (!holding(&p->lock))
    80002d2a:	d0cfe0ef          	jal	80001236 <holding>
    80002d2e:	c535                	beqz	a0,80002d9a <sched+0x84>
    80002d30:	8792                	mv	a5,tp
    panic("sched p->lock");
  if (mycpu()->noff != 1) {
    80002d32:	2781                	sext.w	a5,a5
    80002d34:	079e                	slli	a5,a5,0x7
    80002d36:	00008717          	auipc	a4,0x8
    80002d3a:	faa70713          	addi	a4,a4,-86 # 8000ace0 <cpus>
    80002d3e:	97ba                	add	a5,a5,a4
    80002d40:	5fb8                	lw	a4,120(a5)
    80002d42:	4785                	li	a5,1
    80002d44:	06f71163          	bne	a4,a5,80002da6 <sched+0x90>
    printf("noff: %d\n", mycpu()->noff);
    panic("sched locks");
  }
  if (p->state == RUNNING)
    80002d48:	01892703          	lw	a4,24(s2)
    80002d4c:	4791                	li	a5,4
    80002d4e:	08f70163          	beq	a4,a5,80002dd0 <sched+0xba>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80002d52:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80002d56:	8b89                	andi	a5,a5,2
    panic("sched running");
  if (intr_get())
    80002d58:	e3d1                	bnez	a5,80002ddc <sched+0xc6>
  asm volatile("mv %0, tp" : "=r" (x) );
    80002d5a:	8792                	mv	a5,tp
    panic("sched interruptible");

  intena = mycpu()->intena;
    80002d5c:	00008497          	auipc	s1,0x8
    80002d60:	f8448493          	addi	s1,s1,-124 # 8000ace0 <cpus>
    80002d64:	2781                	sext.w	a5,a5
    80002d66:	079e                	slli	a5,a5,0x7
    80002d68:	97a6                	add	a5,a5,s1
    80002d6a:	07c7a983          	lw	s3,124(a5)
    80002d6e:	8592                	mv	a1,tp
  swtch(&p->context, &mycpu()->context);
    80002d70:	2581                	sext.w	a1,a1
    80002d72:	059e                	slli	a1,a1,0x7
    80002d74:	05a1                	addi	a1,a1,8
    80002d76:	95a6                	add	a1,a1,s1
    80002d78:	06090513          	addi	a0,s2,96
    80002d7c:	616000ef          	jal	80003392 <swtch>
    80002d80:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    80002d82:	2781                	sext.w	a5,a5
    80002d84:	079e                	slli	a5,a5,0x7
    80002d86:	94be                	add	s1,s1,a5
    80002d88:	0734ae23          	sw	s3,124(s1)
}
    80002d8c:	70a2                	ld	ra,40(sp)
    80002d8e:	7402                	ld	s0,32(sp)
    80002d90:	64e2                	ld	s1,24(sp)
    80002d92:	6942                	ld	s2,16(sp)
    80002d94:	69a2                	ld	s3,8(sp)
    80002d96:	6145                	addi	sp,sp,48
    80002d98:	8082                	ret
    panic("sched p->lock");
    80002d9a:	00006517          	auipc	a0,0x6
    80002d9e:	f8e50513          	addi	a0,a0,-114 # 80008d28 <etext+0xd28>
    80002da2:	ca5fd0ef          	jal	80000a46 <panic>
    80002da6:	8792                	mv	a5,tp
    printf("noff: %d\n", mycpu()->noff);
    80002da8:	2781                	sext.w	a5,a5
    80002daa:	079e                	slli	a5,a5,0x7
    80002dac:	00008717          	auipc	a4,0x8
    80002db0:	f3470713          	addi	a4,a4,-204 # 8000ace0 <cpus>
    80002db4:	97ba                	add	a5,a5,a4
    80002db6:	5fac                	lw	a1,120(a5)
    80002db8:	00006517          	auipc	a0,0x6
    80002dbc:	f2050513          	addi	a0,a0,-224 # 80008cd8 <etext+0xcd8>
    80002dc0:	95dfd0ef          	jal	8000071c <printf>
    panic("sched locks");
    80002dc4:	00006517          	auipc	a0,0x6
    80002dc8:	f7450513          	addi	a0,a0,-140 # 80008d38 <etext+0xd38>
    80002dcc:	c7bfd0ef          	jal	80000a46 <panic>
    panic("sched running");
    80002dd0:	00006517          	auipc	a0,0x6
    80002dd4:	f7850513          	addi	a0,a0,-136 # 80008d48 <etext+0xd48>
    80002dd8:	c6ffd0ef          	jal	80000a46 <panic>
    panic("sched interruptible");
    80002ddc:	00006517          	auipc	a0,0x6
    80002de0:	f7c50513          	addi	a0,a0,-132 # 80008d58 <etext+0xd58>
    80002de4:	c63fd0ef          	jal	80000a46 <panic>

0000000080002de8 <killed>:
  //
  sched();
  panic("zombie exit");
}

int killed(struct proc *p) {
    80002de8:	1101                	addi	sp,sp,-32
    80002dea:	ec06                	sd	ra,24(sp)
    80002dec:	e822                	sd	s0,16(sp)
    80002dee:	e426                	sd	s1,8(sp)
    80002df0:	e04a                	sd	s2,0(sp)
    80002df2:	1000                	addi	s0,sp,32
    80002df4:	84aa                	mv	s1,a0
  int k;

  acquire(&p->lock);
    80002df6:	c6cfe0ef          	jal	80001262 <acquire>
  k = p->killed;
    80002dfa:	549c                	lw	a5,40(s1)
    80002dfc:	893e                	mv	s2,a5
  release(&p->lock);
    80002dfe:	8526                	mv	a0,s1
    80002e00:	ca6fe0ef          	jal	800012a6 <release>
  return k;
}
    80002e04:	854a                	mv	a0,s2
    80002e06:	60e2                	ld	ra,24(sp)
    80002e08:	6442                	ld	s0,16(sp)
    80002e0a:	64a2                	ld	s1,8(sp)
    80002e0c:	6902                	ld	s2,0(sp)
    80002e0e:	6105                	addi	sp,sp,32
    80002e10:	8082                	ret

0000000080002e12 <sleep>:

void sleep(void *chan, struct spinlock *lk) {
    80002e12:	7179                	addi	sp,sp,-48
    80002e14:	f406                	sd	ra,40(sp)
    80002e16:	f022                	sd	s0,32(sp)
    80002e18:	ec26                	sd	s1,24(sp)
    80002e1a:	e84a                	sd	s2,16(sp)
    80002e1c:	e44e                	sd	s3,8(sp)
    80002e1e:	1800                	addi	s0,sp,48
    80002e20:	89aa                	mv	s3,a0
    80002e22:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80002e24:	a3bff0ef          	jal	8000285e <myproc>
    80002e28:	84aa                	mv	s1,a0
  // printf("sleep called from %d\n",p->pid);

  acquire(&p->lock);
    80002e2a:	c38fe0ef          	jal	80001262 <acquire>
  release(lk);
    80002e2e:	854a                	mv	a0,s2
    80002e30:	c76fe0ef          	jal	800012a6 <release>

  p->chan = chan;
    80002e34:	0334b023          	sd	s3,32(s1)
  p->state = SLEEPING;
    80002e38:	4789                	li	a5,2
    80002e3a:	cc9c                	sw	a5,24(s1)

  sched();
    80002e3c:	edbff0ef          	jal	80002d16 <sched>

  p->chan = 0;
    80002e40:	0204b023          	sd	zero,32(s1)

  release(&p->lock);
    80002e44:	8526                	mv	a0,s1
    80002e46:	c60fe0ef          	jal	800012a6 <release>
  acquire(lk);
    80002e4a:	854a                	mv	a0,s2
    80002e4c:	c16fe0ef          	jal	80001262 <acquire>
}
    80002e50:	70a2                	ld	ra,40(sp)
    80002e52:	7402                	ld	s0,32(sp)
    80002e54:	64e2                	ld	s1,24(sp)
    80002e56:	6942                	ld	s2,16(sp)
    80002e58:	69a2                	ld	s3,8(sp)
    80002e5a:	6145                	addi	sp,sp,48
    80002e5c:	8082                	ret

0000000080002e5e <wakeup>:

void wakeup(void *chan) {
    80002e5e:	7179                	addi	sp,sp,-48
    80002e60:	f406                	sd	ra,40(sp)
    80002e62:	f022                	sd	s0,32(sp)
    80002e64:	ec26                	sd	s1,24(sp)
    80002e66:	e84a                	sd	s2,16(sp)
    80002e68:	e44e                	sd	s3,8(sp)
    80002e6a:	e052                	sd	s4,0(sp)
    80002e6c:	1800                	addi	s0,sp,48
    80002e6e:	8a2a                	mv	s4,a0
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    80002e70:	00008497          	auipc	s1,0x8
    80002e74:	2a048493          	addi	s1,s1,672 # 8000b110 <proc>
    acquire(&p->lock);
    if (p->state == SLEEPING && p->chan == chan) {
    80002e78:	4989                	li	s3,2
  for (p = proc; p < &proc[NPROC]; p++) {
    80002e7a:	00009917          	auipc	s2,0x9
    80002e7e:	dd690913          	addi	s2,s2,-554 # 8000bc50 <bcache>
    80002e82:	a801                	j	80002e92 <wakeup+0x34>
      p->state = RUNNABLE;
    }
    release(&p->lock);
    80002e84:	8526                	mv	a0,s1
    80002e86:	c20fe0ef          	jal	800012a6 <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    80002e8a:	16848493          	addi	s1,s1,360
    80002e8e:	01248e63          	beq	s1,s2,80002eaa <wakeup+0x4c>
    acquire(&p->lock);
    80002e92:	8526                	mv	a0,s1
    80002e94:	bcefe0ef          	jal	80001262 <acquire>
    if (p->state == SLEEPING && p->chan == chan) {
    80002e98:	4c9c                	lw	a5,24(s1)
    80002e9a:	ff3795e3          	bne	a5,s3,80002e84 <wakeup+0x26>
    80002e9e:	709c                	ld	a5,32(s1)
    80002ea0:	ff4792e3          	bne	a5,s4,80002e84 <wakeup+0x26>
      p->state = RUNNABLE;
    80002ea4:	478d                	li	a5,3
    80002ea6:	cc9c                	sw	a5,24(s1)
    80002ea8:	bff1                	j	80002e84 <wakeup+0x26>
  }
}
    80002eaa:	70a2                	ld	ra,40(sp)
    80002eac:	7402                	ld	s0,32(sp)
    80002eae:	64e2                	ld	s1,24(sp)
    80002eb0:	6942                	ld	s2,16(sp)
    80002eb2:	69a2                	ld	s3,8(sp)
    80002eb4:	6a02                	ld	s4,0(sp)
    80002eb6:	6145                	addi	sp,sp,48
    80002eb8:	8082                	ret

0000000080002eba <reparent>:
void reparent(struct proc *p) {
    80002eba:	7179                	addi	sp,sp,-48
    80002ebc:	f406                	sd	ra,40(sp)
    80002ebe:	f022                	sd	s0,32(sp)
    80002ec0:	ec26                	sd	s1,24(sp)
    80002ec2:	e84a                	sd	s2,16(sp)
    80002ec4:	e44e                	sd	s3,8(sp)
    80002ec6:	e052                	sd	s4,0(sp)
    80002ec8:	1800                	addi	s0,sp,48
    80002eca:	892a                	mv	s2,a0
  for (pp = proc; pp < &proc[NPROC]; pp++) {
    80002ecc:	00008497          	auipc	s1,0x8
    80002ed0:	24448493          	addi	s1,s1,580 # 8000b110 <proc>
      pp->parent = initproc;
    80002ed4:	00007a17          	auipc	s4,0x7
    80002ed8:	cbca0a13          	addi	s4,s4,-836 # 80009b90 <initproc>
  for (pp = proc; pp < &proc[NPROC]; pp++) {
    80002edc:	00009997          	auipc	s3,0x9
    80002ee0:	d7498993          	addi	s3,s3,-652 # 8000bc50 <bcache>
    80002ee4:	a029                	j	80002eee <reparent+0x34>
    80002ee6:	16848493          	addi	s1,s1,360
    80002eea:	01348b63          	beq	s1,s3,80002f00 <reparent+0x46>
    if (pp->parent == p) {
    80002eee:	7c9c                	ld	a5,56(s1)
    80002ef0:	ff279be3          	bne	a5,s2,80002ee6 <reparent+0x2c>
      pp->parent = initproc;
    80002ef4:	000a3503          	ld	a0,0(s4)
    80002ef8:	fc88                	sd	a0,56(s1)
      wakeup(initproc);
    80002efa:	f65ff0ef          	jal	80002e5e <wakeup>
    80002efe:	b7e5                	j	80002ee6 <reparent+0x2c>
}
    80002f00:	70a2                	ld	ra,40(sp)
    80002f02:	7402                	ld	s0,32(sp)
    80002f04:	64e2                	ld	s1,24(sp)
    80002f06:	6942                	ld	s2,16(sp)
    80002f08:	69a2                	ld	s3,8(sp)
    80002f0a:	6a02                	ld	s4,0(sp)
    80002f0c:	6145                	addi	sp,sp,48
    80002f0e:	8082                	ret

0000000080002f10 <kexit>:
void kexit(int status) {
    80002f10:	7179                	addi	sp,sp,-48
    80002f12:	f406                	sd	ra,40(sp)
    80002f14:	f022                	sd	s0,32(sp)
    80002f16:	ec26                	sd	s1,24(sp)
    80002f18:	e84a                	sd	s2,16(sp)
    80002f1a:	e44e                	sd	s3,8(sp)
    80002f1c:	e052                	sd	s4,0(sp)
    80002f1e:	1800                	addi	s0,sp,48
    80002f20:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    80002f22:	93dff0ef          	jal	8000285e <myproc>
    80002f26:	89aa                	mv	s3,a0
  if (p == initproc) {
    80002f28:	00007797          	auipc	a5,0x7
    80002f2c:	c687b783          	ld	a5,-920(a5) # 80009b90 <initproc>
    80002f30:	0d050493          	addi	s1,a0,208
    80002f34:	15050913          	addi	s2,a0,336
    80002f38:	00a79b63          	bne	a5,a0,80002f4e <kexit+0x3e>
    panic("init exiting:should not exit first proc\n");
    80002f3c:	00006517          	auipc	a0,0x6
    80002f40:	e3450513          	addi	a0,a0,-460 # 80008d70 <etext+0xd70>
    80002f44:	b03fd0ef          	jal	80000a46 <panic>
  for (int fd = 0; fd < NOFILE; fd++) {
    80002f48:	04a1                	addi	s1,s1,8
    80002f4a:	01248963          	beq	s1,s2,80002f5c <kexit+0x4c>
    if (p->ofile[fd]) {
    80002f4e:	6088                	ld	a0,0(s1)
    80002f50:	dd65                	beqz	a0,80002f48 <kexit+0x38>
      fileclose(f);
    80002f52:	15e020ef          	jal	800050b0 <fileclose>
      p->ofile[fd] = 0;
    80002f56:	0004b023          	sd	zero,0(s1)
    80002f5a:	b7fd                	j	80002f48 <kexit+0x38>
  begin_op();
    80002f5c:	4a1010ef          	jal	80004bfc <begin_op>
  iput(p->cwd);
    80002f60:	1509b503          	ld	a0,336(s3)
    80002f64:	3ea010ef          	jal	8000434e <iput>
  end_op();
    80002f68:	505010ef          	jal	80004c6c <end_op>
  p->cwd = 0;
    80002f6c:	1409b823          	sd	zero,336(s3)
  acquire(&wait_lock);
    80002f70:	00008517          	auipc	a0,0x8
    80002f74:	18850513          	addi	a0,a0,392 # 8000b0f8 <wait_lock>
    80002f78:	aeafe0ef          	jal	80001262 <acquire>
  reparent(p);
    80002f7c:	854e                	mv	a0,s3
    80002f7e:	f3dff0ef          	jal	80002eba <reparent>
  wakeup(p->parent);
    80002f82:	0389b503          	ld	a0,56(s3)
    80002f86:	ed9ff0ef          	jal	80002e5e <wakeup>
  acquire(&p->lock);
    80002f8a:	854e                	mv	a0,s3
    80002f8c:	ad6fe0ef          	jal	80001262 <acquire>
  p->xstate = status;
    80002f90:	0349a623          	sw	s4,44(s3)
  p->state = ZOMBIE;
    80002f94:	4795                	li	a5,5
    80002f96:	00f9ac23          	sw	a5,24(s3)
  release(&wait_lock);
    80002f9a:	00008517          	auipc	a0,0x8
    80002f9e:	15e50513          	addi	a0,a0,350 # 8000b0f8 <wait_lock>
    80002fa2:	b04fe0ef          	jal	800012a6 <release>
  sched();
    80002fa6:	d71ff0ef          	jal	80002d16 <sched>
  panic("zombie exit");
    80002faa:	00006517          	auipc	a0,0x6
    80002fae:	df650513          	addi	a0,a0,-522 # 80008da0 <etext+0xda0>
    80002fb2:	a95fd0ef          	jal	80000a46 <panic>

0000000080002fb6 <kwait>:

// kwait(&xstate)，像这样调用，addr是要写入的子进程退出状态的地址
int kwait(uint64 addr) {
    80002fb6:	715d                	addi	sp,sp,-80
    80002fb8:	e486                	sd	ra,72(sp)
    80002fba:	e0a2                	sd	s0,64(sp)
    80002fbc:	fc26                	sd	s1,56(sp)
    80002fbe:	f84a                	sd	s2,48(sp)
    80002fc0:	f44e                	sd	s3,40(sp)
    80002fc2:	f052                	sd	s4,32(sp)
    80002fc4:	ec56                	sd	s5,24(sp)
    80002fc6:	e85a                	sd	s6,16(sp)
    80002fc8:	e45e                	sd	s7,8(sp)
    80002fca:	0880                	addi	s0,sp,80
    80002fcc:	8baa                	mv	s7,a0
  struct proc *pp;
  int havekids, pid;
  struct proc *p = myproc();
    80002fce:	891ff0ef          	jal	8000285e <myproc>
    80002fd2:	892a                	mv	s2,a0

  acquire(&wait_lock);
    80002fd4:	00008517          	auipc	a0,0x8
    80002fd8:	12450513          	addi	a0,a0,292 # 8000b0f8 <wait_lock>
    80002fdc:	a86fe0ef          	jal	80001262 <acquire>
    for (pp = proc; pp < &proc[NPROC]; pp++) {
      if (pp->parent == p) {
        acquire(&pp->lock);

        havekids = 1;
        if (pp->state == ZOMBIE) {
    80002fe0:	4a15                	li	s4,5
        havekids = 1;
    80002fe2:	4a85                	li	s5,1
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    80002fe4:	00009997          	auipc	s3,0x9
    80002fe8:	c6c98993          	addi	s3,s3,-916 # 8000bc50 <bcache>
    }
    if (!havekids || killed(p)) {
      release(&wait_lock);
      return -1;
    }
    sleep(p, &wait_lock);
    80002fec:	00008b17          	auipc	s6,0x8
    80002ff0:	10cb0b13          	addi	s6,s6,268 # 8000b0f8 <wait_lock>
    80002ff4:	a869                	j	8000308e <kwait+0xd8>
          pid = pp->pid;
    80002ff6:	0304a983          	lw	s3,48(s1)
          if (addr != 0 && (copyout(p->pagetable, addr, (char *)&pp->xstate,
    80002ffa:	000b8c63          	beqz	s7,80003012 <kwait+0x5c>
    80002ffe:	4691                	li	a3,4
    80003000:	02c48613          	addi	a2,s1,44
    80003004:	85de                	mv	a1,s7
    80003006:	05093503          	ld	a0,80(s2)
    8000300a:	d08ff0ef          	jal	80002512 <copyout>
    8000300e:	02054a63          	bltz	a0,80003042 <kwait+0x8c>
          freeproc(pp);
    80003012:	8526                	mv	a0,s1
    80003014:	9e1ff0ef          	jal	800029f4 <freeproc>
          release(&pp->lock);
    80003018:	8526                	mv	a0,s1
    8000301a:	a8cfe0ef          	jal	800012a6 <release>
          release(&wait_lock);
    8000301e:	00008517          	auipc	a0,0x8
    80003022:	0da50513          	addi	a0,a0,218 # 8000b0f8 <wait_lock>
    80003026:	a80fe0ef          	jal	800012a6 <release>
  }
}
    8000302a:	854e                	mv	a0,s3
    8000302c:	60a6                	ld	ra,72(sp)
    8000302e:	6406                	ld	s0,64(sp)
    80003030:	74e2                	ld	s1,56(sp)
    80003032:	7942                	ld	s2,48(sp)
    80003034:	79a2                	ld	s3,40(sp)
    80003036:	7a02                	ld	s4,32(sp)
    80003038:	6ae2                	ld	s5,24(sp)
    8000303a:	6b42                	ld	s6,16(sp)
    8000303c:	6ba2                	ld	s7,8(sp)
    8000303e:	6161                	addi	sp,sp,80
    80003040:	8082                	ret
            release(&pp->lock);
    80003042:	8526                	mv	a0,s1
    80003044:	a62fe0ef          	jal	800012a6 <release>
            release(&wait_lock);
    80003048:	00008517          	auipc	a0,0x8
    8000304c:	0b050513          	addi	a0,a0,176 # 8000b0f8 <wait_lock>
    80003050:	a56fe0ef          	jal	800012a6 <release>
            return -1;
    80003054:	59fd                	li	s3,-1
    80003056:	bfd1                	j	8000302a <kwait+0x74>
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    80003058:	16848493          	addi	s1,s1,360
    8000305c:	03348063          	beq	s1,s3,8000307c <kwait+0xc6>
      if (pp->parent == p) {
    80003060:	7c9c                	ld	a5,56(s1)
    80003062:	ff279be3          	bne	a5,s2,80003058 <kwait+0xa2>
        acquire(&pp->lock);
    80003066:	8526                	mv	a0,s1
    80003068:	9fafe0ef          	jal	80001262 <acquire>
        if (pp->state == ZOMBIE) {
    8000306c:	4c9c                	lw	a5,24(s1)
    8000306e:	f94784e3          	beq	a5,s4,80002ff6 <kwait+0x40>
        release(&pp->lock);
    80003072:	8526                	mv	a0,s1
    80003074:	a32fe0ef          	jal	800012a6 <release>
        havekids = 1;
    80003078:	8756                	mv	a4,s5
    8000307a:	bff9                	j	80003058 <kwait+0xa2>
    if (!havekids || killed(p)) {
    8000307c:	cf19                	beqz	a4,8000309a <kwait+0xe4>
    8000307e:	854a                	mv	a0,s2
    80003080:	d69ff0ef          	jal	80002de8 <killed>
    80003084:	e919                	bnez	a0,8000309a <kwait+0xe4>
    sleep(p, &wait_lock);
    80003086:	85da                	mv	a1,s6
    80003088:	854a                	mv	a0,s2
    8000308a:	d89ff0ef          	jal	80002e12 <sleep>
    havekids = 0;
    8000308e:	4701                	li	a4,0
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    80003090:	00008497          	auipc	s1,0x8
    80003094:	08048493          	addi	s1,s1,128 # 8000b110 <proc>
    80003098:	b7e1                	j	80003060 <kwait+0xaa>
      release(&wait_lock);
    8000309a:	00008517          	auipc	a0,0x8
    8000309e:	05e50513          	addi	a0,a0,94 # 8000b0f8 <wait_lock>
    800030a2:	a04fe0ef          	jal	800012a6 <release>
      return -1;
    800030a6:	59fd                	li	s3,-1
    800030a8:	b749                	j	8000302a <kwait+0x74>

00000000800030aa <yield>:

void yield(void) {
    800030aa:	1101                	addi	sp,sp,-32
    800030ac:	ec06                	sd	ra,24(sp)
    800030ae:	e822                	sd	s0,16(sp)
    800030b0:	e426                	sd	s1,8(sp)
    800030b2:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    800030b4:	faaff0ef          	jal	8000285e <myproc>
    800030b8:	84aa                	mv	s1,a0

  acquire(&p->lock);
    800030ba:	9a8fe0ef          	jal	80001262 <acquire>
  p->state = RUNNABLE;
    800030be:	478d                	li	a5,3
    800030c0:	cc9c                	sw	a5,24(s1)

 // printf("yield called from proc: %d\n", p->pid);

  sched();
    800030c2:	c55ff0ef          	jal	80002d16 <sched>
  release(&p->lock);
    800030c6:	8526                	mv	a0,s1
    800030c8:	9defe0ef          	jal	800012a6 <release>
}
    800030cc:	60e2                	ld	ra,24(sp)
    800030ce:	6442                	ld	s0,16(sp)
    800030d0:	64a2                	ld	s1,8(sp)
    800030d2:	6105                	addi	sp,sp,32
    800030d4:	8082                	ret

00000000800030d6 <scheduler>:

void scheduler(void) {
    800030d6:	715d                	addi	sp,sp,-80
    800030d8:	e486                	sd	ra,72(sp)
    800030da:	e0a2                	sd	s0,64(sp)
    800030dc:	fc26                	sd	s1,56(sp)
    800030de:	f84a                	sd	s2,48(sp)
    800030e0:	f44e                	sd	s3,40(sp)
    800030e2:	f052                	sd	s4,32(sp)
    800030e4:	ec56                	sd	s5,24(sp)
    800030e6:	e85a                	sd	s6,16(sp)
    800030e8:	e45e                	sd	s7,8(sp)
    800030ea:	e062                	sd	s8,0(sp)
    800030ec:	0880                	addi	s0,sp,80
    800030ee:	8792                	mv	a5,tp
  int id = r_tp();
    800030f0:	2781                	sext.w	a5,a5
  struct proc *p;
  struct cpu *c = mycpu();

  c->proc = 0;
    800030f2:	00008a97          	auipc	s5,0x8
    800030f6:	beea8a93          	addi	s5,s5,-1042 # 8000ace0 <cpus>
    800030fa:	00779713          	slli	a4,a5,0x7
    800030fe:	00ea86b3          	add	a3,s5,a4
    80003102:	0006b023          	sd	zero,0(a3)
        p->state = RUNNING;
        c->proc = p;

        // 因为swtch会交换ra寄存器，所以ret返回到的就是对应进程的ra，而不是回到scheduler
        // sched函数会把c->context加载回寄存器，使得ret返回到scheduler中继续执行
        swtch(&c->context, &p->context);
    80003106:	0721                	addi	a4,a4,8
    80003108:	9aba                	add	s5,s5,a4
        p->state = RUNNING;
    8000310a:	4b91                	li	s7,4
        c->proc = p;
    8000310c:	8a36                	mv	s4,a3
        //printf("back to scheduler\n");

        c->proc = 0;
        found = 1;
    8000310e:	4b05                	li	s6,1
    80003110:	a83d                	j	8000314e <scheduler+0x78>
        p->state = RUNNING;
    80003112:	0174ac23          	sw	s7,24(s1)
        c->proc = p;
    80003116:	009a3023          	sd	s1,0(s4)
        swtch(&c->context, &p->context);
    8000311a:	06048593          	addi	a1,s1,96
    8000311e:	8556                	mv	a0,s5
    80003120:	272000ef          	jal	80003392 <swtch>
        c->proc = 0;
    80003124:	000a3023          	sd	zero,0(s4)
        found = 1;
    80003128:	8c5a                	mv	s8,s6
      }
      release(&p->lock);
    8000312a:	8526                	mv	a0,s1
    8000312c:	97afe0ef          	jal	800012a6 <release>
    for (p = proc; p < &proc[NPROC]; p++) {
    80003130:	16848493          	addi	s1,s1,360
    80003134:	01248963          	beq	s1,s2,80003146 <scheduler+0x70>
      acquire(&p->lock);
    80003138:	8526                	mv	a0,s1
    8000313a:	928fe0ef          	jal	80001262 <acquire>
      if (p->state == RUNNABLE) {
    8000313e:	4c9c                	lw	a5,24(s1)
    80003140:	ff3795e3          	bne	a5,s3,8000312a <scheduler+0x54>
    80003144:	b7f9                	j	80003112 <scheduler+0x3c>
    }

    if (found == 0) {
    80003146:	000c1463          	bnez	s8,8000314e <scheduler+0x78>
      asm volatile("wfi");
    8000314a:	10500073          	wfi
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8000314e:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    80003152:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80003156:	10079073          	csrw	sstatus,a5
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8000315a:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    8000315e:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80003160:	10079073          	csrw	sstatus,a5
    int found = 0;
    80003164:	4c01                	li	s8,0
    for (p = proc; p < &proc[NPROC]; p++) {
    80003166:	00008497          	auipc	s1,0x8
    8000316a:	faa48493          	addi	s1,s1,-86 # 8000b110 <proc>
      if (p->state == RUNNABLE) {
    8000316e:	498d                	li	s3,3
    for (p = proc; p < &proc[NPROC]; p++) {
    80003170:	00009917          	auipc	s2,0x9
    80003174:	ae090913          	addi	s2,s2,-1312 # 8000bc50 <bcache>
    80003178:	b7c1                	j	80003138 <scheduler+0x62>

000000008000317a <setkilled>:
// void exit_process(int status) // 终止当前进程
// {}
// int wait_process(int *status) // 等待子进程
// {}

void setkilled(struct proc *p) {
    8000317a:	1101                	addi	sp,sp,-32
    8000317c:	ec06                	sd	ra,24(sp)
    8000317e:	e822                	sd	s0,16(sp)
    80003180:	e426                	sd	s1,8(sp)
    80003182:	1000                	addi	s0,sp,32
    80003184:	84aa                	mv	s1,a0
  acquire(&p->lock);
    80003186:	8dcfe0ef          	jal	80001262 <acquire>
  p->killed = 1;
    8000318a:	4785                	li	a5,1
    8000318c:	d49c                	sw	a5,40(s1)
  release(&p->lock);
    8000318e:	8526                	mv	a0,s1
    80003190:	916fe0ef          	jal	800012a6 <release>
}
    80003194:	60e2                	ld	ra,24(sp)
    80003196:	6442                	ld	s0,16(sp)
    80003198:	64a2                	ld	s1,8(sp)
    8000319a:	6105                	addi	sp,sp,32
    8000319c:	8082                	ret

000000008000319e <kkill>:

int kkill(int pid) {
    8000319e:	7179                	addi	sp,sp,-48
    800031a0:	f406                	sd	ra,40(sp)
    800031a2:	f022                	sd	s0,32(sp)
    800031a4:	ec26                	sd	s1,24(sp)
    800031a6:	e84a                	sd	s2,16(sp)
    800031a8:	e44e                	sd	s3,8(sp)
    800031aa:	1800                	addi	s0,sp,48
    800031ac:	892a                	mv	s2,a0
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    800031ae:	00008497          	auipc	s1,0x8
    800031b2:	f6248493          	addi	s1,s1,-158 # 8000b110 <proc>
    800031b6:	00009997          	auipc	s3,0x9
    800031ba:	a9a98993          	addi	s3,s3,-1382 # 8000bc50 <bcache>
    acquire(&p->lock);
    800031be:	8526                	mv	a0,s1
    800031c0:	8a2fe0ef          	jal	80001262 <acquire>
    if (p->pid == pid) {
    800031c4:	589c                	lw	a5,48(s1)
    800031c6:	03278163          	beq	a5,s2,800031e8 <kkill+0x4a>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    800031ca:	8526                	mv	a0,s1
    800031cc:	8dafe0ef          	jal	800012a6 <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    800031d0:	16848493          	addi	s1,s1,360
    800031d4:	ff3495e3          	bne	s1,s3,800031be <kkill+0x20>
  }
  return -1;
    800031d8:	557d                	li	a0,-1
}
    800031da:	70a2                	ld	ra,40(sp)
    800031dc:	7402                	ld	s0,32(sp)
    800031de:	64e2                	ld	s1,24(sp)
    800031e0:	6942                	ld	s2,16(sp)
    800031e2:	69a2                	ld	s3,8(sp)
    800031e4:	6145                	addi	sp,sp,48
    800031e6:	8082                	ret
      p->killed = 1;
    800031e8:	4785                	li	a5,1
    800031ea:	d49c                	sw	a5,40(s1)
      if (p->state == SLEEPING) {
    800031ec:	4c98                	lw	a4,24(s1)
    800031ee:	4789                	li	a5,2
    800031f0:	00f70763          	beq	a4,a5,800031fe <kkill+0x60>
      release(&p->lock);
    800031f4:	8526                	mv	a0,s1
    800031f6:	8b0fe0ef          	jal	800012a6 <release>
      return 0;
    800031fa:	4501                	li	a0,0
    800031fc:	bff9                	j	800031da <kkill+0x3c>
        p->state = RUNNABLE;
    800031fe:	478d                	li	a5,3
    80003200:	cc9c                	sw	a5,24(s1)
    80003202:	bfcd                	j	800031f4 <kkill+0x56>

0000000080003204 <procdump>:

void procdump(void) {
    80003204:	715d                	addi	sp,sp,-80
    80003206:	e486                	sd	ra,72(sp)
    80003208:	e0a2                	sd	s0,64(sp)
    8000320a:	fc26                	sd	s1,56(sp)
    8000320c:	f84a                	sd	s2,48(sp)
    8000320e:	f44e                	sd	s3,40(sp)
    80003210:	f052                	sd	s4,32(sp)
    80003212:	ec56                	sd	s5,24(sp)
    80003214:	e85a                	sd	s6,16(sp)
    80003216:	e45e                	sd	s7,8(sp)
    80003218:	0880                	addi	s0,sp,80
      [UNUSED] "unused",   [USED] "used",      [SLEEPING] "sleep ",
      [RUNNABLE] "runble", [RUNNING] "run   ", [ZOMBIE] "zombie"};
  struct proc *p;
  char *state;

  printf("\n");
    8000321a:	00005517          	auipc	a0,0x5
    8000321e:	45650513          	addi	a0,a0,1110 # 80008670 <etext+0x670>
    80003222:	cfafd0ef          	jal	8000071c <printf>
  for (p = proc; p < &proc[NPROC]; p++) {
    80003226:	00008497          	auipc	s1,0x8
    8000322a:	04248493          	addi	s1,s1,66 # 8000b268 <proc+0x158>
    8000322e:	00009917          	auipc	s2,0x9
    80003232:	b7a90913          	addi	s2,s2,-1158 # 8000bda8 <bcache+0x158>
    if (p->state == UNUSED)
      continue;
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80003236:	4b15                	li	s6,5
      state = states[p->state];
    else
      state = "???";
    80003238:	00006a97          	auipc	s5,0x6
    8000323c:	b78a8a93          	addi	s5,s5,-1160 # 80008db0 <etext+0xdb0>
    printf("%d %s %s", p->pid, state, p->name);
    80003240:	00006a17          	auipc	s4,0x6
    80003244:	b78a0a13          	addi	s4,s4,-1160 # 80008db8 <etext+0xdb8>
    printf("\n");
    80003248:	00005997          	auipc	s3,0x5
    8000324c:	42898993          	addi	s3,s3,1064 # 80008670 <etext+0x670>
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80003250:	00006b97          	auipc	s7,0x6
    80003254:	7c8b8b93          	addi	s7,s7,1992 # 80009a18 <states.0>
    80003258:	a829                	j	80003272 <procdump+0x6e>
    printf("%d %s %s", p->pid, state, p->name);
    8000325a:	ed86a583          	lw	a1,-296(a3)
    8000325e:	8552                	mv	a0,s4
    80003260:	cbcfd0ef          	jal	8000071c <printf>
    printf("\n");
    80003264:	854e                	mv	a0,s3
    80003266:	cb6fd0ef          	jal	8000071c <printf>
  for (p = proc; p < &proc[NPROC]; p++) {
    8000326a:	16848493          	addi	s1,s1,360
    8000326e:	03248563          	beq	s1,s2,80003298 <procdump+0x94>
    if (p->state == UNUSED)
    80003272:	86a6                	mv	a3,s1
    80003274:	ec04a783          	lw	a5,-320(s1)
    80003278:	dbed                	beqz	a5,8000326a <procdump+0x66>
      state = "???";
    8000327a:	8656                	mv	a2,s5
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    8000327c:	fcfb6fe3          	bltu	s6,a5,8000325a <procdump+0x56>
    80003280:	02079713          	slli	a4,a5,0x20
    80003284:	01d75793          	srli	a5,a4,0x1d
    80003288:	97de                	add	a5,a5,s7
    8000328a:	6390                	ld	a2,0(a5)
    8000328c:	f679                	bnez	a2,8000325a <procdump+0x56>
      state = "???";
    8000328e:	00006617          	auipc	a2,0x6
    80003292:	b2260613          	addi	a2,a2,-1246 # 80008db0 <etext+0xdb0>
    80003296:	b7d1                	j	8000325a <procdump+0x56>
  }
}
    80003298:	60a6                	ld	ra,72(sp)
    8000329a:	6406                	ld	s0,64(sp)
    8000329c:	74e2                	ld	s1,56(sp)
    8000329e:	7942                	ld	s2,48(sp)
    800032a0:	79a2                	ld	s3,40(sp)
    800032a2:	7a02                	ld	s4,32(sp)
    800032a4:	6ae2                	ld	s5,24(sp)
    800032a6:	6b42                	ld	s6,16(sp)
    800032a8:	6ba2                	ld	s7,8(sp)
    800032aa:	6161                	addi	sp,sp,80
    800032ac:	8082                	ret

00000000800032ae <either_copyout>:

// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int either_copyout(int user_dst, uint64 dst, void *src, uint64 len) {
    800032ae:	7179                	addi	sp,sp,-48
    800032b0:	f406                	sd	ra,40(sp)
    800032b2:	f022                	sd	s0,32(sp)
    800032b4:	ec26                	sd	s1,24(sp)
    800032b6:	e84a                	sd	s2,16(sp)
    800032b8:	e44e                	sd	s3,8(sp)
    800032ba:	e052                	sd	s4,0(sp)
    800032bc:	1800                	addi	s0,sp,48
    800032be:	84aa                	mv	s1,a0
    800032c0:	8a2e                	mv	s4,a1
    800032c2:	89b2                	mv	s3,a2
    800032c4:	8936                	mv	s2,a3
  struct proc *p = myproc();
    800032c6:	d98ff0ef          	jal	8000285e <myproc>
  if (user_dst) {
    800032ca:	cc99                	beqz	s1,800032e8 <either_copyout+0x3a>
    return copyout(p->pagetable, dst, src, len);
    800032cc:	86ca                	mv	a3,s2
    800032ce:	864e                	mv	a2,s3
    800032d0:	85d2                	mv	a1,s4
    800032d2:	6928                	ld	a0,80(a0)
    800032d4:	a3eff0ef          	jal	80002512 <copyout>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    800032d8:	70a2                	ld	ra,40(sp)
    800032da:	7402                	ld	s0,32(sp)
    800032dc:	64e2                	ld	s1,24(sp)
    800032de:	6942                	ld	s2,16(sp)
    800032e0:	69a2                	ld	s3,8(sp)
    800032e2:	6a02                	ld	s4,0(sp)
    800032e4:	6145                	addi	sp,sp,48
    800032e6:	8082                	ret
    memmove((char *)dst, src, len);
    800032e8:	0009061b          	sext.w	a2,s2
    800032ec:	85ce                	mv	a1,s3
    800032ee:	8552                	mv	a0,s4
    800032f0:	852fe0ef          	jal	80001342 <memmove>
    return 0;
    800032f4:	8526                	mv	a0,s1
    800032f6:	b7cd                	j	800032d8 <either_copyout+0x2a>

00000000800032f8 <either_copyin>:

// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int either_copyin(void *dst, int user_src, uint64 src, uint64 len) {
    800032f8:	7179                	addi	sp,sp,-48
    800032fa:	f406                	sd	ra,40(sp)
    800032fc:	f022                	sd	s0,32(sp)
    800032fe:	ec26                	sd	s1,24(sp)
    80003300:	e84a                	sd	s2,16(sp)
    80003302:	e44e                	sd	s3,8(sp)
    80003304:	e052                	sd	s4,0(sp)
    80003306:	1800                	addi	s0,sp,48
    80003308:	8a2a                	mv	s4,a0
    8000330a:	84ae                	mv	s1,a1
    8000330c:	89b2                	mv	s3,a2
    8000330e:	8936                	mv	s2,a3
  struct proc *p = myproc();
    80003310:	d4eff0ef          	jal	8000285e <myproc>
  if (user_src) {
    80003314:	cc99                	beqz	s1,80003332 <either_copyin+0x3a>
    return copyin(p->pagetable, dst, src, len);
    80003316:	86ca                	mv	a3,s2
    80003318:	864e                	mv	a2,s3
    8000331a:	85d2                	mv	a1,s4
    8000331c:	6928                	ld	a0,80(a0)
    8000331e:	ab2ff0ef          	jal	800025d0 <copyin>
  } else {
    memmove(dst, (char *)src, len);
    return 0;
  }
}
    80003322:	70a2                	ld	ra,40(sp)
    80003324:	7402                	ld	s0,32(sp)
    80003326:	64e2                	ld	s1,24(sp)
    80003328:	6942                	ld	s2,16(sp)
    8000332a:	69a2                	ld	s3,8(sp)
    8000332c:	6a02                	ld	s4,0(sp)
    8000332e:	6145                	addi	sp,sp,48
    80003330:	8082                	ret
    memmove(dst, (char *)src, len);
    80003332:	0009061b          	sext.w	a2,s2
    80003336:	85ce                	mv	a1,s3
    80003338:	8552                	mv	a0,s4
    8000333a:	808fe0ef          	jal	80001342 <memmove>
    return 0;
    8000333e:	8526                	mv	a0,s1
    80003340:	b7cd                	j	80003322 <either_copyin+0x2a>

0000000080003342 <growproc>:

// Shrink user memory by n bytes.
// Return 0 on success, -1 on failure.
int
growproc(int n)
{
    80003342:	1101                	addi	sp,sp,-32
    80003344:	ec06                	sd	ra,24(sp)
    80003346:	e822                	sd	s0,16(sp)
    80003348:	e426                	sd	s1,8(sp)
    8000334a:	e04a                	sd	s2,0(sp)
    8000334c:	1000                	addi	s0,sp,32
    8000334e:	892a                	mv	s2,a0
  uint64 sz;
  struct proc *p = myproc();
    80003350:	d0eff0ef          	jal	8000285e <myproc>
    80003354:	84aa                	mv	s1,a0

  sz = p->sz;
    80003356:	652c                	ld	a1,72(a0)
  if(n > 0){
    80003358:	01204c63          	bgtz	s2,80003370 <growproc+0x2e>
    if((sz = uvmalloc(p->pagetable, sz, sz + n, PTE_W)) == 0) {
      return -1;
    }
  } else if(n < 0){
    8000335c:	02094463          	bltz	s2,80003384 <growproc+0x42>
    sz = uvmdealloc(p->pagetable, sz, sz + n);
  }
  p->sz = sz;
    80003360:	e4ac                	sd	a1,72(s1)
  return 0;
    80003362:	4501                	li	a0,0
    80003364:	60e2                	ld	ra,24(sp)
    80003366:	6442                	ld	s0,16(sp)
    80003368:	64a2                	ld	s1,8(sp)
    8000336a:	6902                	ld	s2,0(sp)
    8000336c:	6105                	addi	sp,sp,32
    8000336e:	8082                	ret
    if((sz = uvmalloc(p->pagetable, sz, sz + n, PTE_W)) == 0) {
    80003370:	4691                	li	a3,4
    80003372:	00b90633          	add	a2,s2,a1
    80003376:	6928                	ld	a0,80(a0)
    80003378:	e43fe0ef          	jal	800021ba <uvmalloc>
    8000337c:	85aa                	mv	a1,a0
    8000337e:	f16d                	bnez	a0,80003360 <growproc+0x1e>
      return -1;
    80003380:	557d                	li	a0,-1
    80003382:	b7cd                	j	80003364 <growproc+0x22>
    sz = uvmdealloc(p->pagetable, sz, sz + n);
    80003384:	00b90633          	add	a2,s2,a1
    80003388:	6928                	ld	a0,80(a0)
    8000338a:	dedfe0ef          	jal	80002176 <uvmdealloc>
    8000338e:	85aa                	mv	a1,a0
    80003390:	bfc1                	j	80003360 <growproc+0x1e>

0000000080003392 <swtch>:
# Save current registers in old. Load from new.	


.globl swtch
swtch:
        sd ra, 0(a0)
    80003392:	00153023          	sd	ra,0(a0)
        sd sp, 8(a0)
    80003396:	00253423          	sd	sp,8(a0)
        sd s0, 16(a0)
    8000339a:	e900                	sd	s0,16(a0)
        sd s1, 24(a0)
    8000339c:	ed04                	sd	s1,24(a0)
        sd s2, 32(a0)
    8000339e:	03253023          	sd	s2,32(a0)
        sd s3, 40(a0)
    800033a2:	03353423          	sd	s3,40(a0)
        sd s4, 48(a0)
    800033a6:	03453823          	sd	s4,48(a0)
        sd s5, 56(a0)
    800033aa:	03553c23          	sd	s5,56(a0)
        sd s6, 64(a0)
    800033ae:	05653023          	sd	s6,64(a0)
        sd s7, 72(a0)
    800033b2:	05753423          	sd	s7,72(a0)
        sd s8, 80(a0)
    800033b6:	05853823          	sd	s8,80(a0)
        sd s9, 88(a0)
    800033ba:	05953c23          	sd	s9,88(a0)
        sd s10, 96(a0)
    800033be:	07a53023          	sd	s10,96(a0)
        sd s11, 104(a0)
    800033c2:	07b53423          	sd	s11,104(a0)

        ld ra, 0(a1)
    800033c6:	0005b083          	ld	ra,0(a1)
        ld sp, 8(a1)
    800033ca:	0085b103          	ld	sp,8(a1)
        ld s0, 16(a1)
    800033ce:	6980                	ld	s0,16(a1)
        ld s1, 24(a1)
    800033d0:	6d84                	ld	s1,24(a1)
        ld s2, 32(a1)
    800033d2:	0205b903          	ld	s2,32(a1)
        ld s3, 40(a1)
    800033d6:	0285b983          	ld	s3,40(a1)
        ld s4, 48(a1)
    800033da:	0305ba03          	ld	s4,48(a1)
        ld s5, 56(a1)
    800033de:	0385ba83          	ld	s5,56(a1)
        ld s6, 64(a1)
    800033e2:	0405bb03          	ld	s6,64(a1)
        ld s7, 72(a1)
    800033e6:	0485bb83          	ld	s7,72(a1)
        ld s8, 80(a1)
    800033ea:	0505bc03          	ld	s8,80(a1)
        ld s9, 88(a1)
    800033ee:	0585bc83          	ld	s9,88(a1)
        ld s10, 96(a1)
    800033f2:	0605bd03          	ld	s10,96(a1)
        ld s11, 104(a1)
    800033f6:	0685bd83          	ld	s11,104(a1)
        
        ret
    800033fa:	8082                	ret

00000000800033fc <trapinithart>:

extern int devintr();

void prepare_return();

void trapinithart(void) {
    800033fc:	1141                	addi	sp,sp,-16
    800033fe:	e406                	sd	ra,8(sp)
    80003400:	e022                	sd	s0,0(sp)
    80003402:	0800                	addi	s0,sp,16
  printf("trapinithart called\n");
    80003404:	00006517          	auipc	a0,0x6
    80003408:	9f450513          	addi	a0,a0,-1548 # 80008df8 <etext+0xdf8>
    8000340c:	b10fd0ef          	jal	8000071c <printf>
  asm volatile("csrw stvec, %0" : : "r" (x));
    80003410:	00003797          	auipc	a5,0x3
    80003414:	1e078793          	addi	a5,a5,480 # 800065f0 <kernelvec>
    80003418:	10579073          	csrw	stvec,a5
  w_stvec((uint64)kernelvec);
}
    8000341c:	60a2                	ld	ra,8(sp)
    8000341e:	6402                	ld	s0,0(sp)
    80003420:	0141                	addi	sp,sp,16
    80003422:	8082                	ret

0000000080003424 <clockintr>:

void clockintr() {
    80003424:	1141                	addi	sp,sp,-16
    80003426:	e406                	sd	ra,8(sp)
    80003428:	e022                	sd	s0,0(sp)
    8000342a:	0800                	addi	s0,sp,16
    //printf("clockintr:ticks %d\n", ticks + 1);
  ticks++;
    8000342c:	00006717          	auipc	a4,0x6
    80003430:	76c70713          	addi	a4,a4,1900 # 80009b98 <ticks>
    80003434:	431c                	lw	a5,0(a4)
    80003436:	2785                	addiw	a5,a5,1
    80003438:	c31c                	sw	a5,0(a4)
  asm volatile("csrr %0, time" : "=r" (x) );
    8000343a:	c01027f3          	rdtime	a5
  w_stimecmp(r_time() + 1000000);
    8000343e:	000f4737          	lui	a4,0xf4
    80003442:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x7ff0bdc0>
    80003446:	97ba                	add	a5,a5,a4
  asm volatile("csrw 0x14d, %0" : : "r" (x));
    80003448:	14d79073          	csrw	stimecmp,a5
}
    8000344c:	60a2                	ld	ra,8(sp)
    8000344e:	6402                	ld	s0,0(sp)
    80003450:	0141                	addi	sp,sp,16
    80003452:	8082                	ret

0000000080003454 <handle_exception>:

void handle_exception() {
    80003454:	1141                	addi	sp,sp,-16
    80003456:	e406                	sd	ra,8(sp)
    80003458:	e022                	sd	s0,0(sp)
    8000345a:	0800                	addi	s0,sp,16
  asm volatile("csrr %0, scause" : "=r" (x) );
    8000345c:	142027f3          	csrr	a5,scause
  uint64 cause = r_scause();

  switch (cause) {
    80003460:	4731                	li	a4,12
    80003462:	04e78263          	beq	a5,a4,800034a6 <handle_exception+0x52>
    80003466:	02f77163          	bgeu	a4,a5,80003488 <handle_exception+0x34>
    8000346a:	4735                	li	a4,13
    8000346c:	04e78663          	beq	a5,a4,800034b8 <handle_exception+0x64>
    80003470:	473d                	li	a4,15
    80003472:	02e79663          	bne	a5,a4,8000349e <handle_exception+0x4a>
    printf_color(PURPLE, "to implement: load page fault handling\n");
    panic(("load page fault handling not implemented yet\n"));
    break;
  case 15:
    // store/AMO page fault
    printf_color(PURPLE, "to implement: store/AMO page fault handling\n");
    80003476:	00006597          	auipc	a1,0x6
    8000347a:	a4a58593          	addi	a1,a1,-1462 # 80008ec0 <etext+0xec0>
    8000347e:	02300513          	li	a0,35
    80003482:	fd0fd0ef          	jal	80000c52 <printf_color>
  default:
    break;
  }
}
    80003486:	a821                	j	8000349e <handle_exception+0x4a>
  switch (cause) {
    80003488:	4721                	li	a4,8
    8000348a:	00e79a63          	bne	a5,a4,8000349e <handle_exception+0x4a>
    printf_color(PURPLE, "to implement: system call handling\n");
    8000348e:	00006597          	auipc	a1,0x6
    80003492:	98258593          	addi	a1,a1,-1662 # 80008e10 <etext+0xe10>
    80003496:	02300513          	li	a0,35
    8000349a:	fb8fd0ef          	jal	80000c52 <printf_color>
}
    8000349e:	60a2                	ld	ra,8(sp)
    800034a0:	6402                	ld	s0,0(sp)
    800034a2:	0141                	addi	sp,sp,16
    800034a4:	8082                	ret
    printf_color(PURPLE, "to implement: instruction page fault handling\n");
    800034a6:	00006597          	auipc	a1,0x6
    800034aa:	99258593          	addi	a1,a1,-1646 # 80008e38 <etext+0xe38>
    800034ae:	02300513          	li	a0,35
    800034b2:	fa0fd0ef          	jal	80000c52 <printf_color>
    break;
    800034b6:	b7e5                	j	8000349e <handle_exception+0x4a>
    printf_color(PURPLE, "to implement: load page fault handling\n");
    800034b8:	00006597          	auipc	a1,0x6
    800034bc:	9b058593          	addi	a1,a1,-1616 # 80008e68 <etext+0xe68>
    800034c0:	02300513          	li	a0,35
    800034c4:	f8efd0ef          	jal	80000c52 <printf_color>
    panic(("load page fault handling not implemented yet\n"));
    800034c8:	00006517          	auipc	a0,0x6
    800034cc:	9c850513          	addi	a0,a0,-1592 # 80008e90 <etext+0xe90>
    800034d0:	d76fd0ef          	jal	80000a46 <panic>

00000000800034d4 <devintr>:
// check if it's an external interrupt or software interrupt,
// and handle it.
// returns 2 if timer interrupt,
// 1 if other device,
// 0 if not recognized.
int devintr() {
    800034d4:	1101                	addi	sp,sp,-32
    800034d6:	ec06                	sd	ra,24(sp)
    800034d8:	e822                	sd	s0,16(sp)
    800034da:	1000                	addi	s0,sp,32
    800034dc:	14202773          	csrr	a4,scause
  uint64 scause = r_scause();

  if (scause == 0x8000000000000009L) {
    800034e0:	57fd                	li	a5,-1
    800034e2:	17fe                	slli	a5,a5,0x3f
    800034e4:	07a5                	addi	a5,a5,9
    800034e6:	00f70c63          	beq	a4,a5,800034fe <devintr+0x2a>
    // now allowed to interrupt again.
    if (irq)
      plic_complete(irq);

    return 1;
  } else if (scause == 0x8000000000000005L) {
    800034ea:	57fd                	li	a5,-1
    800034ec:	17fe                	slli	a5,a5,0x3f
    800034ee:	0795                	addi	a5,a5,5
    // timer interrupt.
    clockintr();
    return 2;
  } else {
    return 0;
    800034f0:	4501                	li	a0,0
  } else if (scause == 0x8000000000000005L) {
    800034f2:	04f70863          	beq	a4,a5,80003542 <devintr+0x6e>
  }
}
    800034f6:	60e2                	ld	ra,24(sp)
    800034f8:	6442                	ld	s0,16(sp)
    800034fa:	6105                	addi	sp,sp,32
    800034fc:	8082                	ret
    800034fe:	e426                	sd	s1,8(sp)
    int irq = plic_claim();
    80003500:	204030ef          	jal	80006704 <plic_claim>
    80003504:	872a                	mv	a4,a0
    80003506:	84aa                	mv	s1,a0
    if(irq == UART0_IRQ){
    80003508:	47a9                	li	a5,10
    8000350a:	00f50963          	beq	a0,a5,8000351c <devintr+0x48>
    } else if(irq == VIRTIO0_IRQ){
    8000350e:	4785                	li	a5,1
    80003510:	00f50963          	beq	a0,a5,80003522 <devintr+0x4e>
    return 1;
    80003514:	4505                	li	a0,1
    } else if(irq){
    80003516:	eb09                	bnez	a4,80003528 <devintr+0x54>
    80003518:	64a2                	ld	s1,8(sp)
    8000351a:	bff1                	j	800034f6 <devintr+0x22>
      uartintr();
    8000351c:	a79fd0ef          	jal	80000f94 <uartintr>
    if (irq)
    80003520:	a819                	j	80003536 <devintr+0x62>
      virtio_disk_intr();
    80003522:	65e030ef          	jal	80006b80 <virtio_disk_intr>
    if (irq)
    80003526:	a801                	j	80003536 <devintr+0x62>
      printf("unexpected interrupt irq=%d\n", irq);
    80003528:	85ba                	mv	a1,a4
    8000352a:	00006517          	auipc	a0,0x6
    8000352e:	9c650513          	addi	a0,a0,-1594 # 80008ef0 <etext+0xef0>
    80003532:	9eafd0ef          	jal	8000071c <printf>
      plic_complete(irq);
    80003536:	8526                	mv	a0,s1
    80003538:	1e2030ef          	jal	8000671a <plic_complete>
    return 1;
    8000353c:	4505                	li	a0,1
    8000353e:	64a2                	ld	s1,8(sp)
    80003540:	bf5d                	j	800034f6 <devintr+0x22>
    clockintr();
    80003542:	ee3ff0ef          	jal	80003424 <clockintr>
    return 2;
    80003546:	4509                	li	a0,2
    80003548:	b77d                	j	800034f6 <devintr+0x22>

000000008000354a <kerneltrap>:

void kerneltrap(void) {
    8000354a:	7179                	addi	sp,sp,-48
    8000354c:	f406                	sd	ra,40(sp)
    8000354e:	f022                	sd	s0,32(sp)
    80003550:	ec26                	sd	s1,24(sp)
    80003552:	e84a                	sd	s2,16(sp)
    80003554:	e44e                	sd	s3,8(sp)
    80003556:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80003558:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8000355c:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r" (x) );
    80003560:	142027f3          	csrr	a5,scause
    80003564:	89be                	mv	s3,a5

  uint64 sepc = r_sepc();
  uint64 sstatus = r_sstatus();
  uint64 scause = r_scause();

  if ((sstatus & SSTATUS_SPP) == 0) {
    80003566:	1004f793          	andi	a5,s1,256
    8000356a:	c795                	beqz	a5,80003596 <kerneltrap+0x4c>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    8000356c:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80003570:	8b89                	andi	a5,a5,2
    panic("kerneltrap: not from supervisor mode\n");
  }

  if (intr_get() != 0) {
    80003572:	eb85                	bnez	a5,800035a2 <kerneltrap+0x58>
    panic("kerneltrap: interrupts enabled\n");
  }

  if ((which_dev = devintr()) == 0) {
    80003574:	f61ff0ef          	jal	800034d4 <devintr>
    80003578:	c91d                	beqz	a0,800035ae <kerneltrap+0x64>
    printf("scause=0x%lx sepc=0x%lx stval=0x%lx\n", scause, r_sepc(),
           r_stval());
    panic("kerneltrap: unexpected scause ");
  }

  if (which_dev == 2 && myproc() != 0) {
    8000357a:	4789                	li	a5,2
    8000357c:	04f50a63          	beq	a0,a5,800035d0 <kerneltrap+0x86>
  asm volatile("csrw sepc, %0" : : "r" (x));
    80003580:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80003584:	10049073          	csrw	sstatus,s1
  }


    w_sepc(sepc);
    w_sstatus(sstatus);
  }
    80003588:	70a2                	ld	ra,40(sp)
    8000358a:	7402                	ld	s0,32(sp)
    8000358c:	64e2                	ld	s1,24(sp)
    8000358e:	6942                	ld	s2,16(sp)
    80003590:	69a2                	ld	s3,8(sp)
    80003592:	6145                	addi	sp,sp,48
    80003594:	8082                	ret
    panic("kerneltrap: not from supervisor mode\n");
    80003596:	00006517          	auipc	a0,0x6
    8000359a:	97a50513          	addi	a0,a0,-1670 # 80008f10 <etext+0xf10>
    8000359e:	ca8fd0ef          	jal	80000a46 <panic>
    panic("kerneltrap: interrupts enabled\n");
    800035a2:	00006517          	auipc	a0,0x6
    800035a6:	99650513          	addi	a0,a0,-1642 # 80008f38 <etext+0xf38>
    800035aa:	c9cfd0ef          	jal	80000a46 <panic>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    800035ae:	14102673          	csrr	a2,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    800035b2:	143026f3          	csrr	a3,stval
    printf("scause=0x%lx sepc=0x%lx stval=0x%lx\n", scause, r_sepc(),
    800035b6:	85ce                	mv	a1,s3
    800035b8:	00006517          	auipc	a0,0x6
    800035bc:	9a050513          	addi	a0,a0,-1632 # 80008f58 <etext+0xf58>
    800035c0:	95cfd0ef          	jal	8000071c <printf>
    panic("kerneltrap: unexpected scause ");
    800035c4:	00006517          	auipc	a0,0x6
    800035c8:	9bc50513          	addi	a0,a0,-1604 # 80008f80 <etext+0xf80>
    800035cc:	c7afd0ef          	jal	80000a46 <panic>
  if (which_dev == 2 && myproc() != 0) {
    800035d0:	a8eff0ef          	jal	8000285e <myproc>
    800035d4:	d555                	beqz	a0,80003580 <kerneltrap+0x36>
    yield();
    800035d6:	ad5ff0ef          	jal	800030aa <yield>
    800035da:	b75d                	j	80003580 <kerneltrap+0x36>

00000000800035dc <prepare_return>:

    // return to trampoline.S; satp value in a0.
    return satp;
  }

  void prepare_return() {
    800035dc:	1141                	addi	sp,sp,-16
    800035de:	e406                	sd	ra,8(sp)
    800035e0:	e022                	sd	s0,0(sp)
    800035e2:	0800                	addi	s0,sp,16
    struct proc *p = myproc();
    800035e4:	a7aff0ef          	jal	8000285e <myproc>
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    800035e8:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() & ~SSTATUS_SIE);
    800035ec:	9bf5                	andi	a5,a5,-3
  asm volatile("csrw sstatus, %0" : : "r" (x));
    800035ee:	10079073          	csrw	sstatus,a5

    intr_off();

    uint64 trampoline_uservec = TRAMPOLINE + (uservec - trampoline);
    800035f2:	04000737          	lui	a4,0x4000
    800035f6:	177d                	addi	a4,a4,-1 # 3ffffff <_entry-0x7c000001>
    800035f8:	0732                	slli	a4,a4,0xc
    800035fa:	00004797          	auipc	a5,0x4
    800035fe:	a0678793          	addi	a5,a5,-1530 # 80007000 <_trampoline>
    80003602:	00004697          	auipc	a3,0x4
    80003606:	9fe68693          	addi	a3,a3,-1538 # 80007000 <_trampoline>
    8000360a:	8f95                	sub	a5,a5,a3
    8000360c:	97ba                	add	a5,a5,a4
  asm volatile("csrw stvec, %0" : : "r" (x));
    8000360e:	10579073          	csrw	stvec,a5
    // 这样的话用户态就会通过uservec进行跳转到内核态
    w_stvec(trampoline_uservec);

    // 设置trapframe的内核有关字段
    p->trapframe->kernel_satp = r_satp();
    80003612:	6d3c                	ld	a5,88(a0)
  asm volatile("csrr %0, satp" : "=r" (x) );
    80003614:	18002773          	csrr	a4,satp
    80003618:	e398                	sd	a4,0(a5)
    p->trapframe->kernel_sp = p->kstack + PGSIZE;
    8000361a:	6d38                	ld	a4,88(a0)
    8000361c:	613c                	ld	a5,64(a0)
    8000361e:	6685                	lui	a3,0x1
    80003620:	97b6                	add	a5,a5,a3
    80003622:	e71c                	sd	a5,8(a4)
    p->trapframe->kernel_trap = (uint64)usertrap;
    80003624:	6d3c                	ld	a5,88(a0)
    80003626:	00000717          	auipc	a4,0x0
    8000362a:	03070713          	addi	a4,a4,48 # 80003656 <usertrap>
    8000362e:	eb98                	sd	a4,16(a5)
    p->trapframe->kernel_hartid = r_tp();
    80003630:	6d3c                	ld	a5,88(a0)
  asm volatile("mv %0, tp" : "=r" (x) );
    80003632:	8712                	mv	a4,tp
    80003634:	f398                	sd	a4,32(a5)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80003636:	100027f3          	csrr	a5,sstatus

    // 将状态切换到用户态
    unsigned long x = r_sstatus();
    x &= ~SSTATUS_SPP;
    8000363a:	eff7f793          	andi	a5,a5,-257
    x |= SSTATUS_SPIE;
    8000363e:	0207e793          	ori	a5,a5,32
  asm volatile("csrw sstatus, %0" : : "r" (x));
    80003642:	10079073          	csrw	sstatus,a5
    w_sstatus(x);

    w_sepc(p->trapframe->epc);
    80003646:	6d3c                	ld	a5,88(a0)
  asm volatile("csrw sepc, %0" : : "r" (x));
    80003648:	6f9c                	ld	a5,24(a5)
    8000364a:	14179073          	csrw	sepc,a5
  }
    8000364e:	60a2                	ld	ra,8(sp)
    80003650:	6402                	ld	s0,0(sp)
    80003652:	0141                	addi	sp,sp,16
    80003654:	8082                	ret

0000000080003656 <usertrap>:
  uint64 usertrap(void) {
    80003656:	1101                	addi	sp,sp,-32
    80003658:	ec06                	sd	ra,24(sp)
    8000365a:	e822                	sd	s0,16(sp)
    8000365c:	e426                	sd	s1,8(sp)
    8000365e:	e04a                	sd	s2,0(sp)
    80003660:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    80003662:	100027f3          	csrr	a5,sstatus
    if ((r_sstatus() & SSTATUS_SPP) != 0)
    80003666:	1007f793          	andi	a5,a5,256
    8000366a:	eba5                	bnez	a5,800036da <usertrap+0x84>
  asm volatile("csrw stvec, %0" : : "r" (x));
    8000366c:	00003797          	auipc	a5,0x3
    80003670:	f8478793          	addi	a5,a5,-124 # 800065f0 <kernelvec>
    80003674:	10579073          	csrw	stvec,a5
    struct proc *p = myproc();
    80003678:	9e6ff0ef          	jal	8000285e <myproc>
    8000367c:	84aa                	mv	s1,a0
    p->trapframe->epc = r_sepc();
    8000367e:	6d3c                	ld	a5,88(a0)
  asm volatile("csrr %0, sepc" : "=r" (x) );
    80003680:	14102773          	csrr	a4,sepc
    80003684:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r" (x) );
    80003686:	14202773          	csrr	a4,scause
    if (r_scause() == 8) {
    8000368a:	47a1                	li	a5,8
    8000368c:	04f70d63          	beq	a4,a5,800036e6 <usertrap+0x90>
    } else if ((which_dev = devintr()) != 0) {
    80003690:	e45ff0ef          	jal	800034d4 <devintr>
    80003694:	892a                	mv	s2,a0
    80003696:	e945                	bnez	a0,80003746 <usertrap+0xf0>
    80003698:	14202773          	csrr	a4,scause
    } else if ((r_scause() == 15 || r_scause() == 13) &&
    8000369c:	47bd                	li	a5,15
    8000369e:	08f70863          	beq	a4,a5,8000372e <usertrap+0xd8>
    800036a2:	14202773          	csrr	a4,scause
    800036a6:	47b5                	li	a5,13
    800036a8:	08f70363          	beq	a4,a5,8000372e <usertrap+0xd8>
    800036ac:	142025f3          	csrr	a1,scause
      printf("usertrap(): unexpected scause 0x%lx pid=%d\n", r_scause(),
    800036b0:	5890                	lw	a2,48(s1)
    800036b2:	00006517          	auipc	a0,0x6
    800036b6:	90e50513          	addi	a0,a0,-1778 # 80008fc0 <etext+0xfc0>
    800036ba:	862fd0ef          	jal	8000071c <printf>
  asm volatile("csrr %0, sepc" : "=r" (x) );
    800036be:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r" (x) );
    800036c2:	14302673          	csrr	a2,stval
      printf("            sepc=0x%lx stval=0x%lx\n", r_sepc(), r_stval());
    800036c6:	00006517          	auipc	a0,0x6
    800036ca:	92a50513          	addi	a0,a0,-1750 # 80008ff0 <etext+0xff0>
    800036ce:	84efd0ef          	jal	8000071c <printf>
      setkilled(p);
    800036d2:	8526                	mv	a0,s1
    800036d4:	aa7ff0ef          	jal	8000317a <setkilled>
    800036d8:	a035                	j	80003704 <usertrap+0xae>
      panic("usertrap: not from user mode");
    800036da:	00006517          	auipc	a0,0x6
    800036de:	8c650513          	addi	a0,a0,-1850 # 80008fa0 <etext+0xfa0>
    800036e2:	b64fd0ef          	jal	80000a46 <panic>
      if (killed(p))
    800036e6:	f02ff0ef          	jal	80002de8 <killed>
    800036ea:	ed15                	bnez	a0,80003726 <usertrap+0xd0>
      p->trapframe->epc += 4;
    800036ec:	6cb8                	ld	a4,88(s1)
    800036ee:	6f1c                	ld	a5,24(a4)
    800036f0:	0791                	addi	a5,a5,4
    800036f2:	ef1c                	sd	a5,24(a4)
  asm volatile("csrr %0, sstatus" : "=r" (x) );
    800036f4:	100027f3          	csrr	a5,sstatus
  w_sstatus(r_sstatus() | SSTATUS_SIE);
    800036f8:	0027e793          	ori	a5,a5,2
  asm volatile("csrw sstatus, %0" : : "r" (x));
    800036fc:	10079073          	csrw	sstatus,a5
      syscall();
    80003700:	1e2000ef          	jal	800038e2 <syscall>
    if (killed(p))
    80003704:	8526                	mv	a0,s1
    80003706:	ee2ff0ef          	jal	80002de8 <killed>
    8000370a:	e139                	bnez	a0,80003750 <usertrap+0xfa>
    prepare_return();
    8000370c:	ed1ff0ef          	jal	800035dc <prepare_return>
    uint64 satp = MAKE_SATP(p->pagetable);
    80003710:	68a8                	ld	a0,80(s1)
    80003712:	8131                	srli	a0,a0,0xc
    80003714:	57fd                	li	a5,-1
    80003716:	17fe                	slli	a5,a5,0x3f
    80003718:	8d5d                	or	a0,a0,a5
  }
    8000371a:	60e2                	ld	ra,24(sp)
    8000371c:	6442                	ld	s0,16(sp)
    8000371e:	64a2                	ld	s1,8(sp)
    80003720:	6902                	ld	s2,0(sp)
    80003722:	6105                	addi	sp,sp,32
    80003724:	8082                	ret
        kexit(-1);
    80003726:	557d                	li	a0,-1
    80003728:	fe8ff0ef          	jal	80002f10 <kexit>
    8000372c:	b7c1                	j	800036ec <usertrap+0x96>
  asm volatile("csrr %0, stval" : "=r" (x) );
    8000372e:	143025f3          	csrr	a1,stval
  asm volatile("csrr %0, scause" : "=r" (x) );
    80003732:	14202673          	csrr	a2,scause
               vmfault(p->pagetable, r_stval(), (r_scause() == 13) ? 1 : 0) !=
    80003736:	164d                	addi	a2,a2,-13
    80003738:	00163613          	seqz	a2,a2
    8000373c:	68a8                	ld	a0,80(s1)
    8000373e:	d51fe0ef          	jal	8000248e <vmfault>
    } else if ((r_scause() == 15 || r_scause() == 13) &&
    80003742:	f169                	bnez	a0,80003704 <usertrap+0xae>
    80003744:	b7a5                	j	800036ac <usertrap+0x56>
    if (killed(p))
    80003746:	8526                	mv	a0,s1
    80003748:	ea0ff0ef          	jal	80002de8 <killed>
    8000374c:	c511                	beqz	a0,80003758 <usertrap+0x102>
    8000374e:	a011                	j	80003752 <usertrap+0xfc>
    80003750:	4901                	li	s2,0
      kexit(-1);
    80003752:	557d                	li	a0,-1
    80003754:	fbcff0ef          	jal	80002f10 <kexit>
    if (which_dev == 2) {
    80003758:	4789                	li	a5,2
    8000375a:	faf919e3          	bne	s2,a5,8000370c <usertrap+0xb6>
      yield();
    8000375e:	94dff0ef          	jal	800030aa <yield>
    80003762:	b76d                	j	8000370c <usertrap+0xb6>

0000000080003764 <sys_pause>:
extern uint64 sys_fstat(void);
extern uint64 sys_chdir(void);
extern uint64 sys_dup(void);
extern uint64 sys_getpid(void);
extern uint64 sys_sbrk(void);
uint64 sys_pause(void) {}
    80003764:	1141                	addi	sp,sp,-16
    80003766:	e406                	sd	ra,8(sp)
    80003768:	e022                	sd	s0,0(sp)
    8000376a:	0800                	addi	s0,sp,16
    8000376c:	60a2                	ld	ra,8(sp)
    8000376e:	6402                	ld	s0,0(sp)
    80003770:	0141                	addi	sp,sp,16
    80003772:	8082                	ret

0000000080003774 <sys_uptime>:
uint64 sys_uptime(void) {}
    80003774:	1141                	addi	sp,sp,-16
    80003776:	e406                	sd	ra,8(sp)
    80003778:	e022                	sd	s0,0(sp)
    8000377a:	0800                	addi	s0,sp,16
    8000377c:	60a2                	ld	ra,8(sp)
    8000377e:	6402                	ld	s0,0(sp)
    80003780:	0141                	addi	sp,sp,16
    80003782:	8082                	ret

0000000080003784 <sys_get_time>:
extern uint64 sys_close(void);

extern uint64 sys_user_printf(void);
extern uint64 sys_crashlog(void);

uint64 sys_get_time(void) { return r_time(); }
    80003784:	1141                	addi	sp,sp,-16
    80003786:	e406                	sd	ra,8(sp)
    80003788:	e022                	sd	s0,0(sp)
    8000378a:	0800                	addi	s0,sp,16
  asm volatile("csrr %0, time" : "=r" (x) );
    8000378c:	c0102573          	rdtime	a0
    80003790:	60a2                	ld	ra,8(sp)
    80003792:	6402                	ld	s0,0(sp)
    80003794:	0141                	addi	sp,sp,16
    80003796:	8082                	ret

0000000080003798 <argraw>:
    return -1;
  return strlen(buf);
}

// 从用户进程的trapframe中取出第n个参数
static uint64 argraw(int n) {
    80003798:	1101                	addi	sp,sp,-32
    8000379a:	ec06                	sd	ra,24(sp)
    8000379c:	e822                	sd	s0,16(sp)
    8000379e:	e426                	sd	s1,8(sp)
    800037a0:	1000                	addi	s0,sp,32
    800037a2:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    800037a4:	8baff0ef          	jal	8000285e <myproc>
  switch (n) {
    800037a8:	4795                	li	a5,5
    800037aa:	0497e163          	bltu	a5,s1,800037ec <argraw+0x54>
    800037ae:	048a                	slli	s1,s1,0x2
    800037b0:	00006717          	auipc	a4,0x6
    800037b4:	29870713          	addi	a4,a4,664 # 80009a48 <states.0+0x30>
    800037b8:	94ba                	add	s1,s1,a4
    800037ba:	409c                	lw	a5,0(s1)
    800037bc:	97ba                	add	a5,a5,a4
    800037be:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    800037c0:	6d3c                	ld	a5,88(a0)
    800037c2:	7ba8                	ld	a0,112(a5)
    return p->trapframe->a5;
  }

  panic("argraw");
  return -1;
}
    800037c4:	60e2                	ld	ra,24(sp)
    800037c6:	6442                	ld	s0,16(sp)
    800037c8:	64a2                	ld	s1,8(sp)
    800037ca:	6105                	addi	sp,sp,32
    800037cc:	8082                	ret
    return p->trapframe->a1;
    800037ce:	6d3c                	ld	a5,88(a0)
    800037d0:	7fa8                	ld	a0,120(a5)
    800037d2:	bfcd                	j	800037c4 <argraw+0x2c>
    return p->trapframe->a2;
    800037d4:	6d3c                	ld	a5,88(a0)
    800037d6:	63c8                	ld	a0,128(a5)
    800037d8:	b7f5                	j	800037c4 <argraw+0x2c>
    return p->trapframe->a3;
    800037da:	6d3c                	ld	a5,88(a0)
    800037dc:	67c8                	ld	a0,136(a5)
    800037de:	b7dd                	j	800037c4 <argraw+0x2c>
    return p->trapframe->a4;
    800037e0:	6d3c                	ld	a5,88(a0)
    800037e2:	6bc8                	ld	a0,144(a5)
    800037e4:	b7c5                	j	800037c4 <argraw+0x2c>
    return p->trapframe->a5;
    800037e6:	6d3c                	ld	a5,88(a0)
    800037e8:	6fc8                	ld	a0,152(a5)
    800037ea:	bfe9                	j	800037c4 <argraw+0x2c>
  panic("argraw");
    800037ec:	00006517          	auipc	a0,0x6
    800037f0:	82c50513          	addi	a0,a0,-2004 # 80009018 <etext+0x1018>
    800037f4:	a52fd0ef          	jal	80000a46 <panic>

00000000800037f8 <fetchaddr>:
int fetchaddr(uint64 addr, uint64 *ip) {
    800037f8:	1101                	addi	sp,sp,-32
    800037fa:	ec06                	sd	ra,24(sp)
    800037fc:	e822                	sd	s0,16(sp)
    800037fe:	e426                	sd	s1,8(sp)
    80003800:	e04a                	sd	s2,0(sp)
    80003802:	1000                	addi	s0,sp,32
    80003804:	84aa                	mv	s1,a0
    80003806:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80003808:	856ff0ef          	jal	8000285e <myproc>
  if (addr >= p->sz ||
    8000380c:	653c                	ld	a5,72(a0)
    8000380e:	02f4f663          	bgeu	s1,a5,8000383a <fetchaddr+0x42>
      addr + sizeof(uint64) > p->sz) // both tests needed, in case of overflow
    80003812:	00848713          	addi	a4,s1,8
  if (addr >= p->sz ||
    80003816:	02e7e463          	bltu	a5,a4,8000383e <fetchaddr+0x46>
  if (copyin(p->pagetable, (char *)ip, addr, sizeof(*ip)) != 0)
    8000381a:	46a1                	li	a3,8
    8000381c:	8626                	mv	a2,s1
    8000381e:	85ca                	mv	a1,s2
    80003820:	6928                	ld	a0,80(a0)
    80003822:	daffe0ef          	jal	800025d0 <copyin>
    80003826:	00a03533          	snez	a0,a0
    8000382a:	40a0053b          	negw	a0,a0
}
    8000382e:	60e2                	ld	ra,24(sp)
    80003830:	6442                	ld	s0,16(sp)
    80003832:	64a2                	ld	s1,8(sp)
    80003834:	6902                	ld	s2,0(sp)
    80003836:	6105                	addi	sp,sp,32
    80003838:	8082                	ret
    return -1;
    8000383a:	557d                	li	a0,-1
    8000383c:	bfcd                	j	8000382e <fetchaddr+0x36>
    8000383e:	557d                	li	a0,-1
    80003840:	b7fd                	j	8000382e <fetchaddr+0x36>

0000000080003842 <fetchstr>:
int fetchstr(uint64 addr, char *buf, int max) {
    80003842:	7179                	addi	sp,sp,-48
    80003844:	f406                	sd	ra,40(sp)
    80003846:	f022                	sd	s0,32(sp)
    80003848:	ec26                	sd	s1,24(sp)
    8000384a:	e84a                	sd	s2,16(sp)
    8000384c:	e44e                	sd	s3,8(sp)
    8000384e:	1800                	addi	s0,sp,48
    80003850:	89aa                	mv	s3,a0
    80003852:	84ae                	mv	s1,a1
    80003854:	8932                	mv	s2,a2
  struct proc *p = myproc();
    80003856:	808ff0ef          	jal	8000285e <myproc>
  if (copyinstr(p->pagetable, buf, addr, max) < 0)
    8000385a:	86ca                	mv	a3,s2
    8000385c:	864e                	mv	a2,s3
    8000385e:	85a6                	mv	a1,s1
    80003860:	6928                	ld	a0,80(a0)
    80003862:	b55fe0ef          	jal	800023b6 <copyinstr>
    80003866:	00054c63          	bltz	a0,8000387e <fetchstr+0x3c>
  return strlen(buf);
    8000386a:	8526                	mv	a0,s1
    8000386c:	c01fd0ef          	jal	8000146c <strlen>
}
    80003870:	70a2                	ld	ra,40(sp)
    80003872:	7402                	ld	s0,32(sp)
    80003874:	64e2                	ld	s1,24(sp)
    80003876:	6942                	ld	s2,16(sp)
    80003878:	69a2                	ld	s3,8(sp)
    8000387a:	6145                	addi	sp,sp,48
    8000387c:	8082                	ret
    return -1;
    8000387e:	557d                	li	a0,-1
    80003880:	bfc5                	j	80003870 <fetchstr+0x2e>

0000000080003882 <argint>:

// 将trapframe的参数以什么样的格式读出来
// int:32bit int addr:pointer, str: string
void argint(int n, int *ip) { *ip = argraw(n); }
    80003882:	1101                	addi	sp,sp,-32
    80003884:	ec06                	sd	ra,24(sp)
    80003886:	e822                	sd	s0,16(sp)
    80003888:	e426                	sd	s1,8(sp)
    8000388a:	1000                	addi	s0,sp,32
    8000388c:	84ae                	mv	s1,a1
    8000388e:	f0bff0ef          	jal	80003798 <argraw>
    80003892:	c088                	sw	a0,0(s1)
    80003894:	60e2                	ld	ra,24(sp)
    80003896:	6442                	ld	s0,16(sp)
    80003898:	64a2                	ld	s1,8(sp)
    8000389a:	6105                	addi	sp,sp,32
    8000389c:	8082                	ret

000000008000389e <argaddr>:

void argaddr(int n, uint64 *ip) { *ip = argraw(n); }
    8000389e:	1101                	addi	sp,sp,-32
    800038a0:	ec06                	sd	ra,24(sp)
    800038a2:	e822                	sd	s0,16(sp)
    800038a4:	e426                	sd	s1,8(sp)
    800038a6:	1000                	addi	s0,sp,32
    800038a8:	84ae                	mv	s1,a1
    800038aa:	eefff0ef          	jal	80003798 <argraw>
    800038ae:	e088                	sd	a0,0(s1)
    800038b0:	60e2                	ld	ra,24(sp)
    800038b2:	6442                	ld	s0,16(sp)
    800038b4:	64a2                	ld	s1,8(sp)
    800038b6:	6105                	addi	sp,sp,32
    800038b8:	8082                	ret

00000000800038ba <argstr>:

int argstr(int n, char *buf, int max) {
    800038ba:	1101                	addi	sp,sp,-32
    800038bc:	ec06                	sd	ra,24(sp)
    800038be:	e822                	sd	s0,16(sp)
    800038c0:	e426                	sd	s1,8(sp)
    800038c2:	e04a                	sd	s2,0(sp)
    800038c4:	1000                	addi	s0,sp,32
    800038c6:	892e                	mv	s2,a1
    800038c8:	84b2                	mv	s1,a2
void argaddr(int n, uint64 *ip) { *ip = argraw(n); }
    800038ca:	ecfff0ef          	jal	80003798 <argraw>
  uint64 addr;
  argaddr(n, &addr);
  return fetchstr(addr, buf, max);
    800038ce:	8626                	mv	a2,s1
    800038d0:	85ca                	mv	a1,s2
    800038d2:	f71ff0ef          	jal	80003842 <fetchstr>
}
    800038d6:	60e2                	ld	ra,24(sp)
    800038d8:	6442                	ld	s0,16(sp)
    800038da:	64a2                	ld	s1,8(sp)
    800038dc:	6902                	ld	s2,0(sp)
    800038de:	6105                	addi	sp,sp,32
    800038e0:	8082                	ret

00000000800038e2 <syscall>:

void syscall(void) {
    800038e2:	1101                	addi	sp,sp,-32
    800038e4:	ec06                	sd	ra,24(sp)
    800038e6:	e822                	sd	s0,16(sp)
    800038e8:	e426                	sd	s1,8(sp)
    800038ea:	e04a                	sd	s2,0(sp)
    800038ec:	1000                	addi	s0,sp,32
  int num;
  struct proc *p = myproc();
    800038ee:	f71fe0ef          	jal	8000285e <myproc>
    800038f2:	84aa                	mv	s1,a0

  // a7放的是系统调用号
  num = p->trapframe->a7;
    800038f4:	05853903          	ld	s2,88(a0)
    800038f8:	0a893783          	ld	a5,168(s2)
    800038fc:	0007869b          	sext.w	a3,a5
  if (num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    80003900:	37fd                	addiw	a5,a5,-1
    80003902:	475d                	li	a4,23
    80003904:	00f76f63          	bltu	a4,a5,80003922 <syscall+0x40>
    80003908:	00369713          	slli	a4,a3,0x3
    8000390c:	00006797          	auipc	a5,0x6
    80003910:	15478793          	addi	a5,a5,340 # 80009a60 <syscalls>
    80003914:	97ba                	add	a5,a5,a4
    80003916:	639c                	ld	a5,0(a5)
    80003918:	c789                	beqz	a5,80003922 <syscall+0x40>
    // Use num to lookup the system call function for num, call it,
    // and store its return value in p->trapframe->a0
    // a0保存系统调用的结果
    p->trapframe->a0 = syscalls[num]();
    8000391a:	9782                	jalr	a5
    8000391c:	06a93823          	sd	a0,112(s2)
    80003920:	a829                	j	8000393a <syscall+0x58>
  } else {
    printf("%d %s: unknown sys call %d\n", p->pid, p->name, num);
    80003922:	15848613          	addi	a2,s1,344
    80003926:	588c                	lw	a1,48(s1)
    80003928:	00005517          	auipc	a0,0x5
    8000392c:	6f850513          	addi	a0,a0,1784 # 80009020 <etext+0x1020>
    80003930:	dedfc0ef          	jal	8000071c <printf>
    p->trapframe->a0 = -1;
    80003934:	6cbc                	ld	a5,88(s1)
    80003936:	577d                	li	a4,-1
    80003938:	fbb8                	sd	a4,112(a5)
  }
    8000393a:	60e2                	ld	ra,24(sp)
    8000393c:	6442                	ld	s0,16(sp)
    8000393e:	64a2                	ld	s1,8(sp)
    80003940:	6902                	ld	s2,0(sp)
    80003942:	6105                	addi	sp,sp,32
    80003944:	8082                	ret

0000000080003946 <sys_exit>:
#include "def.h"  

uint64
sys_exit(void)
{
    80003946:	1101                	addi	sp,sp,-32
    80003948:	ec06                	sd	ra,24(sp)
    8000394a:	e822                	sd	s0,16(sp)
    8000394c:	1000                	addi	s0,sp,32
  int n;
  argint(0, &n);
    8000394e:	fec40593          	addi	a1,s0,-20
    80003952:	4501                	li	a0,0
    80003954:	f2fff0ef          	jal	80003882 <argint>
  kexit(n);
    80003958:	fec42503          	lw	a0,-20(s0)
    8000395c:	db4ff0ef          	jal	80002f10 <kexit>
  return 0;  // not reached
}
    80003960:	4501                	li	a0,0
    80003962:	60e2                	ld	ra,24(sp)
    80003964:	6442                	ld	s0,16(sp)
    80003966:	6105                	addi	sp,sp,32
    80003968:	8082                	ret

000000008000396a <sys_getpid>:

uint64
sys_getpid(void)
{
    8000396a:	1141                	addi	sp,sp,-16
    8000396c:	e406                	sd	ra,8(sp)
    8000396e:	e022                	sd	s0,0(sp)
    80003970:	0800                	addi	s0,sp,16
  return myproc()->pid;
    80003972:	eedfe0ef          	jal	8000285e <myproc>
}
    80003976:	5908                	lw	a0,48(a0)
    80003978:	60a2                	ld	ra,8(sp)
    8000397a:	6402                	ld	s0,0(sp)
    8000397c:	0141                	addi	sp,sp,16
    8000397e:	8082                	ret

0000000080003980 <sys_fork>:

uint64
sys_fork(void)
{
    80003980:	1141                	addi	sp,sp,-16
    80003982:	e406                	sd	ra,8(sp)
    80003984:	e022                	sd	s0,0(sp)
    80003986:	0800                	addi	s0,sp,16
  return kfork();
    80003988:	a80ff0ef          	jal	80002c08 <kfork>
}
    8000398c:	60a2                	ld	ra,8(sp)
    8000398e:	6402                	ld	s0,0(sp)
    80003990:	0141                	addi	sp,sp,16
    80003992:	8082                	ret

0000000080003994 <sys_wait>:

uint64
sys_wait(void)
{
    80003994:	1101                	addi	sp,sp,-32
    80003996:	ec06                	sd	ra,24(sp)
    80003998:	e822                	sd	s0,16(sp)
    8000399a:	1000                	addi	s0,sp,32
  uint64 p;
  argaddr(0, &p);
    8000399c:	fe840593          	addi	a1,s0,-24
    800039a0:	4501                	li	a0,0
    800039a2:	efdff0ef          	jal	8000389e <argaddr>
  return kwait(p);
    800039a6:	fe843503          	ld	a0,-24(s0)
    800039aa:	e0cff0ef          	jal	80002fb6 <kwait>
}
    800039ae:	60e2                	ld	ra,24(sp)
    800039b0:	6442                	ld	s0,16(sp)
    800039b2:	6105                	addi	sp,sp,32
    800039b4:	8082                	ret

00000000800039b6 <sys_kill>:

uint64
sys_kill(void)
{
    800039b6:	1101                	addi	sp,sp,-32
    800039b8:	ec06                	sd	ra,24(sp)
    800039ba:	e822                	sd	s0,16(sp)
    800039bc:	1000                	addi	s0,sp,32
  int pid;

  argint(0, &pid);
    800039be:	fec40593          	addi	a1,s0,-20
    800039c2:	4501                	li	a0,0
    800039c4:	ebfff0ef          	jal	80003882 <argint>
  return kkill(pid);
    800039c8:	fec42503          	lw	a0,-20(s0)
    800039cc:	fd2ff0ef          	jal	8000319e <kkill>
}
    800039d0:	60e2                	ld	ra,24(sp)
    800039d2:	6442                	ld	s0,16(sp)
    800039d4:	6105                	addi	sp,sp,32
    800039d6:	8082                	ret

00000000800039d8 <sys_user_printf>:

//只打印字符串，不支持可变参数，因为系统调用的机制，感觉支持可变参数会很麻烦
uint64 sys_user_printf(void)
{
    800039d8:	1141                	addi	sp,sp,-16
    800039da:	e406                	sd	ra,8(sp)
    800039dc:	e022                	sd	s0,0(sp)
    800039de:	0800                	addi	s0,sp,16
    char* str;
    //max not important
    if(argstr(0,str ,100)<0)
    800039e0:	06400613          	li	a2,100
    800039e4:	4581                	li	a1,0
    800039e6:	4501                	li	a0,0
    800039e8:	ed3ff0ef          	jal	800038ba <argstr>
    return -1;;
    800039ec:	57fd                	li	a5,-1
    if(argstr(0,str ,100)<0)
    800039ee:	00054663          	bltz	a0,800039fa <sys_user_printf+0x22>

    printf(str);
    800039f2:	4501                	li	a0,0
    800039f4:	d29fc0ef          	jal	8000071c <printf>
    return 0;    
    800039f8:	4781                	li	a5,0
}
    800039fa:	853e                	mv	a0,a5
    800039fc:	60a2                	ld	ra,8(sp)
    800039fe:	6402                	ld	s0,0(sp)
    80003a00:	0141                	addi	sp,sp,16
    80003a02:	8082                	ret

0000000080003a04 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    80003a04:	7179                	addi	sp,sp,-48
    80003a06:	f406                	sd	ra,40(sp)
    80003a08:	f022                	sd	s0,32(sp)
    80003a0a:	ec26                	sd	s1,24(sp)
    80003a0c:	1800                	addi	s0,sp,48
  uint64 addr;
  int t;
  int n;

  argint(0, &n);
    80003a0e:	fd840593          	addi	a1,s0,-40
    80003a12:	4501                	li	a0,0
    80003a14:	e6fff0ef          	jal	80003882 <argint>
  argint(1, &t);
    80003a18:	fdc40593          	addi	a1,s0,-36
    80003a1c:	4505                	li	a0,1
    80003a1e:	e65ff0ef          	jal	80003882 <argint>
  addr = myproc()->sz;
    80003a22:	e3dfe0ef          	jal	8000285e <myproc>
    80003a26:	6524                	ld	s1,72(a0)

  if(t == SBRK_EAGER || n < 0) {
    80003a28:	fdc42703          	lw	a4,-36(s0)
    80003a2c:	4785                	li	a5,1
    80003a2e:	02f70163          	beq	a4,a5,80003a50 <sys_sbrk+0x4c>
    80003a32:	fd842783          	lw	a5,-40(s0)
    80003a36:	0007cd63          	bltz	a5,80003a50 <sys_sbrk+0x4c>
    }
  } else {
    // Lazily allocate memory for this process: increase its memory
    // size but don't allocate memory. If the processes uses the
    // memory, vmfault() will allocate it.
    if(addr + n < addr)
    80003a3a:	97a6                	add	a5,a5,s1
    80003a3c:	0297e863          	bltu	a5,s1,80003a6c <sys_sbrk+0x68>
      return -1;
    myproc()->sz += n;
    80003a40:	e1ffe0ef          	jal	8000285e <myproc>
    80003a44:	fd842703          	lw	a4,-40(s0)
    80003a48:	653c                	ld	a5,72(a0)
    80003a4a:	97ba                	add	a5,a5,a4
    80003a4c:	e53c                	sd	a5,72(a0)
    80003a4e:	a039                	j	80003a5c <sys_sbrk+0x58>
    if(growproc(n) < 0) {
    80003a50:	fd842503          	lw	a0,-40(s0)
    80003a54:	8efff0ef          	jal	80003342 <growproc>
    80003a58:	00054863          	bltz	a0,80003a68 <sys_sbrk+0x64>
  }
  return addr;
}
    80003a5c:	8526                	mv	a0,s1
    80003a5e:	70a2                	ld	ra,40(sp)
    80003a60:	7402                	ld	s0,32(sp)
    80003a62:	64e2                	ld	s1,24(sp)
    80003a64:	6145                	addi	sp,sp,48
    80003a66:	8082                	ret
      return -1;
    80003a68:	54fd                	li	s1,-1
    80003a6a:	bfcd                	j	80003a5c <sys_sbrk+0x58>
      return -1;
    80003a6c:	54fd                	li	s1,-1
    80003a6e:	b7fd                	j	80003a5c <sys_sbrk+0x58>

0000000080003a70 <sys_crashlog>:

uint64
sys_crashlog(void)
{
    80003a70:	1101                	addi	sp,sp,-32
    80003a72:	ec06                	sd	ra,24(sp)
    80003a74:	e822                	sd	s0,16(sp)
    80003a76:	1000                	addi	s0,sp,32
  int enable, point;
  argint(0, &enable);
    80003a78:	fec40593          	addi	a1,s0,-20
    80003a7c:	4501                	li	a0,0
    80003a7e:	e05ff0ef          	jal	80003882 <argint>
  argint(1, &point);
    80003a82:	fe840593          	addi	a1,s0,-24
    80003a86:	4505                	li	a0,1
    80003a88:	dfbff0ef          	jal	80003882 <argint>
  crash_in_commit = enable;
    80003a8c:	fec42783          	lw	a5,-20(s0)
    80003a90:	00006717          	auipc	a4,0x6
    80003a94:	10f72823          	sw	a5,272(a4) # 80009ba0 <crash_in_commit>
  crash_point = point;
    80003a98:	fe842783          	lw	a5,-24(s0)
    80003a9c:	00006717          	auipc	a4,0x6
    80003aa0:	10f72023          	sw	a5,256(a4) # 80009b9c <crash_point>
  return 0;
    80003aa4:	4501                	li	a0,0
    80003aa6:	60e2                	ld	ra,24(sp)
    80003aa8:	6442                	ld	s0,16(sp)
    80003aaa:	6105                	addi	sp,sp,32
    80003aac:	8082                	ret

0000000080003aae <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    80003aae:	7179                	addi	sp,sp,-48
    80003ab0:	f406                	sd	ra,40(sp)
    80003ab2:	f022                	sd	s0,32(sp)
    80003ab4:	ec26                	sd	s1,24(sp)
    80003ab6:	e84a                	sd	s2,16(sp)
    80003ab8:	e44e                	sd	s3,8(sp)
    80003aba:	e052                	sd	s4,0(sp)
    80003abc:	1800                	addi	s0,sp,48
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    80003abe:	00005597          	auipc	a1,0x5
    80003ac2:	58258593          	addi	a1,a1,1410 # 80009040 <etext+0x1040>
    80003ac6:	00008517          	auipc	a0,0x8
    80003aca:	18a50513          	addi	a0,a0,394 # 8000bc50 <bcache>
    80003ace:	f4efd0ef          	jal	8000121c <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    80003ad2:	00010797          	auipc	a5,0x10
    80003ad6:	17e78793          	addi	a5,a5,382 # 80013c50 <bcache+0x8000>
    80003ada:	00010717          	auipc	a4,0x10
    80003ade:	3de70713          	addi	a4,a4,990 # 80013eb8 <bcache+0x8268>
    80003ae2:	2ae7b823          	sd	a4,688(a5)
  bcache.head.next = &bcache.head;
    80003ae6:	2ae7bc23          	sd	a4,696(a5)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80003aea:	00008497          	auipc	s1,0x8
    80003aee:	17e48493          	addi	s1,s1,382 # 8000bc68 <bcache+0x18>
    b->next = bcache.head.next;
    80003af2:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    80003af4:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    80003af6:	00005a17          	auipc	s4,0x5
    80003afa:	552a0a13          	addi	s4,s4,1362 # 80009048 <etext+0x1048>
    b->next = bcache.head.next;
    80003afe:	2b893783          	ld	a5,696(s2)
    80003b02:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    80003b04:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80003b08:	85d2                	mv	a1,s4
    80003b0a:	01048513          	addi	a0,s1,16
    80003b0e:	3dc010ef          	jal	80004eea <initsleeplock>
    bcache.head.next->prev = b;
    80003b12:	2b893783          	ld	a5,696(s2)
    80003b16:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80003b18:	2a993c23          	sd	s1,696(s2)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
    80003b1c:	45848493          	addi	s1,s1,1112
    80003b20:	fd349fe3          	bne	s1,s3,80003afe <binit+0x50>
  }
}
    80003b24:	70a2                	ld	ra,40(sp)
    80003b26:	7402                	ld	s0,32(sp)
    80003b28:	64e2                	ld	s1,24(sp)
    80003b2a:	6942                	ld	s2,16(sp)
    80003b2c:	69a2                	ld	s3,8(sp)
    80003b2e:	6a02                	ld	s4,0(sp)
    80003b30:	6145                	addi	sp,sp,48
    80003b32:	8082                	ret

0000000080003b34 <bread>:
}

// Return a locked buf with the contents of the indicated block.
struct buf*
bread(uint dev, uint blockno)
{
    80003b34:	7179                	addi	sp,sp,-48
    80003b36:	f406                	sd	ra,40(sp)
    80003b38:	f022                	sd	s0,32(sp)
    80003b3a:	ec26                	sd	s1,24(sp)
    80003b3c:	e84a                	sd	s2,16(sp)
    80003b3e:	e44e                	sd	s3,8(sp)
    80003b40:	1800                	addi	s0,sp,48
    80003b42:	892a                	mv	s2,a0
    80003b44:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    80003b46:	00008517          	auipc	a0,0x8
    80003b4a:	10a50513          	addi	a0,a0,266 # 8000bc50 <bcache>
    80003b4e:	f14fd0ef          	jal	80001262 <acquire>
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
    80003b52:	00010497          	auipc	s1,0x10
    80003b56:	3b64b483          	ld	s1,950(s1) # 80013f08 <bcache+0x82b8>
    80003b5a:	00010797          	auipc	a5,0x10
    80003b5e:	35e78793          	addi	a5,a5,862 # 80013eb8 <bcache+0x8268>
    80003b62:	02f48b63          	beq	s1,a5,80003b98 <bread+0x64>
    80003b66:	873e                	mv	a4,a5
    80003b68:	a021                	j	80003b70 <bread+0x3c>
    80003b6a:	68a4                	ld	s1,80(s1)
    80003b6c:	02e48663          	beq	s1,a4,80003b98 <bread+0x64>
    if(b->dev == dev && b->blockno == blockno){
    80003b70:	449c                	lw	a5,8(s1)
    80003b72:	ff279ce3          	bne	a5,s2,80003b6a <bread+0x36>
    80003b76:	44dc                	lw	a5,12(s1)
    80003b78:	ff3799e3          	bne	a5,s3,80003b6a <bread+0x36>
      b->refcnt++;
    80003b7c:	40bc                	lw	a5,64(s1)
    80003b7e:	2785                	addiw	a5,a5,1
    80003b80:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80003b82:	00008517          	auipc	a0,0x8
    80003b86:	0ce50513          	addi	a0,a0,206 # 8000bc50 <bcache>
    80003b8a:	f1cfd0ef          	jal	800012a6 <release>
      acquiresleep(&b->lock);
    80003b8e:	01048513          	addi	a0,s1,16
    80003b92:	38e010ef          	jal	80004f20 <acquiresleep>
      return b;
    80003b96:	a889                	j	80003be8 <bread+0xb4>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80003b98:	00010497          	auipc	s1,0x10
    80003b9c:	3684b483          	ld	s1,872(s1) # 80013f00 <bcache+0x82b0>
    80003ba0:	00010797          	auipc	a5,0x10
    80003ba4:	31878793          	addi	a5,a5,792 # 80013eb8 <bcache+0x8268>
    80003ba8:	00f48863          	beq	s1,a5,80003bb8 <bread+0x84>
    80003bac:	873e                	mv	a4,a5
    if(b->refcnt == 0) {
    80003bae:	40bc                	lw	a5,64(s1)
    80003bb0:	cb91                	beqz	a5,80003bc4 <bread+0x90>
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
    80003bb2:	64a4                	ld	s1,72(s1)
    80003bb4:	fee49de3          	bne	s1,a4,80003bae <bread+0x7a>
  panic("bget: no buffers");
    80003bb8:	00005517          	auipc	a0,0x5
    80003bbc:	49850513          	addi	a0,a0,1176 # 80009050 <etext+0x1050>
    80003bc0:	e87fc0ef          	jal	80000a46 <panic>
      b->dev = dev;
    80003bc4:	0124a423          	sw	s2,8(s1)
      b->blockno = blockno;
    80003bc8:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    80003bcc:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    80003bd0:	4785                	li	a5,1
    80003bd2:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    80003bd4:	00008517          	auipc	a0,0x8
    80003bd8:	07c50513          	addi	a0,a0,124 # 8000bc50 <bcache>
    80003bdc:	ecafd0ef          	jal	800012a6 <release>
      acquiresleep(&b->lock);
    80003be0:	01048513          	addi	a0,s1,16
    80003be4:	33c010ef          	jal	80004f20 <acquiresleep>
  struct buf *b;

  b = bget(dev, blockno);
  if(!b->valid) {
    80003be8:	409c                	lw	a5,0(s1)
    80003bea:	cb89                	beqz	a5,80003bfc <bread+0xc8>
    virtio_disk_rw(b, 0);
    b->valid = 1;
  }
  return b;
}
    80003bec:	8526                	mv	a0,s1
    80003bee:	70a2                	ld	ra,40(sp)
    80003bf0:	7402                	ld	s0,32(sp)
    80003bf2:	64e2                	ld	s1,24(sp)
    80003bf4:	6942                	ld	s2,16(sp)
    80003bf6:	69a2                	ld	s3,8(sp)
    80003bf8:	6145                	addi	sp,sp,48
    80003bfa:	8082                	ret
    virtio_disk_rw(b, 0);
    80003bfc:	4581                	li	a1,0
    80003bfe:	8526                	mv	a0,s1
    80003c00:	56f020ef          	jal	8000696e <virtio_disk_rw>
    b->valid = 1;
    80003c04:	4785                	li	a5,1
    80003c06:	c09c                	sw	a5,0(s1)
  return b;
    80003c08:	b7d5                	j	80003bec <bread+0xb8>

0000000080003c0a <bwrite>:

// Write b's contents to disk.  Must be locked.
void
bwrite(struct buf *b)
{
    80003c0a:	1101                	addi	sp,sp,-32
    80003c0c:	ec06                	sd	ra,24(sp)
    80003c0e:	e822                	sd	s0,16(sp)
    80003c10:	e426                	sd	s1,8(sp)
    80003c12:	1000                	addi	s0,sp,32
    80003c14:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80003c16:	0541                	addi	a0,a0,16
    80003c18:	386010ef          	jal	80004f9e <holdingsleep>
    80003c1c:	c911                	beqz	a0,80003c30 <bwrite+0x26>
    panic("bwrite");
  virtio_disk_rw(b, 1);
    80003c1e:	4585                	li	a1,1
    80003c20:	8526                	mv	a0,s1
    80003c22:	54d020ef          	jal	8000696e <virtio_disk_rw>
}
    80003c26:	60e2                	ld	ra,24(sp)
    80003c28:	6442                	ld	s0,16(sp)
    80003c2a:	64a2                	ld	s1,8(sp)
    80003c2c:	6105                	addi	sp,sp,32
    80003c2e:	8082                	ret
    panic("bwrite");
    80003c30:	00005517          	auipc	a0,0x5
    80003c34:	43850513          	addi	a0,a0,1080 # 80009068 <etext+0x1068>
    80003c38:	e0ffc0ef          	jal	80000a46 <panic>

0000000080003c3c <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    80003c3c:	1101                	addi	sp,sp,-32
    80003c3e:	ec06                	sd	ra,24(sp)
    80003c40:	e822                	sd	s0,16(sp)
    80003c42:	e426                	sd	s1,8(sp)
    80003c44:	e04a                	sd	s2,0(sp)
    80003c46:	1000                	addi	s0,sp,32
    80003c48:	84aa                	mv	s1,a0
  if(!holdingsleep(&b->lock))
    80003c4a:	01050913          	addi	s2,a0,16
    80003c4e:	854a                	mv	a0,s2
    80003c50:	34e010ef          	jal	80004f9e <holdingsleep>
    80003c54:	c125                	beqz	a0,80003cb4 <brelse+0x78>
    panic("brelse");

  releasesleep(&b->lock);
    80003c56:	854a                	mv	a0,s2
    80003c58:	30e010ef          	jal	80004f66 <releasesleep>

  acquire(&bcache.lock);
    80003c5c:	00008517          	auipc	a0,0x8
    80003c60:	ff450513          	addi	a0,a0,-12 # 8000bc50 <bcache>
    80003c64:	dfefd0ef          	jal	80001262 <acquire>
  b->refcnt--;
    80003c68:	40bc                	lw	a5,64(s1)
    80003c6a:	37fd                	addiw	a5,a5,-1
    80003c6c:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    80003c6e:	e79d                	bnez	a5,80003c9c <brelse+0x60>
    // no one is waiting for it.
    b->next->prev = b->prev;
    80003c70:	68b8                	ld	a4,80(s1)
    80003c72:	64bc                	ld	a5,72(s1)
    80003c74:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    80003c76:	68b8                	ld	a4,80(s1)
    80003c78:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    80003c7a:	00010797          	auipc	a5,0x10
    80003c7e:	fd678793          	addi	a5,a5,-42 # 80013c50 <bcache+0x8000>
    80003c82:	2b87b703          	ld	a4,696(a5)
    80003c86:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    80003c88:	00010717          	auipc	a4,0x10
    80003c8c:	23070713          	addi	a4,a4,560 # 80013eb8 <bcache+0x8268>
    80003c90:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    80003c92:	2b87b703          	ld	a4,696(a5)
    80003c96:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80003c98:	2a97bc23          	sd	s1,696(a5)
  }
  
  release(&bcache.lock);
    80003c9c:	00008517          	auipc	a0,0x8
    80003ca0:	fb450513          	addi	a0,a0,-76 # 8000bc50 <bcache>
    80003ca4:	e02fd0ef          	jal	800012a6 <release>
}
    80003ca8:	60e2                	ld	ra,24(sp)
    80003caa:	6442                	ld	s0,16(sp)
    80003cac:	64a2                	ld	s1,8(sp)
    80003cae:	6902                	ld	s2,0(sp)
    80003cb0:	6105                	addi	sp,sp,32
    80003cb2:	8082                	ret
    panic("brelse");
    80003cb4:	00005517          	auipc	a0,0x5
    80003cb8:	3bc50513          	addi	a0,a0,956 # 80009070 <etext+0x1070>
    80003cbc:	d8bfc0ef          	jal	80000a46 <panic>

0000000080003cc0 <bpin>:

void
bpin(struct buf *b) {
    80003cc0:	1101                	addi	sp,sp,-32
    80003cc2:	ec06                	sd	ra,24(sp)
    80003cc4:	e822                	sd	s0,16(sp)
    80003cc6:	e426                	sd	s1,8(sp)
    80003cc8:	1000                	addi	s0,sp,32
    80003cca:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80003ccc:	00008517          	auipc	a0,0x8
    80003cd0:	f8450513          	addi	a0,a0,-124 # 8000bc50 <bcache>
    80003cd4:	d8efd0ef          	jal	80001262 <acquire>
  b->refcnt++;
    80003cd8:	40bc                	lw	a5,64(s1)
    80003cda:	2785                	addiw	a5,a5,1
    80003cdc:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80003cde:	00008517          	auipc	a0,0x8
    80003ce2:	f7250513          	addi	a0,a0,-142 # 8000bc50 <bcache>
    80003ce6:	dc0fd0ef          	jal	800012a6 <release>
}
    80003cea:	60e2                	ld	ra,24(sp)
    80003cec:	6442                	ld	s0,16(sp)
    80003cee:	64a2                	ld	s1,8(sp)
    80003cf0:	6105                	addi	sp,sp,32
    80003cf2:	8082                	ret

0000000080003cf4 <bunpin>:

void
bunpin(struct buf *b) {
    80003cf4:	1101                	addi	sp,sp,-32
    80003cf6:	ec06                	sd	ra,24(sp)
    80003cf8:	e822                	sd	s0,16(sp)
    80003cfa:	e426                	sd	s1,8(sp)
    80003cfc:	1000                	addi	s0,sp,32
    80003cfe:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    80003d00:	00008517          	auipc	a0,0x8
    80003d04:	f5050513          	addi	a0,a0,-176 # 8000bc50 <bcache>
    80003d08:	d5afd0ef          	jal	80001262 <acquire>
  b->refcnt--;
    80003d0c:	40bc                	lw	a5,64(s1)
    80003d0e:	37fd                	addiw	a5,a5,-1
    80003d10:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    80003d12:	00008517          	auipc	a0,0x8
    80003d16:	f3e50513          	addi	a0,a0,-194 # 8000bc50 <bcache>
    80003d1a:	d8cfd0ef          	jal	800012a6 <release>
}
    80003d1e:	60e2                	ld	ra,24(sp)
    80003d20:	6442                	ld	s0,16(sp)
    80003d22:	64a2                	ld	s1,8(sp)
    80003d24:	6105                	addi	sp,sp,32
    80003d26:	8082                	ret

0000000080003d28 <bfree>:
}

// Free a disk block.
static void
bfree(int dev, uint b)
{
    80003d28:	1101                	addi	sp,sp,-32
    80003d2a:	ec06                	sd	ra,24(sp)
    80003d2c:	e822                	sd	s0,16(sp)
    80003d2e:	e426                	sd	s1,8(sp)
    80003d30:	e04a                	sd	s2,0(sp)
    80003d32:	1000                	addi	s0,sp,32
    80003d34:	84ae                	mv	s1,a1
  struct buf *bp;
  int bi, m;

  bp = bread(dev, BBLOCK(b, sb));
    80003d36:	00d5d79b          	srliw	a5,a1,0xd
    80003d3a:	00010597          	auipc	a1,0x10
    80003d3e:	5f25a583          	lw	a1,1522(a1) # 8001432c <sb+0x1c>
    80003d42:	9dbd                	addw	a1,a1,a5
    80003d44:	df1ff0ef          	jal	80003b34 <bread>
  bi = b % BPB;
  m = 1 << (bi % 8);
    80003d48:	0074f713          	andi	a4,s1,7
    80003d4c:	4785                	li	a5,1
    80003d4e:	00e797bb          	sllw	a5,a5,a4
  bi = b % BPB;
    80003d52:	14ce                	slli	s1,s1,0x33
  if((bp->data[bi/8] & m) == 0)
    80003d54:	90d9                	srli	s1,s1,0x36
    80003d56:	00950733          	add	a4,a0,s1
    80003d5a:	05874703          	lbu	a4,88(a4)
    80003d5e:	00e7f6b3          	and	a3,a5,a4
    80003d62:	c29d                	beqz	a3,80003d88 <bfree+0x60>
    80003d64:	892a                	mv	s2,a0
    panic("freeing free block");
  bp->data[bi/8] &= ~m;
    80003d66:	94aa                	add	s1,s1,a0
    80003d68:	fff7c793          	not	a5,a5
    80003d6c:	8f7d                	and	a4,a4,a5
    80003d6e:	04e48c23          	sb	a4,88(s1)
  log_write(bp);
    80003d72:	0b4010ef          	jal	80004e26 <log_write>
  brelse(bp);
    80003d76:	854a                	mv	a0,s2
    80003d78:	ec5ff0ef          	jal	80003c3c <brelse>
}
    80003d7c:	60e2                	ld	ra,24(sp)
    80003d7e:	6442                	ld	s0,16(sp)
    80003d80:	64a2                	ld	s1,8(sp)
    80003d82:	6902                	ld	s2,0(sp)
    80003d84:	6105                	addi	sp,sp,32
    80003d86:	8082                	ret
    panic("freeing free block");
    80003d88:	00005517          	auipc	a0,0x5
    80003d8c:	2f050513          	addi	a0,a0,752 # 80009078 <etext+0x1078>
    80003d90:	cb7fc0ef          	jal	80000a46 <panic>

0000000080003d94 <balloc>:
{
    80003d94:	715d                	addi	sp,sp,-80
    80003d96:	e486                	sd	ra,72(sp)
    80003d98:	e0a2                	sd	s0,64(sp)
    80003d9a:	fc26                	sd	s1,56(sp)
    80003d9c:	0880                	addi	s0,sp,80
  for(b = 0; b < sb.size; b += BPB){
    80003d9e:	00010797          	auipc	a5,0x10
    80003da2:	5767a783          	lw	a5,1398(a5) # 80014314 <sb+0x4>
    80003da6:	0e078263          	beqz	a5,80003e8a <balloc+0xf6>
    80003daa:	f84a                	sd	s2,48(sp)
    80003dac:	f44e                	sd	s3,40(sp)
    80003dae:	f052                	sd	s4,32(sp)
    80003db0:	ec56                	sd	s5,24(sp)
    80003db2:	e85a                	sd	s6,16(sp)
    80003db4:	e45e                	sd	s7,8(sp)
    80003db6:	e062                	sd	s8,0(sp)
    80003db8:	8baa                	mv	s7,a0
    80003dba:	4a81                	li	s5,0
    bp = bread(dev, BBLOCK(b, sb));
    80003dbc:	00010b17          	auipc	s6,0x10
    80003dc0:	554b0b13          	addi	s6,s6,1364 # 80014310 <sb>
      m = 1 << (bi % 8);
    80003dc4:	4985                	li	s3,1
    for(bi = 0; bi < BPB && b + bi < sb.size; bi++){
    80003dc6:	6a09                	lui	s4,0x2
  for(b = 0; b < sb.size; b += BPB){
    80003dc8:	6c09                	lui	s8,0x2
    80003dca:	a09d                	j	80003e30 <balloc+0x9c>
        bp->data[bi/8] |= m;  // Mark block in use.
    80003dcc:	97ca                	add	a5,a5,s2
    80003dce:	8e55                	or	a2,a2,a3
    80003dd0:	04c78c23          	sb	a2,88(a5)
        log_write(bp);
    80003dd4:	854a                	mv	a0,s2
    80003dd6:	050010ef          	jal	80004e26 <log_write>
        brelse(bp);
    80003dda:	854a                	mv	a0,s2
    80003ddc:	e61ff0ef          	jal	80003c3c <brelse>
  bp = bread(dev, bno);
    80003de0:	85a6                	mv	a1,s1
    80003de2:	855e                	mv	a0,s7
    80003de4:	d51ff0ef          	jal	80003b34 <bread>
    80003de8:	892a                	mv	s2,a0
  memset(bp->data, 0, BSIZE);
    80003dea:	40000613          	li	a2,1024
    80003dee:	4581                	li	a1,0
    80003df0:	05850513          	addi	a0,a0,88
    80003df4:	ceefd0ef          	jal	800012e2 <memset>
  log_write(bp);
    80003df8:	854a                	mv	a0,s2
    80003dfa:	02c010ef          	jal	80004e26 <log_write>
  brelse(bp);
    80003dfe:	854a                	mv	a0,s2
    80003e00:	e3dff0ef          	jal	80003c3c <brelse>
}
    80003e04:	7942                	ld	s2,48(sp)
    80003e06:	79a2                	ld	s3,40(sp)
    80003e08:	7a02                	ld	s4,32(sp)
    80003e0a:	6ae2                	ld	s5,24(sp)
    80003e0c:	6b42                	ld	s6,16(sp)
    80003e0e:	6ba2                	ld	s7,8(sp)
    80003e10:	6c02                	ld	s8,0(sp)
}
    80003e12:	8526                	mv	a0,s1
    80003e14:	60a6                	ld	ra,72(sp)
    80003e16:	6406                	ld	s0,64(sp)
    80003e18:	74e2                	ld	s1,56(sp)
    80003e1a:	6161                	addi	sp,sp,80
    80003e1c:	8082                	ret
    brelse(bp);
    80003e1e:	854a                	mv	a0,s2
    80003e20:	e1dff0ef          	jal	80003c3c <brelse>
  for(b = 0; b < sb.size; b += BPB){
    80003e24:	015c0abb          	addw	s5,s8,s5
    80003e28:	004b2783          	lw	a5,4(s6)
    80003e2c:	04faf863          	bgeu	s5,a5,80003e7c <balloc+0xe8>
    bp = bread(dev, BBLOCK(b, sb));
    80003e30:	40dad59b          	sraiw	a1,s5,0xd
    80003e34:	01cb2783          	lw	a5,28(s6)
    80003e38:	9dbd                	addw	a1,a1,a5
    80003e3a:	855e                	mv	a0,s7
    80003e3c:	cf9ff0ef          	jal	80003b34 <bread>
    80003e40:	892a                	mv	s2,a0
    for(bi = 0; bi < BPB && b + bi < sb.size; bi++){
    80003e42:	004b2503          	lw	a0,4(s6)
    80003e46:	84d6                	mv	s1,s5
    80003e48:	4701                	li	a4,0
    80003e4a:	fca4fae3          	bgeu	s1,a0,80003e1e <balloc+0x8a>
      m = 1 << (bi % 8);
    80003e4e:	00777693          	andi	a3,a4,7
    80003e52:	00d996bb          	sllw	a3,s3,a3
      if((bp->data[bi/8] & m) == 0){  // Is block free?
    80003e56:	41f7579b          	sraiw	a5,a4,0x1f
    80003e5a:	01d7d79b          	srliw	a5,a5,0x1d
    80003e5e:	9fb9                	addw	a5,a5,a4
    80003e60:	4037d79b          	sraiw	a5,a5,0x3
    80003e64:	00f90633          	add	a2,s2,a5
    80003e68:	05864603          	lbu	a2,88(a2)
    80003e6c:	00c6f5b3          	and	a1,a3,a2
    80003e70:	ddb1                	beqz	a1,80003dcc <balloc+0x38>
    for(bi = 0; bi < BPB && b + bi < sb.size; bi++){
    80003e72:	2705                	addiw	a4,a4,1
    80003e74:	2485                	addiw	s1,s1,1
    80003e76:	fd471ae3          	bne	a4,s4,80003e4a <balloc+0xb6>
    80003e7a:	b755                	j	80003e1e <balloc+0x8a>
    80003e7c:	7942                	ld	s2,48(sp)
    80003e7e:	79a2                	ld	s3,40(sp)
    80003e80:	7a02                	ld	s4,32(sp)
    80003e82:	6ae2                	ld	s5,24(sp)
    80003e84:	6b42                	ld	s6,16(sp)
    80003e86:	6ba2                	ld	s7,8(sp)
    80003e88:	6c02                	ld	s8,0(sp)
  printf("balloc: out of blocks\n");
    80003e8a:	00005517          	auipc	a0,0x5
    80003e8e:	20650513          	addi	a0,a0,518 # 80009090 <etext+0x1090>
    80003e92:	88bfc0ef          	jal	8000071c <printf>
  return 0;
    80003e96:	4481                	li	s1,0
    80003e98:	bfad                	j	80003e12 <balloc+0x7e>

0000000080003e9a <bmap>:
// Return the disk block address of the nth block in inode ip.
// If there is no such block, bmap allocates one.
// returns 0 if out of disk space.
static uint
bmap(struct inode *ip, uint bn)
{
    80003e9a:	7179                	addi	sp,sp,-48
    80003e9c:	f406                	sd	ra,40(sp)
    80003e9e:	f022                	sd	s0,32(sp)
    80003ea0:	ec26                	sd	s1,24(sp)
    80003ea2:	e84a                	sd	s2,16(sp)
    80003ea4:	e44e                	sd	s3,8(sp)
    80003ea6:	1800                	addi	s0,sp,48
    80003ea8:	892a                	mv	s2,a0
  uint addr, *a;
  struct buf *bp;

  if(bn < NDIRECT){
    80003eaa:	47ad                	li	a5,11
    80003eac:	02b7e363          	bltu	a5,a1,80003ed2 <bmap+0x38>
    if((addr = ip->addrs[bn]) == 0){
    80003eb0:	02059793          	slli	a5,a1,0x20
    80003eb4:	01e7d593          	srli	a1,a5,0x1e
    80003eb8:	00b509b3          	add	s3,a0,a1
    80003ebc:	0509a483          	lw	s1,80(s3)
    80003ec0:	e0b5                	bnez	s1,80003f24 <bmap+0x8a>
      addr = balloc(ip->dev);
    80003ec2:	4108                	lw	a0,0(a0)
    80003ec4:	ed1ff0ef          	jal	80003d94 <balloc>
    80003ec8:	84aa                	mv	s1,a0
      if(addr == 0)
    80003eca:	cd29                	beqz	a0,80003f24 <bmap+0x8a>
        return 0;
      ip->addrs[bn] = addr;
    80003ecc:	04a9a823          	sw	a0,80(s3)
    80003ed0:	a891                	j	80003f24 <bmap+0x8a>
    }
    return addr;
  }
  bn -= NDIRECT;
    80003ed2:	ff45879b          	addiw	a5,a1,-12
    80003ed6:	873e                	mv	a4,a5
    80003ed8:	89be                	mv	s3,a5

  if(bn < NINDIRECT){
    80003eda:	0ff00793          	li	a5,255
    80003ede:	06e7e763          	bltu	a5,a4,80003f4c <bmap+0xb2>
    // Load indirect block, allocating if necessary.
    if((addr = ip->addrs[NDIRECT]) == 0){
    80003ee2:	08052483          	lw	s1,128(a0)
    80003ee6:	e891                	bnez	s1,80003efa <bmap+0x60>
      addr = balloc(ip->dev);
    80003ee8:	4108                	lw	a0,0(a0)
    80003eea:	eabff0ef          	jal	80003d94 <balloc>
    80003eee:	84aa                	mv	s1,a0
      if(addr == 0)
    80003ef0:	c915                	beqz	a0,80003f24 <bmap+0x8a>
    80003ef2:	e052                	sd	s4,0(sp)
        return 0;
      ip->addrs[NDIRECT] = addr;
    80003ef4:	08a92023          	sw	a0,128(s2)
    80003ef8:	a011                	j	80003efc <bmap+0x62>
    80003efa:	e052                	sd	s4,0(sp)
    }
    bp = bread(ip->dev, addr);
    80003efc:	85a6                	mv	a1,s1
    80003efe:	00092503          	lw	a0,0(s2)
    80003f02:	c33ff0ef          	jal	80003b34 <bread>
    80003f06:	8a2a                	mv	s4,a0
    a = (uint*)bp->data;
    80003f08:	05850793          	addi	a5,a0,88
    if((addr = a[bn]) == 0){
    80003f0c:	02099713          	slli	a4,s3,0x20
    80003f10:	01e75593          	srli	a1,a4,0x1e
    80003f14:	97ae                	add	a5,a5,a1
    80003f16:	89be                	mv	s3,a5
    80003f18:	4384                	lw	s1,0(a5)
    80003f1a:	cc89                	beqz	s1,80003f34 <bmap+0x9a>
      if(addr){
        a[bn] = addr;
        log_write(bp);
      }
    }
    brelse(bp);
    80003f1c:	8552                	mv	a0,s4
    80003f1e:	d1fff0ef          	jal	80003c3c <brelse>
    return addr;
    80003f22:	6a02                	ld	s4,0(sp)
  }

  panic("bmap: out of range");
}
    80003f24:	8526                	mv	a0,s1
    80003f26:	70a2                	ld	ra,40(sp)
    80003f28:	7402                	ld	s0,32(sp)
    80003f2a:	64e2                	ld	s1,24(sp)
    80003f2c:	6942                	ld	s2,16(sp)
    80003f2e:	69a2                	ld	s3,8(sp)
    80003f30:	6145                	addi	sp,sp,48
    80003f32:	8082                	ret
      addr = balloc(ip->dev);
    80003f34:	00092503          	lw	a0,0(s2)
    80003f38:	e5dff0ef          	jal	80003d94 <balloc>
    80003f3c:	84aa                	mv	s1,a0
      if(addr){
    80003f3e:	dd79                	beqz	a0,80003f1c <bmap+0x82>
        a[bn] = addr;
    80003f40:	00a9a023          	sw	a0,0(s3)
        log_write(bp);
    80003f44:	8552                	mv	a0,s4
    80003f46:	6e1000ef          	jal	80004e26 <log_write>
    80003f4a:	bfc9                	j	80003f1c <bmap+0x82>
    80003f4c:	e052                	sd	s4,0(sp)
  panic("bmap: out of range");
    80003f4e:	00005517          	auipc	a0,0x5
    80003f52:	15a50513          	addi	a0,a0,346 # 800090a8 <etext+0x10a8>
    80003f56:	af1fc0ef          	jal	80000a46 <panic>

0000000080003f5a <iget>:
{
    80003f5a:	7179                	addi	sp,sp,-48
    80003f5c:	f406                	sd	ra,40(sp)
    80003f5e:	f022                	sd	s0,32(sp)
    80003f60:	ec26                	sd	s1,24(sp)
    80003f62:	e84a                	sd	s2,16(sp)
    80003f64:	e44e                	sd	s3,8(sp)
    80003f66:	e052                	sd	s4,0(sp)
    80003f68:	1800                	addi	s0,sp,48
    80003f6a:	892a                	mv	s2,a0
    80003f6c:	8a2e                	mv	s4,a1
  acquire(&itable.lock);
    80003f6e:	00010517          	auipc	a0,0x10
    80003f72:	3c250513          	addi	a0,a0,962 # 80014330 <itable>
    80003f76:	aecfd0ef          	jal	80001262 <acquire>
  empty = 0;
    80003f7a:	4981                	li	s3,0
  for(ip = &itable.inode[0]; ip < &itable.inode[NINODE]; ip++){
    80003f7c:	00010497          	auipc	s1,0x10
    80003f80:	3cc48493          	addi	s1,s1,972 # 80014348 <itable+0x18>
    80003f84:	00012697          	auipc	a3,0x12
    80003f88:	e5468693          	addi	a3,a3,-428 # 80015dd8 <log>
    80003f8c:	a809                	j	80003f9e <iget+0x44>
    if(empty == 0 && ip->ref == 0)    // Remember empty slot.
    80003f8e:	e781                	bnez	a5,80003f96 <iget+0x3c>
    80003f90:	00099363          	bnez	s3,80003f96 <iget+0x3c>
      empty = ip;
    80003f94:	89a6                	mv	s3,s1
  for(ip = &itable.inode[0]; ip < &itable.inode[NINODE]; ip++){
    80003f96:	08848493          	addi	s1,s1,136
    80003f9a:	02d48563          	beq	s1,a3,80003fc4 <iget+0x6a>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
    80003f9e:	449c                	lw	a5,8(s1)
    80003fa0:	fef057e3          	blez	a5,80003f8e <iget+0x34>
    80003fa4:	4098                	lw	a4,0(s1)
    80003fa6:	ff2718e3          	bne	a4,s2,80003f96 <iget+0x3c>
    80003faa:	40d8                	lw	a4,4(s1)
    80003fac:	ff4715e3          	bne	a4,s4,80003f96 <iget+0x3c>
      ip->ref++;
    80003fb0:	2785                	addiw	a5,a5,1
    80003fb2:	c49c                	sw	a5,8(s1)
      release(&itable.lock);
    80003fb4:	00010517          	auipc	a0,0x10
    80003fb8:	37c50513          	addi	a0,a0,892 # 80014330 <itable>
    80003fbc:	aeafd0ef          	jal	800012a6 <release>
      return ip;
    80003fc0:	89a6                	mv	s3,s1
    80003fc2:	a015                	j	80003fe6 <iget+0x8c>
  if(empty == 0)
    80003fc4:	02098a63          	beqz	s3,80003ff8 <iget+0x9e>
  ip->dev = dev;
    80003fc8:	0129a023          	sw	s2,0(s3)
  ip->inum = inum;
    80003fcc:	0149a223          	sw	s4,4(s3)
  ip->ref = 1;
    80003fd0:	4785                	li	a5,1
    80003fd2:	00f9a423          	sw	a5,8(s3)
  ip->valid = 0;
    80003fd6:	0409a023          	sw	zero,64(s3)
  release(&itable.lock);
    80003fda:	00010517          	auipc	a0,0x10
    80003fde:	35650513          	addi	a0,a0,854 # 80014330 <itable>
    80003fe2:	ac4fd0ef          	jal	800012a6 <release>
}
    80003fe6:	854e                	mv	a0,s3
    80003fe8:	70a2                	ld	ra,40(sp)
    80003fea:	7402                	ld	s0,32(sp)
    80003fec:	64e2                	ld	s1,24(sp)
    80003fee:	6942                	ld	s2,16(sp)
    80003ff0:	69a2                	ld	s3,8(sp)
    80003ff2:	6a02                	ld	s4,0(sp)
    80003ff4:	6145                	addi	sp,sp,48
    80003ff6:	8082                	ret
    panic("iget: no inodes");
    80003ff8:	00005517          	auipc	a0,0x5
    80003ffc:	0c850513          	addi	a0,a0,200 # 800090c0 <etext+0x10c0>
    80004000:	a47fc0ef          	jal	80000a46 <panic>

0000000080004004 <iinit>:
{
    80004004:	7179                	addi	sp,sp,-48
    80004006:	f406                	sd	ra,40(sp)
    80004008:	f022                	sd	s0,32(sp)
    8000400a:	ec26                	sd	s1,24(sp)
    8000400c:	e84a                	sd	s2,16(sp)
    8000400e:	e44e                	sd	s3,8(sp)
    80004010:	1800                	addi	s0,sp,48
  initlock(&itable.lock, "itable");
    80004012:	00005597          	auipc	a1,0x5
    80004016:	0be58593          	addi	a1,a1,190 # 800090d0 <etext+0x10d0>
    8000401a:	00010517          	auipc	a0,0x10
    8000401e:	31650513          	addi	a0,a0,790 # 80014330 <itable>
    80004022:	9fafd0ef          	jal	8000121c <initlock>
  for(i = 0; i < NINODE; i++) {
    80004026:	00010497          	auipc	s1,0x10
    8000402a:	33248493          	addi	s1,s1,818 # 80014358 <itable+0x28>
    8000402e:	00012997          	auipc	s3,0x12
    80004032:	dba98993          	addi	s3,s3,-582 # 80015de8 <log+0x10>
    initsleeplock(&itable.inode[i].lock, "inode");
    80004036:	00005917          	auipc	s2,0x5
    8000403a:	0a290913          	addi	s2,s2,162 # 800090d8 <etext+0x10d8>
    8000403e:	85ca                	mv	a1,s2
    80004040:	8526                	mv	a0,s1
    80004042:	6a9000ef          	jal	80004eea <initsleeplock>
  for(i = 0; i < NINODE; i++) {
    80004046:	08848493          	addi	s1,s1,136
    8000404a:	ff349ae3          	bne	s1,s3,8000403e <iinit+0x3a>
}
    8000404e:	70a2                	ld	ra,40(sp)
    80004050:	7402                	ld	s0,32(sp)
    80004052:	64e2                	ld	s1,24(sp)
    80004054:	6942                	ld	s2,16(sp)
    80004056:	69a2                	ld	s3,8(sp)
    80004058:	6145                	addi	sp,sp,48
    8000405a:	8082                	ret

000000008000405c <ialloc>:
{
    8000405c:	7139                	addi	sp,sp,-64
    8000405e:	fc06                	sd	ra,56(sp)
    80004060:	f822                	sd	s0,48(sp)
    80004062:	0080                	addi	s0,sp,64
  for(inum = 1; inum < sb.ninodes; inum++){
    80004064:	00010717          	auipc	a4,0x10
    80004068:	2b872703          	lw	a4,696(a4) # 8001431c <sb+0xc>
    8000406c:	4785                	li	a5,1
    8000406e:	06e7f063          	bgeu	a5,a4,800040ce <ialloc+0x72>
    80004072:	f426                	sd	s1,40(sp)
    80004074:	f04a                	sd	s2,32(sp)
    80004076:	ec4e                	sd	s3,24(sp)
    80004078:	e852                	sd	s4,16(sp)
    8000407a:	e456                	sd	s5,8(sp)
    8000407c:	e05a                	sd	s6,0(sp)
    8000407e:	8aaa                	mv	s5,a0
    80004080:	8b2e                	mv	s6,a1
    80004082:	893e                	mv	s2,a5
    bp = bread(dev, IBLOCK(inum, sb));
    80004084:	00010a17          	auipc	s4,0x10
    80004088:	28ca0a13          	addi	s4,s4,652 # 80014310 <sb>
    8000408c:	00495593          	srli	a1,s2,0x4
    80004090:	018a2783          	lw	a5,24(s4)
    80004094:	9dbd                	addw	a1,a1,a5
    80004096:	8556                	mv	a0,s5
    80004098:	a9dff0ef          	jal	80003b34 <bread>
    8000409c:	84aa                	mv	s1,a0
    dip = (struct dinode*)bp->data + inum%IPB;
    8000409e:	05850993          	addi	s3,a0,88
    800040a2:	00f97793          	andi	a5,s2,15
    800040a6:	079a                	slli	a5,a5,0x6
    800040a8:	99be                	add	s3,s3,a5
    if(dip->type == 0){  // a free inode
    800040aa:	00099783          	lh	a5,0(s3)
    800040ae:	cb9d                	beqz	a5,800040e4 <ialloc+0x88>
    brelse(bp);
    800040b0:	b8dff0ef          	jal	80003c3c <brelse>
  for(inum = 1; inum < sb.ninodes; inum++){
    800040b4:	0905                	addi	s2,s2,1
    800040b6:	00ca2703          	lw	a4,12(s4)
    800040ba:	0009079b          	sext.w	a5,s2
    800040be:	fce7e7e3          	bltu	a5,a4,8000408c <ialloc+0x30>
    800040c2:	74a2                	ld	s1,40(sp)
    800040c4:	7902                	ld	s2,32(sp)
    800040c6:	69e2                	ld	s3,24(sp)
    800040c8:	6a42                	ld	s4,16(sp)
    800040ca:	6aa2                	ld	s5,8(sp)
    800040cc:	6b02                	ld	s6,0(sp)
  printf("ialloc: no inodes\n");
    800040ce:	00005517          	auipc	a0,0x5
    800040d2:	01250513          	addi	a0,a0,18 # 800090e0 <etext+0x10e0>
    800040d6:	e46fc0ef          	jal	8000071c <printf>
  return 0;
    800040da:	4501                	li	a0,0
}
    800040dc:	70e2                	ld	ra,56(sp)
    800040de:	7442                	ld	s0,48(sp)
    800040e0:	6121                	addi	sp,sp,64
    800040e2:	8082                	ret
      memset(dip, 0, sizeof(*dip));
    800040e4:	04000613          	li	a2,64
    800040e8:	4581                	li	a1,0
    800040ea:	854e                	mv	a0,s3
    800040ec:	9f6fd0ef          	jal	800012e2 <memset>
      dip->type = type;
    800040f0:	01699023          	sh	s6,0(s3)
      log_write(bp);   // mark it allocated on the disk
    800040f4:	8526                	mv	a0,s1
    800040f6:	531000ef          	jal	80004e26 <log_write>
      brelse(bp);
    800040fa:	8526                	mv	a0,s1
    800040fc:	b41ff0ef          	jal	80003c3c <brelse>
      return iget(dev, inum);
    80004100:	0009059b          	sext.w	a1,s2
    80004104:	8556                	mv	a0,s5
    80004106:	e55ff0ef          	jal	80003f5a <iget>
    8000410a:	74a2                	ld	s1,40(sp)
    8000410c:	7902                	ld	s2,32(sp)
    8000410e:	69e2                	ld	s3,24(sp)
    80004110:	6a42                	ld	s4,16(sp)
    80004112:	6aa2                	ld	s5,8(sp)
    80004114:	6b02                	ld	s6,0(sp)
    80004116:	b7d9                	j	800040dc <ialloc+0x80>

0000000080004118 <iupdate>:
{
    80004118:	1101                	addi	sp,sp,-32
    8000411a:	ec06                	sd	ra,24(sp)
    8000411c:	e822                	sd	s0,16(sp)
    8000411e:	e426                	sd	s1,8(sp)
    80004120:	e04a                	sd	s2,0(sp)
    80004122:	1000                	addi	s0,sp,32
    80004124:	84aa                	mv	s1,a0
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
    80004126:	415c                	lw	a5,4(a0)
    80004128:	0047d79b          	srliw	a5,a5,0x4
    8000412c:	00010597          	auipc	a1,0x10
    80004130:	1fc5a583          	lw	a1,508(a1) # 80014328 <sb+0x18>
    80004134:	9dbd                	addw	a1,a1,a5
    80004136:	4108                	lw	a0,0(a0)
    80004138:	9fdff0ef          	jal	80003b34 <bread>
    8000413c:	892a                	mv	s2,a0
  dip = (struct dinode*)bp->data + ip->inum%IPB;
    8000413e:	05850793          	addi	a5,a0,88
    80004142:	40d8                	lw	a4,4(s1)
    80004144:	8b3d                	andi	a4,a4,15
    80004146:	071a                	slli	a4,a4,0x6
    80004148:	97ba                	add	a5,a5,a4
  dip->type = ip->type;
    8000414a:	04449703          	lh	a4,68(s1)
    8000414e:	00e79023          	sh	a4,0(a5)
  dip->major = ip->major;
    80004152:	04649703          	lh	a4,70(s1)
    80004156:	00e79123          	sh	a4,2(a5)
  dip->minor = ip->minor;
    8000415a:	04849703          	lh	a4,72(s1)
    8000415e:	00e79223          	sh	a4,4(a5)
  dip->nlink = ip->nlink;
    80004162:	04a49703          	lh	a4,74(s1)
    80004166:	00e79323          	sh	a4,6(a5)
  dip->size = ip->size;
    8000416a:	44f8                	lw	a4,76(s1)
    8000416c:	c798                	sw	a4,8(a5)
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
    8000416e:	03400613          	li	a2,52
    80004172:	05048593          	addi	a1,s1,80
    80004176:	00c78513          	addi	a0,a5,12
    8000417a:	9c8fd0ef          	jal	80001342 <memmove>
  log_write(bp);
    8000417e:	854a                	mv	a0,s2
    80004180:	4a7000ef          	jal	80004e26 <log_write>
  brelse(bp);
    80004184:	854a                	mv	a0,s2
    80004186:	ab7ff0ef          	jal	80003c3c <brelse>
}
    8000418a:	60e2                	ld	ra,24(sp)
    8000418c:	6442                	ld	s0,16(sp)
    8000418e:	64a2                	ld	s1,8(sp)
    80004190:	6902                	ld	s2,0(sp)
    80004192:	6105                	addi	sp,sp,32
    80004194:	8082                	ret

0000000080004196 <idup>:
{
    80004196:	1101                	addi	sp,sp,-32
    80004198:	ec06                	sd	ra,24(sp)
    8000419a:	e822                	sd	s0,16(sp)
    8000419c:	e426                	sd	s1,8(sp)
    8000419e:	1000                	addi	s0,sp,32
    800041a0:	84aa                	mv	s1,a0
  acquire(&itable.lock);
    800041a2:	00010517          	auipc	a0,0x10
    800041a6:	18e50513          	addi	a0,a0,398 # 80014330 <itable>
    800041aa:	8b8fd0ef          	jal	80001262 <acquire>
  ip->ref++;
    800041ae:	449c                	lw	a5,8(s1)
    800041b0:	2785                	addiw	a5,a5,1
    800041b2:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    800041b4:	00010517          	auipc	a0,0x10
    800041b8:	17c50513          	addi	a0,a0,380 # 80014330 <itable>
    800041bc:	8eafd0ef          	jal	800012a6 <release>
}
    800041c0:	8526                	mv	a0,s1
    800041c2:	60e2                	ld	ra,24(sp)
    800041c4:	6442                	ld	s0,16(sp)
    800041c6:	64a2                	ld	s1,8(sp)
    800041c8:	6105                	addi	sp,sp,32
    800041ca:	8082                	ret

00000000800041cc <ilock>:
{
    800041cc:	1101                	addi	sp,sp,-32
    800041ce:	ec06                	sd	ra,24(sp)
    800041d0:	e822                	sd	s0,16(sp)
    800041d2:	e426                	sd	s1,8(sp)
    800041d4:	1000                	addi	s0,sp,32
  if(ip == 0 || ip->ref < 1)
    800041d6:	cd19                	beqz	a0,800041f4 <ilock+0x28>
    800041d8:	84aa                	mv	s1,a0
    800041da:	451c                	lw	a5,8(a0)
    800041dc:	00f05c63          	blez	a5,800041f4 <ilock+0x28>
  acquiresleep(&ip->lock);
    800041e0:	0541                	addi	a0,a0,16
    800041e2:	53f000ef          	jal	80004f20 <acquiresleep>
  if(ip->valid == 0){
    800041e6:	40bc                	lw	a5,64(s1)
    800041e8:	cf89                	beqz	a5,80004202 <ilock+0x36>
}
    800041ea:	60e2                	ld	ra,24(sp)
    800041ec:	6442                	ld	s0,16(sp)
    800041ee:	64a2                	ld	s1,8(sp)
    800041f0:	6105                	addi	sp,sp,32
    800041f2:	8082                	ret
    800041f4:	e04a                	sd	s2,0(sp)
    panic("ilock");
    800041f6:	00005517          	auipc	a0,0x5
    800041fa:	f0250513          	addi	a0,a0,-254 # 800090f8 <etext+0x10f8>
    800041fe:	849fc0ef          	jal	80000a46 <panic>
    80004202:	e04a                	sd	s2,0(sp)
    bp = bread(ip->dev, IBLOCK(ip->inum, sb));
    80004204:	40dc                	lw	a5,4(s1)
    80004206:	0047d79b          	srliw	a5,a5,0x4
    8000420a:	00010597          	auipc	a1,0x10
    8000420e:	11e5a583          	lw	a1,286(a1) # 80014328 <sb+0x18>
    80004212:	9dbd                	addw	a1,a1,a5
    80004214:	4088                	lw	a0,0(s1)
    80004216:	91fff0ef          	jal	80003b34 <bread>
    8000421a:	892a                	mv	s2,a0
    dip = (struct dinode*)bp->data + ip->inum%IPB;
    8000421c:	05850593          	addi	a1,a0,88
    80004220:	40dc                	lw	a5,4(s1)
    80004222:	8bbd                	andi	a5,a5,15
    80004224:	079a                	slli	a5,a5,0x6
    80004226:	95be                	add	a1,a1,a5
    ip->type = dip->type;
    80004228:	00059783          	lh	a5,0(a1)
    8000422c:	04f49223          	sh	a5,68(s1)
    ip->major = dip->major;
    80004230:	00259783          	lh	a5,2(a1)
    80004234:	04f49323          	sh	a5,70(s1)
    ip->minor = dip->minor;
    80004238:	00459783          	lh	a5,4(a1)
    8000423c:	04f49423          	sh	a5,72(s1)
    ip->nlink = dip->nlink;
    80004240:	00659783          	lh	a5,6(a1)
    80004244:	04f49523          	sh	a5,74(s1)
    ip->size = dip->size;
    80004248:	459c                	lw	a5,8(a1)
    8000424a:	c4fc                	sw	a5,76(s1)
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
    8000424c:	03400613          	li	a2,52
    80004250:	05b1                	addi	a1,a1,12
    80004252:	05048513          	addi	a0,s1,80
    80004256:	8ecfd0ef          	jal	80001342 <memmove>
    brelse(bp);
    8000425a:	854a                	mv	a0,s2
    8000425c:	9e1ff0ef          	jal	80003c3c <brelse>
    ip->valid = 1;
    80004260:	4785                	li	a5,1
    80004262:	c0bc                	sw	a5,64(s1)
    if(ip->type == 0)
    80004264:	04449783          	lh	a5,68(s1)
    80004268:	c399                	beqz	a5,8000426e <ilock+0xa2>
    8000426a:	6902                	ld	s2,0(sp)
    8000426c:	bfbd                	j	800041ea <ilock+0x1e>
      panic("ilock: no type");
    8000426e:	00005517          	auipc	a0,0x5
    80004272:	e9250513          	addi	a0,a0,-366 # 80009100 <etext+0x1100>
    80004276:	fd0fc0ef          	jal	80000a46 <panic>

000000008000427a <iunlock>:
{
    8000427a:	1101                	addi	sp,sp,-32
    8000427c:	ec06                	sd	ra,24(sp)
    8000427e:	e822                	sd	s0,16(sp)
    80004280:	e426                	sd	s1,8(sp)
    80004282:	e04a                	sd	s2,0(sp)
    80004284:	1000                	addi	s0,sp,32
  if(ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
    80004286:	c505                	beqz	a0,800042ae <iunlock+0x34>
    80004288:	84aa                	mv	s1,a0
    8000428a:	01050913          	addi	s2,a0,16
    8000428e:	854a                	mv	a0,s2
    80004290:	50f000ef          	jal	80004f9e <holdingsleep>
    80004294:	cd09                	beqz	a0,800042ae <iunlock+0x34>
    80004296:	449c                	lw	a5,8(s1)
    80004298:	00f05b63          	blez	a5,800042ae <iunlock+0x34>
  releasesleep(&ip->lock);
    8000429c:	854a                	mv	a0,s2
    8000429e:	4c9000ef          	jal	80004f66 <releasesleep>
}
    800042a2:	60e2                	ld	ra,24(sp)
    800042a4:	6442                	ld	s0,16(sp)
    800042a6:	64a2                	ld	s1,8(sp)
    800042a8:	6902                	ld	s2,0(sp)
    800042aa:	6105                	addi	sp,sp,32
    800042ac:	8082                	ret
    panic("iunlock");
    800042ae:	00005517          	auipc	a0,0x5
    800042b2:	e6250513          	addi	a0,a0,-414 # 80009110 <etext+0x1110>
    800042b6:	f90fc0ef          	jal	80000a46 <panic>

00000000800042ba <itrunc>:

// Truncate inode (discard contents).
// Caller must hold ip->lock.
void
itrunc(struct inode *ip)
{
    800042ba:	7179                	addi	sp,sp,-48
    800042bc:	f406                	sd	ra,40(sp)
    800042be:	f022                	sd	s0,32(sp)
    800042c0:	ec26                	sd	s1,24(sp)
    800042c2:	e84a                	sd	s2,16(sp)
    800042c4:	e44e                	sd	s3,8(sp)
    800042c6:	1800                	addi	s0,sp,48
    800042c8:	89aa                	mv	s3,a0
  int i, j;
  struct buf *bp;
  uint *a;

  for(i = 0; i < NDIRECT; i++){
    800042ca:	05050493          	addi	s1,a0,80
    800042ce:	08050913          	addi	s2,a0,128
    800042d2:	a021                	j	800042da <itrunc+0x20>
    800042d4:	0491                	addi	s1,s1,4
    800042d6:	01248b63          	beq	s1,s2,800042ec <itrunc+0x32>
    if(ip->addrs[i]){
    800042da:	408c                	lw	a1,0(s1)
    800042dc:	dde5                	beqz	a1,800042d4 <itrunc+0x1a>
      bfree(ip->dev, ip->addrs[i]);
    800042de:	0009a503          	lw	a0,0(s3)
    800042e2:	a47ff0ef          	jal	80003d28 <bfree>
      ip->addrs[i] = 0;
    800042e6:	0004a023          	sw	zero,0(s1)
    800042ea:	b7ed                	j	800042d4 <itrunc+0x1a>
    }
  }

  if(ip->addrs[NDIRECT]){
    800042ec:	0809a583          	lw	a1,128(s3)
    800042f0:	ed89                	bnez	a1,8000430a <itrunc+0x50>
    brelse(bp);
    bfree(ip->dev, ip->addrs[NDIRECT]);
    ip->addrs[NDIRECT] = 0;
  }

  ip->size = 0;
    800042f2:	0409a623          	sw	zero,76(s3)
  iupdate(ip);
    800042f6:	854e                	mv	a0,s3
    800042f8:	e21ff0ef          	jal	80004118 <iupdate>
}
    800042fc:	70a2                	ld	ra,40(sp)
    800042fe:	7402                	ld	s0,32(sp)
    80004300:	64e2                	ld	s1,24(sp)
    80004302:	6942                	ld	s2,16(sp)
    80004304:	69a2                	ld	s3,8(sp)
    80004306:	6145                	addi	sp,sp,48
    80004308:	8082                	ret
    8000430a:	e052                	sd	s4,0(sp)
    bp = bread(ip->dev, ip->addrs[NDIRECT]);
    8000430c:	0009a503          	lw	a0,0(s3)
    80004310:	825ff0ef          	jal	80003b34 <bread>
    80004314:	8a2a                	mv	s4,a0
    for(j = 0; j < NINDIRECT; j++){
    80004316:	05850493          	addi	s1,a0,88
    8000431a:	45850913          	addi	s2,a0,1112
    8000431e:	a021                	j	80004326 <itrunc+0x6c>
    80004320:	0491                	addi	s1,s1,4
    80004322:	01248963          	beq	s1,s2,80004334 <itrunc+0x7a>
      if(a[j])
    80004326:	408c                	lw	a1,0(s1)
    80004328:	dde5                	beqz	a1,80004320 <itrunc+0x66>
        bfree(ip->dev, a[j]);
    8000432a:	0009a503          	lw	a0,0(s3)
    8000432e:	9fbff0ef          	jal	80003d28 <bfree>
    80004332:	b7fd                	j	80004320 <itrunc+0x66>
    brelse(bp);
    80004334:	8552                	mv	a0,s4
    80004336:	907ff0ef          	jal	80003c3c <brelse>
    bfree(ip->dev, ip->addrs[NDIRECT]);
    8000433a:	0809a583          	lw	a1,128(s3)
    8000433e:	0009a503          	lw	a0,0(s3)
    80004342:	9e7ff0ef          	jal	80003d28 <bfree>
    ip->addrs[NDIRECT] = 0;
    80004346:	0809a023          	sw	zero,128(s3)
    8000434a:	6a02                	ld	s4,0(sp)
    8000434c:	b75d                	j	800042f2 <itrunc+0x38>

000000008000434e <iput>:
{
    8000434e:	1101                	addi	sp,sp,-32
    80004350:	ec06                	sd	ra,24(sp)
    80004352:	e822                	sd	s0,16(sp)
    80004354:	e426                	sd	s1,8(sp)
    80004356:	1000                	addi	s0,sp,32
    80004358:	84aa                	mv	s1,a0
  acquire(&itable.lock);
    8000435a:	00010517          	auipc	a0,0x10
    8000435e:	fd650513          	addi	a0,a0,-42 # 80014330 <itable>
    80004362:	f01fc0ef          	jal	80001262 <acquire>
  if(ip->ref == 1 && ip->valid && ip->nlink == 0){
    80004366:	4498                	lw	a4,8(s1)
    80004368:	4785                	li	a5,1
    8000436a:	02f70063          	beq	a4,a5,8000438a <iput+0x3c>
  ip->ref--;
    8000436e:	449c                	lw	a5,8(s1)
    80004370:	37fd                	addiw	a5,a5,-1
    80004372:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    80004374:	00010517          	auipc	a0,0x10
    80004378:	fbc50513          	addi	a0,a0,-68 # 80014330 <itable>
    8000437c:	f2bfc0ef          	jal	800012a6 <release>
}
    80004380:	60e2                	ld	ra,24(sp)
    80004382:	6442                	ld	s0,16(sp)
    80004384:	64a2                	ld	s1,8(sp)
    80004386:	6105                	addi	sp,sp,32
    80004388:	8082                	ret
  if(ip->ref == 1 && ip->valid && ip->nlink == 0){
    8000438a:	40bc                	lw	a5,64(s1)
    8000438c:	d3ed                	beqz	a5,8000436e <iput+0x20>
    8000438e:	04a49783          	lh	a5,74(s1)
    80004392:	fff1                	bnez	a5,8000436e <iput+0x20>
    80004394:	e04a                	sd	s2,0(sp)
    acquiresleep(&ip->lock);
    80004396:	01048793          	addi	a5,s1,16
    8000439a:	893e                	mv	s2,a5
    8000439c:	853e                	mv	a0,a5
    8000439e:	383000ef          	jal	80004f20 <acquiresleep>
    release(&itable.lock);
    800043a2:	00010517          	auipc	a0,0x10
    800043a6:	f8e50513          	addi	a0,a0,-114 # 80014330 <itable>
    800043aa:	efdfc0ef          	jal	800012a6 <release>
    itrunc(ip);
    800043ae:	8526                	mv	a0,s1
    800043b0:	f0bff0ef          	jal	800042ba <itrunc>
    ip->type = 0;
    800043b4:	04049223          	sh	zero,68(s1)
    iupdate(ip);
    800043b8:	8526                	mv	a0,s1
    800043ba:	d5fff0ef          	jal	80004118 <iupdate>
    ip->valid = 0;
    800043be:	0404a023          	sw	zero,64(s1)
    releasesleep(&ip->lock);
    800043c2:	854a                	mv	a0,s2
    800043c4:	3a3000ef          	jal	80004f66 <releasesleep>
    acquire(&itable.lock);
    800043c8:	00010517          	auipc	a0,0x10
    800043cc:	f6850513          	addi	a0,a0,-152 # 80014330 <itable>
    800043d0:	e93fc0ef          	jal	80001262 <acquire>
    800043d4:	6902                	ld	s2,0(sp)
    800043d6:	bf61                	j	8000436e <iput+0x20>

00000000800043d8 <iunlockput>:
{
    800043d8:	1101                	addi	sp,sp,-32
    800043da:	ec06                	sd	ra,24(sp)
    800043dc:	e822                	sd	s0,16(sp)
    800043de:	e426                	sd	s1,8(sp)
    800043e0:	1000                	addi	s0,sp,32
    800043e2:	84aa                	mv	s1,a0
  iunlock(ip);
    800043e4:	e97ff0ef          	jal	8000427a <iunlock>
  iput(ip);
    800043e8:	8526                	mv	a0,s1
    800043ea:	f65ff0ef          	jal	8000434e <iput>
}
    800043ee:	60e2                	ld	ra,24(sp)
    800043f0:	6442                	ld	s0,16(sp)
    800043f2:	64a2                	ld	s1,8(sp)
    800043f4:	6105                	addi	sp,sp,32
    800043f6:	8082                	ret

00000000800043f8 <ireclaim>:
  for (int inum = 1; inum < sb.ninodes; inum++) {
    800043f8:	00010717          	auipc	a4,0x10
    800043fc:	f2472703          	lw	a4,-220(a4) # 8001431c <sb+0xc>
    80004400:	4785                	li	a5,1
    80004402:	0ae7fe63          	bgeu	a5,a4,800044be <ireclaim+0xc6>
{
    80004406:	7139                	addi	sp,sp,-64
    80004408:	fc06                	sd	ra,56(sp)
    8000440a:	f822                	sd	s0,48(sp)
    8000440c:	f426                	sd	s1,40(sp)
    8000440e:	f04a                	sd	s2,32(sp)
    80004410:	ec4e                	sd	s3,24(sp)
    80004412:	e852                	sd	s4,16(sp)
    80004414:	e456                	sd	s5,8(sp)
    80004416:	e05a                	sd	s6,0(sp)
    80004418:	0080                	addi	s0,sp,64
    8000441a:	8aaa                	mv	s5,a0
  for (int inum = 1; inum < sb.ninodes; inum++) {
    8000441c:	84be                	mv	s1,a5
    struct buf *bp = bread(dev, IBLOCK(inum, sb));
    8000441e:	00010a17          	auipc	s4,0x10
    80004422:	ef2a0a13          	addi	s4,s4,-270 # 80014310 <sb>
      printf("ireclaim: orphaned inode %d\n", inum);
    80004426:	00005b17          	auipc	s6,0x5
    8000442a:	cf2b0b13          	addi	s6,s6,-782 # 80009118 <etext+0x1118>
    8000442e:	a099                	j	80004474 <ireclaim+0x7c>
    80004430:	85ce                	mv	a1,s3
    80004432:	855a                	mv	a0,s6
    80004434:	ae8fc0ef          	jal	8000071c <printf>
      ip = iget(dev, inum);
    80004438:	85ce                	mv	a1,s3
    8000443a:	8556                	mv	a0,s5
    8000443c:	b1fff0ef          	jal	80003f5a <iget>
    80004440:	89aa                	mv	s3,a0
    brelse(bp);
    80004442:	854a                	mv	a0,s2
    80004444:	ff8ff0ef          	jal	80003c3c <brelse>
    if (ip) {
    80004448:	00098f63          	beqz	s3,80004466 <ireclaim+0x6e>
      begin_op();
    8000444c:	7b0000ef          	jal	80004bfc <begin_op>
      ilock(ip);
    80004450:	854e                	mv	a0,s3
    80004452:	d7bff0ef          	jal	800041cc <ilock>
      iunlock(ip);
    80004456:	854e                	mv	a0,s3
    80004458:	e23ff0ef          	jal	8000427a <iunlock>
      iput(ip);
    8000445c:	854e                	mv	a0,s3
    8000445e:	ef1ff0ef          	jal	8000434e <iput>
      end_op();
    80004462:	00b000ef          	jal	80004c6c <end_op>
  for (int inum = 1; inum < sb.ninodes; inum++) {
    80004466:	0485                	addi	s1,s1,1
    80004468:	00ca2703          	lw	a4,12(s4)
    8000446c:	0004879b          	sext.w	a5,s1
    80004470:	02e7fd63          	bgeu	a5,a4,800044aa <ireclaim+0xb2>
    80004474:	0004899b          	sext.w	s3,s1
    struct buf *bp = bread(dev, IBLOCK(inum, sb));
    80004478:	0044d593          	srli	a1,s1,0x4
    8000447c:	018a2783          	lw	a5,24(s4)
    80004480:	9dbd                	addw	a1,a1,a5
    80004482:	8556                	mv	a0,s5
    80004484:	eb0ff0ef          	jal	80003b34 <bread>
    80004488:	892a                	mv	s2,a0
    struct dinode *dip = (struct dinode *)bp->data + inum % IPB;
    8000448a:	05850793          	addi	a5,a0,88
    8000448e:	00f9f713          	andi	a4,s3,15
    80004492:	071a                	slli	a4,a4,0x6
    80004494:	97ba                	add	a5,a5,a4
    if (dip->type != 0 && dip->nlink == 0) {  // is an orphaned inode
    80004496:	00079703          	lh	a4,0(a5)
    8000449a:	c701                	beqz	a4,800044a2 <ireclaim+0xaa>
    8000449c:	00679783          	lh	a5,6(a5)
    800044a0:	dbc1                	beqz	a5,80004430 <ireclaim+0x38>
    brelse(bp);
    800044a2:	854a                	mv	a0,s2
    800044a4:	f98ff0ef          	jal	80003c3c <brelse>
    if (ip) {
    800044a8:	bf7d                	j	80004466 <ireclaim+0x6e>
}
    800044aa:	70e2                	ld	ra,56(sp)
    800044ac:	7442                	ld	s0,48(sp)
    800044ae:	74a2                	ld	s1,40(sp)
    800044b0:	7902                	ld	s2,32(sp)
    800044b2:	69e2                	ld	s3,24(sp)
    800044b4:	6a42                	ld	s4,16(sp)
    800044b6:	6aa2                	ld	s5,8(sp)
    800044b8:	6b02                	ld	s6,0(sp)
    800044ba:	6121                	addi	sp,sp,64
    800044bc:	8082                	ret
    800044be:	8082                	ret

00000000800044c0 <fsinit>:
fsinit(int dev) {
    800044c0:	1101                	addi	sp,sp,-32
    800044c2:	ec06                	sd	ra,24(sp)
    800044c4:	e822                	sd	s0,16(sp)
    800044c6:	e426                	sd	s1,8(sp)
    800044c8:	e04a                	sd	s2,0(sp)
    800044ca:	1000                	addi	s0,sp,32
    800044cc:	892a                	mv	s2,a0
  bp = bread(dev, 1);
    800044ce:	4585                	li	a1,1
    800044d0:	e64ff0ef          	jal	80003b34 <bread>
    800044d4:	84aa                	mv	s1,a0
  memmove(sb, bp->data, sizeof(*sb));
    800044d6:	02000613          	li	a2,32
    800044da:	05850593          	addi	a1,a0,88
    800044de:	00010517          	auipc	a0,0x10
    800044e2:	e3250513          	addi	a0,a0,-462 # 80014310 <sb>
    800044e6:	e5dfc0ef          	jal	80001342 <memmove>
  brelse(bp);
    800044ea:	8526                	mv	a0,s1
    800044ec:	f50ff0ef          	jal	80003c3c <brelse>
  if(sb.magic != FSMAGIC)
    800044f0:	00010717          	auipc	a4,0x10
    800044f4:	e2072703          	lw	a4,-480(a4) # 80014310 <sb>
    800044f8:	102037b7          	lui	a5,0x10203
    800044fc:	04078793          	addi	a5,a5,64 # 10203040 <_entry-0x6fdfcfc0>
    80004500:	02f71263          	bne	a4,a5,80004524 <fsinit+0x64>
  initlog(dev, &sb);
    80004504:	00010597          	auipc	a1,0x10
    80004508:	e0c58593          	addi	a1,a1,-500 # 80014310 <sb>
    8000450c:	854a                	mv	a0,s2
    8000450e:	648000ef          	jal	80004b56 <initlog>
  ireclaim(dev);
    80004512:	854a                	mv	a0,s2
    80004514:	ee5ff0ef          	jal	800043f8 <ireclaim>
}
    80004518:	60e2                	ld	ra,24(sp)
    8000451a:	6442                	ld	s0,16(sp)
    8000451c:	64a2                	ld	s1,8(sp)
    8000451e:	6902                	ld	s2,0(sp)
    80004520:	6105                	addi	sp,sp,32
    80004522:	8082                	ret
    panic("invalid file system");
    80004524:	00005517          	auipc	a0,0x5
    80004528:	c1450513          	addi	a0,a0,-1004 # 80009138 <etext+0x1138>
    8000452c:	d1afc0ef          	jal	80000a46 <panic>

0000000080004530 <stati>:

// Copy stat information from inode.
// Caller must hold ip->lock.
void
stati(struct inode *ip, struct stat *st)
{
    80004530:	1141                	addi	sp,sp,-16
    80004532:	e406                	sd	ra,8(sp)
    80004534:	e022                	sd	s0,0(sp)
    80004536:	0800                	addi	s0,sp,16
  st->dev = ip->dev;
    80004538:	411c                	lw	a5,0(a0)
    8000453a:	c19c                	sw	a5,0(a1)
  st->ino = ip->inum;
    8000453c:	415c                	lw	a5,4(a0)
    8000453e:	c1dc                	sw	a5,4(a1)
  st->type = ip->type;
    80004540:	04451783          	lh	a5,68(a0)
    80004544:	00f59423          	sh	a5,8(a1)
  st->nlink = ip->nlink;
    80004548:	04a51783          	lh	a5,74(a0)
    8000454c:	00f59523          	sh	a5,10(a1)
  st->size = ip->size;
    80004550:	04c56783          	lwu	a5,76(a0)
    80004554:	e99c                	sd	a5,16(a1)
}
    80004556:	60a2                	ld	ra,8(sp)
    80004558:	6402                	ld	s0,0(sp)
    8000455a:	0141                	addi	sp,sp,16
    8000455c:	8082                	ret

000000008000455e <readi>:
readi(struct inode *ip, int user_dst, uint64 dst, uint off, uint n)
{
  uint tot, m;
  struct buf *bp;

  if(off > ip->size || off + n < off)
    8000455e:	457c                	lw	a5,76(a0)
    80004560:	0ed7e663          	bltu	a5,a3,8000464c <readi+0xee>
{
    80004564:	7159                	addi	sp,sp,-112
    80004566:	f486                	sd	ra,104(sp)
    80004568:	f0a2                	sd	s0,96(sp)
    8000456a:	eca6                	sd	s1,88(sp)
    8000456c:	e0d2                	sd	s4,64(sp)
    8000456e:	fc56                	sd	s5,56(sp)
    80004570:	f85a                	sd	s6,48(sp)
    80004572:	f45e                	sd	s7,40(sp)
    80004574:	1880                	addi	s0,sp,112
    80004576:	8b2a                	mv	s6,a0
    80004578:	8bae                	mv	s7,a1
    8000457a:	8a32                	mv	s4,a2
    8000457c:	84b6                	mv	s1,a3
    8000457e:	8aba                	mv	s5,a4
  if(off > ip->size || off + n < off)
    80004580:	9f35                	addw	a4,a4,a3
    return 0;
    80004582:	4501                	li	a0,0
  if(off > ip->size || off + n < off)
    80004584:	0ad76b63          	bltu	a4,a3,8000463a <readi+0xdc>
    80004588:	e4ce                	sd	s3,72(sp)
  if(off + n > ip->size)
    8000458a:	00e7f463          	bgeu	a5,a4,80004592 <readi+0x34>
    n = ip->size - off;
    8000458e:	40d78abb          	subw	s5,a5,a3

  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
    80004592:	080a8b63          	beqz	s5,80004628 <readi+0xca>
    80004596:	e8ca                	sd	s2,80(sp)
    80004598:	f062                	sd	s8,32(sp)
    8000459a:	ec66                	sd	s9,24(sp)
    8000459c:	e86a                	sd	s10,16(sp)
    8000459e:	e46e                	sd	s11,8(sp)
    800045a0:	4981                	li	s3,0
    uint addr = bmap(ip, off/BSIZE);
    if(addr == 0)
      break;
    bp = bread(ip->dev, addr);
    m = min(n - tot, BSIZE - off%BSIZE);
    800045a2:	40000c93          	li	s9,1024
    if(either_copyout(user_dst, dst, bp->data + (off % BSIZE), m) == -1) {
    800045a6:	5c7d                	li	s8,-1
    800045a8:	a80d                	j	800045da <readi+0x7c>
    800045aa:	020d1d93          	slli	s11,s10,0x20
    800045ae:	020ddd93          	srli	s11,s11,0x20
    800045b2:	05890613          	addi	a2,s2,88
    800045b6:	86ee                	mv	a3,s11
    800045b8:	963e                	add	a2,a2,a5
    800045ba:	85d2                	mv	a1,s4
    800045bc:	855e                	mv	a0,s7
    800045be:	cf1fe0ef          	jal	800032ae <either_copyout>
    800045c2:	05850363          	beq	a0,s8,80004608 <readi+0xaa>
      brelse(bp);
      tot = -1;
      break;
    }
    brelse(bp);
    800045c6:	854a                	mv	a0,s2
    800045c8:	e74ff0ef          	jal	80003c3c <brelse>
  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
    800045cc:	013d09bb          	addw	s3,s10,s3
    800045d0:	009d04bb          	addw	s1,s10,s1
    800045d4:	9a6e                	add	s4,s4,s11
    800045d6:	0559f363          	bgeu	s3,s5,8000461c <readi+0xbe>
    uint addr = bmap(ip, off/BSIZE);
    800045da:	00a4d59b          	srliw	a1,s1,0xa
    800045de:	855a                	mv	a0,s6
    800045e0:	8bbff0ef          	jal	80003e9a <bmap>
    800045e4:	85aa                	mv	a1,a0
    if(addr == 0)
    800045e6:	c139                	beqz	a0,8000462c <readi+0xce>
    bp = bread(ip->dev, addr);
    800045e8:	000b2503          	lw	a0,0(s6)
    800045ec:	d48ff0ef          	jal	80003b34 <bread>
    800045f0:	892a                	mv	s2,a0
    m = min(n - tot, BSIZE - off%BSIZE);
    800045f2:	3ff4f793          	andi	a5,s1,1023
    800045f6:	40fc873b          	subw	a4,s9,a5
    800045fa:	413a86bb          	subw	a3,s5,s3
    800045fe:	8d3a                	mv	s10,a4
    80004600:	fae6f5e3          	bgeu	a3,a4,800045aa <readi+0x4c>
    80004604:	8d36                	mv	s10,a3
    80004606:	b755                	j	800045aa <readi+0x4c>
      brelse(bp);
    80004608:	854a                	mv	a0,s2
    8000460a:	e32ff0ef          	jal	80003c3c <brelse>
      tot = -1;
    8000460e:	59fd                	li	s3,-1
      break;
    80004610:	6946                	ld	s2,80(sp)
    80004612:	7c02                	ld	s8,32(sp)
    80004614:	6ce2                	ld	s9,24(sp)
    80004616:	6d42                	ld	s10,16(sp)
    80004618:	6da2                	ld	s11,8(sp)
    8000461a:	a831                	j	80004636 <readi+0xd8>
    8000461c:	6946                	ld	s2,80(sp)
    8000461e:	7c02                	ld	s8,32(sp)
    80004620:	6ce2                	ld	s9,24(sp)
    80004622:	6d42                	ld	s10,16(sp)
    80004624:	6da2                	ld	s11,8(sp)
    80004626:	a801                	j	80004636 <readi+0xd8>
  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
    80004628:	89d6                	mv	s3,s5
    8000462a:	a031                	j	80004636 <readi+0xd8>
    8000462c:	6946                	ld	s2,80(sp)
    8000462e:	7c02                	ld	s8,32(sp)
    80004630:	6ce2                	ld	s9,24(sp)
    80004632:	6d42                	ld	s10,16(sp)
    80004634:	6da2                	ld	s11,8(sp)
  }
  return tot;
    80004636:	854e                	mv	a0,s3
    80004638:	69a6                	ld	s3,72(sp)
}
    8000463a:	70a6                	ld	ra,104(sp)
    8000463c:	7406                	ld	s0,96(sp)
    8000463e:	64e6                	ld	s1,88(sp)
    80004640:	6a06                	ld	s4,64(sp)
    80004642:	7ae2                	ld	s5,56(sp)
    80004644:	7b42                	ld	s6,48(sp)
    80004646:	7ba2                	ld	s7,40(sp)
    80004648:	6165                	addi	sp,sp,112
    8000464a:	8082                	ret
    return 0;
    8000464c:	4501                	li	a0,0
}
    8000464e:	8082                	ret

0000000080004650 <writei>:
writei(struct inode *ip, int user_src, uint64 src, uint off, uint n)
{
  uint tot, m;
  struct buf *bp;

  if(off > ip->size || off + n < off)
    80004650:	457c                	lw	a5,76(a0)
    80004652:	0ed7eb63          	bltu	a5,a3,80004748 <writei+0xf8>
{
    80004656:	7159                	addi	sp,sp,-112
    80004658:	f486                	sd	ra,104(sp)
    8000465a:	f0a2                	sd	s0,96(sp)
    8000465c:	e8ca                	sd	s2,80(sp)
    8000465e:	e0d2                	sd	s4,64(sp)
    80004660:	fc56                	sd	s5,56(sp)
    80004662:	f85a                	sd	s6,48(sp)
    80004664:	f45e                	sd	s7,40(sp)
    80004666:	1880                	addi	s0,sp,112
    80004668:	8aaa                	mv	s5,a0
    8000466a:	8bae                	mv	s7,a1
    8000466c:	8a32                	mv	s4,a2
    8000466e:	8936                	mv	s2,a3
    80004670:	8b3a                	mv	s6,a4
  if(off > ip->size || off + n < off)
    80004672:	00e687bb          	addw	a5,a3,a4
    return -1;
  if(off + n > MAXFILE*BSIZE)
    80004676:	00043737          	lui	a4,0x43
    8000467a:	0cf76963          	bltu	a4,a5,8000474c <writei+0xfc>
    8000467e:	0cd7e763          	bltu	a5,a3,8000474c <writei+0xfc>
    80004682:	e4ce                	sd	s3,72(sp)
    return -1;

  for(tot=0; tot<n; tot+=m, off+=m, src+=m){
    80004684:	0a0b0a63          	beqz	s6,80004738 <writei+0xe8>
    80004688:	eca6                	sd	s1,88(sp)
    8000468a:	f062                	sd	s8,32(sp)
    8000468c:	ec66                	sd	s9,24(sp)
    8000468e:	e86a                	sd	s10,16(sp)
    80004690:	e46e                	sd	s11,8(sp)
    80004692:	4981                	li	s3,0
    uint addr = bmap(ip, off/BSIZE);
    if(addr == 0)
      break;
    bp = bread(ip->dev, addr);
    m = min(n - tot, BSIZE - off%BSIZE);
    80004694:	40000c93          	li	s9,1024
    if(either_copyin(bp->data + (off % BSIZE), user_src, src, m) == -1) {
    80004698:	5c7d                	li	s8,-1
    8000469a:	a825                	j	800046d2 <writei+0x82>
    8000469c:	020d1d93          	slli	s11,s10,0x20
    800046a0:	020ddd93          	srli	s11,s11,0x20
    800046a4:	05848513          	addi	a0,s1,88
    800046a8:	86ee                	mv	a3,s11
    800046aa:	8652                	mv	a2,s4
    800046ac:	85de                	mv	a1,s7
    800046ae:	953e                	add	a0,a0,a5
    800046b0:	c49fe0ef          	jal	800032f8 <either_copyin>
    800046b4:	05850663          	beq	a0,s8,80004700 <writei+0xb0>
      brelse(bp);
      break;
    }
    log_write(bp);
    800046b8:	8526                	mv	a0,s1
    800046ba:	76c000ef          	jal	80004e26 <log_write>
    brelse(bp);
    800046be:	8526                	mv	a0,s1
    800046c0:	d7cff0ef          	jal	80003c3c <brelse>
  for(tot=0; tot<n; tot+=m, off+=m, src+=m){
    800046c4:	013d09bb          	addw	s3,s10,s3
    800046c8:	012d093b          	addw	s2,s10,s2
    800046cc:	9a6e                	add	s4,s4,s11
    800046ce:	0369fc63          	bgeu	s3,s6,80004706 <writei+0xb6>
    uint addr = bmap(ip, off/BSIZE);
    800046d2:	00a9559b          	srliw	a1,s2,0xa
    800046d6:	8556                	mv	a0,s5
    800046d8:	fc2ff0ef          	jal	80003e9a <bmap>
    800046dc:	85aa                	mv	a1,a0
    if(addr == 0)
    800046de:	c505                	beqz	a0,80004706 <writei+0xb6>
    bp = bread(ip->dev, addr);
    800046e0:	000aa503          	lw	a0,0(s5)
    800046e4:	c50ff0ef          	jal	80003b34 <bread>
    800046e8:	84aa                	mv	s1,a0
    m = min(n - tot, BSIZE - off%BSIZE);
    800046ea:	3ff97793          	andi	a5,s2,1023
    800046ee:	40fc873b          	subw	a4,s9,a5
    800046f2:	413b06bb          	subw	a3,s6,s3
    800046f6:	8d3a                	mv	s10,a4
    800046f8:	fae6f2e3          	bgeu	a3,a4,8000469c <writei+0x4c>
    800046fc:	8d36                	mv	s10,a3
    800046fe:	bf79                	j	8000469c <writei+0x4c>
      brelse(bp);
    80004700:	8526                	mv	a0,s1
    80004702:	d3aff0ef          	jal	80003c3c <brelse>
  }

  if(off > ip->size)
    80004706:	04caa783          	lw	a5,76(s5)
    8000470a:	0327f963          	bgeu	a5,s2,8000473c <writei+0xec>
    ip->size = off;
    8000470e:	052aa623          	sw	s2,76(s5)
    80004712:	64e6                	ld	s1,88(sp)
    80004714:	7c02                	ld	s8,32(sp)
    80004716:	6ce2                	ld	s9,24(sp)
    80004718:	6d42                	ld	s10,16(sp)
    8000471a:	6da2                	ld	s11,8(sp)

  // write the i-node back to disk even if the size didn't change
  // because the loop above might have called bmap() and added a new
  // block to ip->addrs[].
  iupdate(ip);
    8000471c:	8556                	mv	a0,s5
    8000471e:	9fbff0ef          	jal	80004118 <iupdate>

  return tot;
    80004722:	854e                	mv	a0,s3
    80004724:	69a6                	ld	s3,72(sp)
}
    80004726:	70a6                	ld	ra,104(sp)
    80004728:	7406                	ld	s0,96(sp)
    8000472a:	6946                	ld	s2,80(sp)
    8000472c:	6a06                	ld	s4,64(sp)
    8000472e:	7ae2                	ld	s5,56(sp)
    80004730:	7b42                	ld	s6,48(sp)
    80004732:	7ba2                	ld	s7,40(sp)
    80004734:	6165                	addi	sp,sp,112
    80004736:	8082                	ret
  for(tot=0; tot<n; tot+=m, off+=m, src+=m){
    80004738:	89da                	mv	s3,s6
    8000473a:	b7cd                	j	8000471c <writei+0xcc>
    8000473c:	64e6                	ld	s1,88(sp)
    8000473e:	7c02                	ld	s8,32(sp)
    80004740:	6ce2                	ld	s9,24(sp)
    80004742:	6d42                	ld	s10,16(sp)
    80004744:	6da2                	ld	s11,8(sp)
    80004746:	bfd9                	j	8000471c <writei+0xcc>
    return -1;
    80004748:	557d                	li	a0,-1
}
    8000474a:	8082                	ret
    return -1;
    8000474c:	557d                	li	a0,-1
    8000474e:	bfe1                	j	80004726 <writei+0xd6>

0000000080004750 <namecmp>:

// Directories

int
namecmp(const char *s, const char *t)
{
    80004750:	1141                	addi	sp,sp,-16
    80004752:	e406                	sd	ra,8(sp)
    80004754:	e022                	sd	s0,0(sp)
    80004756:	0800                	addi	s0,sp,16
  return strncmp(s, t, DIRSIZ);
    80004758:	4639                	li	a2,14
    8000475a:	c5dfc0ef          	jal	800013b6 <strncmp>
}
    8000475e:	60a2                	ld	ra,8(sp)
    80004760:	6402                	ld	s0,0(sp)
    80004762:	0141                	addi	sp,sp,16
    80004764:	8082                	ret

0000000080004766 <dirlookup>:

// Look for a directory entry in a directory.
// If found, set *poff to byte offset of entry.
struct inode*
dirlookup(struct inode *dp, char *name, uint *poff)
{
    80004766:	711d                	addi	sp,sp,-96
    80004768:	ec86                	sd	ra,88(sp)
    8000476a:	e8a2                	sd	s0,80(sp)
    8000476c:	e4a6                	sd	s1,72(sp)
    8000476e:	e0ca                	sd	s2,64(sp)
    80004770:	fc4e                	sd	s3,56(sp)
    80004772:	f852                	sd	s4,48(sp)
    80004774:	f456                	sd	s5,40(sp)
    80004776:	f05a                	sd	s6,32(sp)
    80004778:	ec5e                	sd	s7,24(sp)
    8000477a:	1080                	addi	s0,sp,96
  uint off, inum;
  struct dirent de;

  if(dp->type != T_DIR)
    8000477c:	04451703          	lh	a4,68(a0)
    80004780:	4785                	li	a5,1
    80004782:	00f71f63          	bne	a4,a5,800047a0 <dirlookup+0x3a>
    80004786:	892a                	mv	s2,a0
    80004788:	8aae                	mv	s5,a1
    8000478a:	8bb2                	mv	s7,a2
    panic("dirlookup not DIR");

  for(off = 0; off < dp->size; off += sizeof(de)){
    8000478c:	457c                	lw	a5,76(a0)
    8000478e:	4481                	li	s1,0
    if(readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80004790:	fa040a13          	addi	s4,s0,-96
    80004794:	49c1                	li	s3,16
      panic("dirlookup read");
    if(de.inum == 0)
      continue;
    if(namecmp(name, de.name) == 0){
    80004796:	fa240b13          	addi	s6,s0,-94
      inum = de.inum;
      return iget(dp->dev, inum);
    }
  }

  return 0;
    8000479a:	4501                	li	a0,0
  for(off = 0; off < dp->size; off += sizeof(de)){
    8000479c:	e39d                	bnez	a5,800047c2 <dirlookup+0x5c>
    8000479e:	a8b9                	j	800047fc <dirlookup+0x96>
    panic("dirlookup not DIR");
    800047a0:	00005517          	auipc	a0,0x5
    800047a4:	9b050513          	addi	a0,a0,-1616 # 80009150 <etext+0x1150>
    800047a8:	a9efc0ef          	jal	80000a46 <panic>
      panic("dirlookup read");
    800047ac:	00005517          	auipc	a0,0x5
    800047b0:	9bc50513          	addi	a0,a0,-1604 # 80009168 <etext+0x1168>
    800047b4:	a92fc0ef          	jal	80000a46 <panic>
  for(off = 0; off < dp->size; off += sizeof(de)){
    800047b8:	24c1                	addiw	s1,s1,16
    800047ba:	04c92783          	lw	a5,76(s2)
    800047be:	02f4fe63          	bgeu	s1,a5,800047fa <dirlookup+0x94>
    if(readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    800047c2:	874e                	mv	a4,s3
    800047c4:	86a6                	mv	a3,s1
    800047c6:	8652                	mv	a2,s4
    800047c8:	4581                	li	a1,0
    800047ca:	854a                	mv	a0,s2
    800047cc:	d93ff0ef          	jal	8000455e <readi>
    800047d0:	fd351ee3          	bne	a0,s3,800047ac <dirlookup+0x46>
    if(de.inum == 0)
    800047d4:	fa045783          	lhu	a5,-96(s0)
    800047d8:	d3e5                	beqz	a5,800047b8 <dirlookup+0x52>
    if(namecmp(name, de.name) == 0){
    800047da:	85da                	mv	a1,s6
    800047dc:	8556                	mv	a0,s5
    800047de:	f73ff0ef          	jal	80004750 <namecmp>
    800047e2:	f979                	bnez	a0,800047b8 <dirlookup+0x52>
      if(poff)
    800047e4:	000b8463          	beqz	s7,800047ec <dirlookup+0x86>
        *poff = off;
    800047e8:	009ba023          	sw	s1,0(s7)
      return iget(dp->dev, inum);
    800047ec:	fa045583          	lhu	a1,-96(s0)
    800047f0:	00092503          	lw	a0,0(s2)
    800047f4:	f66ff0ef          	jal	80003f5a <iget>
    800047f8:	a011                	j	800047fc <dirlookup+0x96>
  return 0;
    800047fa:	4501                	li	a0,0
}
    800047fc:	60e6                	ld	ra,88(sp)
    800047fe:	6446                	ld	s0,80(sp)
    80004800:	64a6                	ld	s1,72(sp)
    80004802:	6906                	ld	s2,64(sp)
    80004804:	79e2                	ld	s3,56(sp)
    80004806:	7a42                	ld	s4,48(sp)
    80004808:	7aa2                	ld	s5,40(sp)
    8000480a:	7b02                	ld	s6,32(sp)
    8000480c:	6be2                	ld	s7,24(sp)
    8000480e:	6125                	addi	sp,sp,96
    80004810:	8082                	ret

0000000080004812 <namex>:
// If parent != 0, return the inode for the parent and copy the final
// path element into name, which must have room for DIRSIZ bytes.
// Must be called inside a transaction since it calls iput().
static struct inode*
namex(char *path, int nameiparent, char *name)
{
    80004812:	711d                	addi	sp,sp,-96
    80004814:	ec86                	sd	ra,88(sp)
    80004816:	e8a2                	sd	s0,80(sp)
    80004818:	e4a6                	sd	s1,72(sp)
    8000481a:	e0ca                	sd	s2,64(sp)
    8000481c:	fc4e                	sd	s3,56(sp)
    8000481e:	f852                	sd	s4,48(sp)
    80004820:	f456                	sd	s5,40(sp)
    80004822:	f05a                	sd	s6,32(sp)
    80004824:	ec5e                	sd	s7,24(sp)
    80004826:	e862                	sd	s8,16(sp)
    80004828:	e466                	sd	s9,8(sp)
    8000482a:	e06a                	sd	s10,0(sp)
    8000482c:	1080                	addi	s0,sp,96
    8000482e:	84aa                	mv	s1,a0
    80004830:	8b2e                	mv	s6,a1
    80004832:	8ab2                	mv	s5,a2
  struct inode *ip, *next;

  if(*path == '/')
    80004834:	00054703          	lbu	a4,0(a0)
    80004838:	02f00793          	li	a5,47
    8000483c:	00f70f63          	beq	a4,a5,8000485a <namex+0x48>
    ip = iget(ROOTDEV, ROOTINO);
  else
    ip = idup(myproc()->cwd);
    80004840:	81efe0ef          	jal	8000285e <myproc>
    80004844:	15053503          	ld	a0,336(a0)
    80004848:	94fff0ef          	jal	80004196 <idup>
    8000484c:	8a2a                	mv	s4,a0
  while(*path == '/')
    8000484e:	02f00993          	li	s3,47
  if(len >= DIRSIZ)
    80004852:	4c35                	li	s8,13
    memmove(name, s, DIRSIZ);
    80004854:	4cb9                	li	s9,14

  while((path = skipelem(path, name)) != 0){
    ilock(ip);
    if(ip->type != T_DIR){
    80004856:	4b85                	li	s7,1
    80004858:	a879                	j	800048f6 <namex+0xe4>
    ip = iget(ROOTDEV, ROOTINO);
    8000485a:	4585                	li	a1,1
    8000485c:	852e                	mv	a0,a1
    8000485e:	efcff0ef          	jal	80003f5a <iget>
    80004862:	8a2a                	mv	s4,a0
    80004864:	b7ed                	j	8000484e <namex+0x3c>
      iunlockput(ip);
    80004866:	8552                	mv	a0,s4
    80004868:	b71ff0ef          	jal	800043d8 <iunlockput>
      return 0;
    8000486c:	4a01                	li	s4,0
  if(nameiparent){
    iput(ip);
    return 0;
  }
  return ip;
}
    8000486e:	8552                	mv	a0,s4
    80004870:	60e6                	ld	ra,88(sp)
    80004872:	6446                	ld	s0,80(sp)
    80004874:	64a6                	ld	s1,72(sp)
    80004876:	6906                	ld	s2,64(sp)
    80004878:	79e2                	ld	s3,56(sp)
    8000487a:	7a42                	ld	s4,48(sp)
    8000487c:	7aa2                	ld	s5,40(sp)
    8000487e:	7b02                	ld	s6,32(sp)
    80004880:	6be2                	ld	s7,24(sp)
    80004882:	6c42                	ld	s8,16(sp)
    80004884:	6ca2                	ld	s9,8(sp)
    80004886:	6d02                	ld	s10,0(sp)
    80004888:	6125                	addi	sp,sp,96
    8000488a:	8082                	ret
      iunlock(ip);
    8000488c:	8552                	mv	a0,s4
    8000488e:	9edff0ef          	jal	8000427a <iunlock>
      return ip;
    80004892:	bff1                	j	8000486e <namex+0x5c>
      iunlockput(ip);
    80004894:	8552                	mv	a0,s4
    80004896:	b43ff0ef          	jal	800043d8 <iunlockput>
      return 0;
    8000489a:	8a4a                	mv	s4,s2
    8000489c:	bfc9                	j	8000486e <namex+0x5c>
  len = path - s;
    8000489e:	40990633          	sub	a2,s2,s1
    800048a2:	00060d1b          	sext.w	s10,a2
  if(len >= DIRSIZ)
    800048a6:	09ac5463          	bge	s8,s10,8000492e <namex+0x11c>
    memmove(name, s, DIRSIZ);
    800048aa:	8666                	mv	a2,s9
    800048ac:	85a6                	mv	a1,s1
    800048ae:	8556                	mv	a0,s5
    800048b0:	a93fc0ef          	jal	80001342 <memmove>
    800048b4:	84ca                	mv	s1,s2
  while(*path == '/')
    800048b6:	0004c783          	lbu	a5,0(s1)
    800048ba:	01379763          	bne	a5,s3,800048c8 <namex+0xb6>
    path++;
    800048be:	0485                	addi	s1,s1,1
  while(*path == '/')
    800048c0:	0004c783          	lbu	a5,0(s1)
    800048c4:	ff378de3          	beq	a5,s3,800048be <namex+0xac>
    ilock(ip);
    800048c8:	8552                	mv	a0,s4
    800048ca:	903ff0ef          	jal	800041cc <ilock>
    if(ip->type != T_DIR){
    800048ce:	044a1783          	lh	a5,68(s4)
    800048d2:	f9779ae3          	bne	a5,s7,80004866 <namex+0x54>
    if(nameiparent && *path == '\0'){
    800048d6:	000b0563          	beqz	s6,800048e0 <namex+0xce>
    800048da:	0004c783          	lbu	a5,0(s1)
    800048de:	d7dd                	beqz	a5,8000488c <namex+0x7a>
    if((next = dirlookup(ip, name, 0)) == 0){
    800048e0:	4601                	li	a2,0
    800048e2:	85d6                	mv	a1,s5
    800048e4:	8552                	mv	a0,s4
    800048e6:	e81ff0ef          	jal	80004766 <dirlookup>
    800048ea:	892a                	mv	s2,a0
    800048ec:	d545                	beqz	a0,80004894 <namex+0x82>
    iunlockput(ip);
    800048ee:	8552                	mv	a0,s4
    800048f0:	ae9ff0ef          	jal	800043d8 <iunlockput>
    ip = next;
    800048f4:	8a4a                	mv	s4,s2
  while(*path == '/')
    800048f6:	0004c783          	lbu	a5,0(s1)
    800048fa:	01379763          	bne	a5,s3,80004908 <namex+0xf6>
    path++;
    800048fe:	0485                	addi	s1,s1,1
  while(*path == '/')
    80004900:	0004c783          	lbu	a5,0(s1)
    80004904:	ff378de3          	beq	a5,s3,800048fe <namex+0xec>
  if(*path == 0)
    80004908:	cf8d                	beqz	a5,80004942 <namex+0x130>
  while(*path != '/' && *path != 0)
    8000490a:	0004c783          	lbu	a5,0(s1)
    8000490e:	fd178713          	addi	a4,a5,-47
    80004912:	cb19                	beqz	a4,80004928 <namex+0x116>
    80004914:	cb91                	beqz	a5,80004928 <namex+0x116>
    80004916:	8926                	mv	s2,s1
    path++;
    80004918:	0905                	addi	s2,s2,1
  while(*path != '/' && *path != 0)
    8000491a:	00094783          	lbu	a5,0(s2)
    8000491e:	fd178713          	addi	a4,a5,-47
    80004922:	df35                	beqz	a4,8000489e <namex+0x8c>
    80004924:	fbf5                	bnez	a5,80004918 <namex+0x106>
    80004926:	bfa5                	j	8000489e <namex+0x8c>
    80004928:	8926                	mv	s2,s1
  len = path - s;
    8000492a:	4d01                	li	s10,0
    8000492c:	4601                	li	a2,0
    memmove(name, s, len);
    8000492e:	2601                	sext.w	a2,a2
    80004930:	85a6                	mv	a1,s1
    80004932:	8556                	mv	a0,s5
    80004934:	a0ffc0ef          	jal	80001342 <memmove>
    name[len] = 0;
    80004938:	9d56                	add	s10,s10,s5
    8000493a:	000d0023          	sb	zero,0(s10)
    8000493e:	84ca                	mv	s1,s2
    80004940:	bf9d                	j	800048b6 <namex+0xa4>
  if(nameiparent){
    80004942:	f20b06e3          	beqz	s6,8000486e <namex+0x5c>
    iput(ip);
    80004946:	8552                	mv	a0,s4
    80004948:	a07ff0ef          	jal	8000434e <iput>
    return 0;
    8000494c:	4a01                	li	s4,0
    8000494e:	b705                	j	8000486e <namex+0x5c>

0000000080004950 <dirlink>:
{
    80004950:	715d                	addi	sp,sp,-80
    80004952:	e486                	sd	ra,72(sp)
    80004954:	e0a2                	sd	s0,64(sp)
    80004956:	f84a                	sd	s2,48(sp)
    80004958:	ec56                	sd	s5,24(sp)
    8000495a:	e85a                	sd	s6,16(sp)
    8000495c:	0880                	addi	s0,sp,80
    8000495e:	892a                	mv	s2,a0
    80004960:	8aae                	mv	s5,a1
    80004962:	8b32                	mv	s6,a2
  if((ip = dirlookup(dp, name, 0)) != 0){
    80004964:	4601                	li	a2,0
    80004966:	e01ff0ef          	jal	80004766 <dirlookup>
    8000496a:	ed1d                	bnez	a0,800049a8 <dirlink+0x58>
    8000496c:	fc26                	sd	s1,56(sp)
  for(off = 0; off < dp->size; off += sizeof(de)){
    8000496e:	04c92483          	lw	s1,76(s2)
    80004972:	c4b9                	beqz	s1,800049c0 <dirlink+0x70>
    80004974:	f44e                	sd	s3,40(sp)
    80004976:	f052                	sd	s4,32(sp)
    80004978:	4481                	li	s1,0
    if(readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    8000497a:	fb040a13          	addi	s4,s0,-80
    8000497e:	49c1                	li	s3,16
    80004980:	874e                	mv	a4,s3
    80004982:	86a6                	mv	a3,s1
    80004984:	8652                	mv	a2,s4
    80004986:	4581                	li	a1,0
    80004988:	854a                	mv	a0,s2
    8000498a:	bd5ff0ef          	jal	8000455e <readi>
    8000498e:	03351163          	bne	a0,s3,800049b0 <dirlink+0x60>
    if(de.inum == 0)
    80004992:	fb045783          	lhu	a5,-80(s0)
    80004996:	c39d                	beqz	a5,800049bc <dirlink+0x6c>
  for(off = 0; off < dp->size; off += sizeof(de)){
    80004998:	24c1                	addiw	s1,s1,16
    8000499a:	04c92783          	lw	a5,76(s2)
    8000499e:	fef4e1e3          	bltu	s1,a5,80004980 <dirlink+0x30>
    800049a2:	79a2                	ld	s3,40(sp)
    800049a4:	7a02                	ld	s4,32(sp)
    800049a6:	a829                	j	800049c0 <dirlink+0x70>
    iput(ip);
    800049a8:	9a7ff0ef          	jal	8000434e <iput>
    return -1;
    800049ac:	557d                	li	a0,-1
    800049ae:	a83d                	j	800049ec <dirlink+0x9c>
      panic("dirlink read");
    800049b0:	00004517          	auipc	a0,0x4
    800049b4:	7c850513          	addi	a0,a0,1992 # 80009178 <etext+0x1178>
    800049b8:	88efc0ef          	jal	80000a46 <panic>
    800049bc:	79a2                	ld	s3,40(sp)
    800049be:	7a02                	ld	s4,32(sp)
  strncpy(de.name, name, DIRSIZ);
    800049c0:	4639                	li	a2,14
    800049c2:	85d6                	mv	a1,s5
    800049c4:	fb240513          	addi	a0,s0,-78
    800049c8:	a29fc0ef          	jal	800013f0 <strncpy>
  de.inum = inum;
    800049cc:	fb641823          	sh	s6,-80(s0)
  if(writei(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    800049d0:	4741                	li	a4,16
    800049d2:	86a6                	mv	a3,s1
    800049d4:	fb040613          	addi	a2,s0,-80
    800049d8:	4581                	li	a1,0
    800049da:	854a                	mv	a0,s2
    800049dc:	c75ff0ef          	jal	80004650 <writei>
    800049e0:	1541                	addi	a0,a0,-16
    800049e2:	00a03533          	snez	a0,a0
    800049e6:	40a0053b          	negw	a0,a0
    800049ea:	74e2                	ld	s1,56(sp)
}
    800049ec:	60a6                	ld	ra,72(sp)
    800049ee:	6406                	ld	s0,64(sp)
    800049f0:	7942                	ld	s2,48(sp)
    800049f2:	6ae2                	ld	s5,24(sp)
    800049f4:	6b42                	ld	s6,16(sp)
    800049f6:	6161                	addi	sp,sp,80
    800049f8:	8082                	ret

00000000800049fa <namei>:

struct inode*
namei(char *path)
{
    800049fa:	1101                	addi	sp,sp,-32
    800049fc:	ec06                	sd	ra,24(sp)
    800049fe:	e822                	sd	s0,16(sp)
    80004a00:	1000                	addi	s0,sp,32
  char name[DIRSIZ];
  return namex(path, 0, name);
    80004a02:	fe040613          	addi	a2,s0,-32
    80004a06:	4581                	li	a1,0
    80004a08:	e0bff0ef          	jal	80004812 <namex>
}
    80004a0c:	60e2                	ld	ra,24(sp)
    80004a0e:	6442                	ld	s0,16(sp)
    80004a10:	6105                	addi	sp,sp,32
    80004a12:	8082                	ret

0000000080004a14 <nameiparent>:

struct inode*
nameiparent(char *path, char *name)
{
    80004a14:	1141                	addi	sp,sp,-16
    80004a16:	e406                	sd	ra,8(sp)
    80004a18:	e022                	sd	s0,0(sp)
    80004a1a:	0800                	addi	s0,sp,16
    80004a1c:	862e                	mv	a2,a1
  return namex(path, 1, name);
    80004a1e:	4585                	li	a1,1
    80004a20:	df3ff0ef          	jal	80004812 <namex>
}
    80004a24:	60a2                	ld	ra,8(sp)
    80004a26:	6402                	ld	s0,0(sp)
    80004a28:	0141                	addi	sp,sp,16
    80004a2a:	8082                	ret

0000000080004a2c <write_head>:
// This is the true point at which the
// current transaction commits.
//transaction完成后写log header，标志着一次transaction完成
static void
write_head(void)
{
    80004a2c:	1101                	addi	sp,sp,-32
    80004a2e:	ec06                	sd	ra,24(sp)
    80004a30:	e822                	sd	s0,16(sp)
    80004a32:	e426                	sd	s1,8(sp)
    80004a34:	e04a                	sd	s2,0(sp)
    80004a36:	1000                	addi	s0,sp,32
  struct buf *buf = bread(log.dev, log.start);
    80004a38:	00011917          	auipc	s2,0x11
    80004a3c:	3a090913          	addi	s2,s2,928 # 80015dd8 <log>
    80004a40:	01892583          	lw	a1,24(s2)
    80004a44:	02492503          	lw	a0,36(s2)
    80004a48:	8ecff0ef          	jal	80003b34 <bread>
    80004a4c:	84aa                	mv	s1,a0
  struct logheader *hb = (struct logheader *) (buf->data);
  int i;
  hb->n = log.lh.n;
    80004a4e:	02892603          	lw	a2,40(s2)
    80004a52:	cd30                	sw	a2,88(a0)
  for (i = 0; i < log.lh.n; i++) {
    80004a54:	00c05f63          	blez	a2,80004a72 <write_head+0x46>
    80004a58:	00011717          	auipc	a4,0x11
    80004a5c:	3ac70713          	addi	a4,a4,940 # 80015e04 <log+0x2c>
    80004a60:	87aa                	mv	a5,a0
    80004a62:	060a                	slli	a2,a2,0x2
    80004a64:	962a                	add	a2,a2,a0
    hb->block[i] = log.lh.block[i];
    80004a66:	4314                	lw	a3,0(a4)
    80004a68:	cff4                	sw	a3,92(a5)
  for (i = 0; i < log.lh.n; i++) {
    80004a6a:	0711                	addi	a4,a4,4
    80004a6c:	0791                	addi	a5,a5,4
    80004a6e:	fec79ce3          	bne	a5,a2,80004a66 <write_head+0x3a>
  }
  bwrite(buf);
    80004a72:	8526                	mv	a0,s1
    80004a74:	996ff0ef          	jal	80003c0a <bwrite>
  brelse(buf);
    80004a78:	8526                	mv	a0,s1
    80004a7a:	9c2ff0ef          	jal	80003c3c <brelse>
}
    80004a7e:	60e2                	ld	ra,24(sp)
    80004a80:	6442                	ld	s0,16(sp)
    80004a82:	64a2                	ld	s1,8(sp)
    80004a84:	6902                	ld	s2,0(sp)
    80004a86:	6105                	addi	sp,sp,32
    80004a88:	8082                	ret

0000000080004a8a <install_trans>:
  for (tail = 0; tail < log.lh.n; tail++) {
    80004a8a:	00011797          	auipc	a5,0x11
    80004a8e:	3767a783          	lw	a5,886(a5) # 80015e00 <log+0x28>
    80004a92:	0cf05163          	blez	a5,80004b54 <install_trans+0xca>
{
    80004a96:	715d                	addi	sp,sp,-80
    80004a98:	e486                	sd	ra,72(sp)
    80004a9a:	e0a2                	sd	s0,64(sp)
    80004a9c:	fc26                	sd	s1,56(sp)
    80004a9e:	f84a                	sd	s2,48(sp)
    80004aa0:	f44e                	sd	s3,40(sp)
    80004aa2:	f052                	sd	s4,32(sp)
    80004aa4:	ec56                	sd	s5,24(sp)
    80004aa6:	e85a                	sd	s6,16(sp)
    80004aa8:	e45e                	sd	s7,8(sp)
    80004aaa:	e062                	sd	s8,0(sp)
    80004aac:	0880                	addi	s0,sp,80
    80004aae:	8b2a                	mv	s6,a0
    80004ab0:	00011a97          	auipc	s5,0x11
    80004ab4:	354a8a93          	addi	s5,s5,852 # 80015e04 <log+0x2c>
  for (tail = 0; tail < log.lh.n; tail++) {
    80004ab8:	4981                	li	s3,0
      printf("recovering tail %d dst %d\n", tail, log.lh.block[tail]);
    80004aba:	00004c17          	auipc	s8,0x4
    80004abe:	6cec0c13          	addi	s8,s8,1742 # 80009188 <etext+0x1188>
    struct buf *lbuf = bread(log.dev, log.start+tail+1); // read log block
    80004ac2:	00011a17          	auipc	s4,0x11
    80004ac6:	316a0a13          	addi	s4,s4,790 # 80015dd8 <log>
    memmove(dbuf->data, lbuf->data, BSIZE);  // copy block to dst
    80004aca:	40000b93          	li	s7,1024
    80004ace:	a025                	j	80004af6 <install_trans+0x6c>
      printf("recovering tail %d dst %d\n", tail, log.lh.block[tail]);
    80004ad0:	000aa603          	lw	a2,0(s5)
    80004ad4:	85ce                	mv	a1,s3
    80004ad6:	8562                	mv	a0,s8
    80004ad8:	c45fb0ef          	jal	8000071c <printf>
    80004adc:	a839                	j	80004afa <install_trans+0x70>
    brelse(lbuf);
    80004ade:	854a                	mv	a0,s2
    80004ae0:	95cff0ef          	jal	80003c3c <brelse>
    brelse(dbuf);
    80004ae4:	8526                	mv	a0,s1
    80004ae6:	956ff0ef          	jal	80003c3c <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
    80004aea:	2985                	addiw	s3,s3,1
    80004aec:	0a91                	addi	s5,s5,4
    80004aee:	028a2783          	lw	a5,40(s4)
    80004af2:	04f9d563          	bge	s3,a5,80004b3c <install_trans+0xb2>
    if(recovering) {
    80004af6:	fc0b1de3          	bnez	s6,80004ad0 <install_trans+0x46>
    struct buf *lbuf = bread(log.dev, log.start+tail+1); // read log block
    80004afa:	018a2583          	lw	a1,24(s4)
    80004afe:	013585bb          	addw	a1,a1,s3
    80004b02:	2585                	addiw	a1,a1,1
    80004b04:	024a2503          	lw	a0,36(s4)
    80004b08:	82cff0ef          	jal	80003b34 <bread>
    80004b0c:	892a                	mv	s2,a0
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]); // read dst
    80004b0e:	000aa583          	lw	a1,0(s5)
    80004b12:	024a2503          	lw	a0,36(s4)
    80004b16:	81eff0ef          	jal	80003b34 <bread>
    80004b1a:	84aa                	mv	s1,a0
    memmove(dbuf->data, lbuf->data, BSIZE);  // copy block to dst
    80004b1c:	865e                	mv	a2,s7
    80004b1e:	05890593          	addi	a1,s2,88
    80004b22:	05850513          	addi	a0,a0,88
    80004b26:	81dfc0ef          	jal	80001342 <memmove>
    bwrite(dbuf);  // write dst to disk
    80004b2a:	8526                	mv	a0,s1
    80004b2c:	8deff0ef          	jal	80003c0a <bwrite>
    if(recovering == 0)
    80004b30:	fa0b17e3          	bnez	s6,80004ade <install_trans+0x54>
      bunpin(dbuf);
    80004b34:	8526                	mv	a0,s1
    80004b36:	9beff0ef          	jal	80003cf4 <bunpin>
    80004b3a:	b755                	j	80004ade <install_trans+0x54>
}
    80004b3c:	60a6                	ld	ra,72(sp)
    80004b3e:	6406                	ld	s0,64(sp)
    80004b40:	74e2                	ld	s1,56(sp)
    80004b42:	7942                	ld	s2,48(sp)
    80004b44:	79a2                	ld	s3,40(sp)
    80004b46:	7a02                	ld	s4,32(sp)
    80004b48:	6ae2                	ld	s5,24(sp)
    80004b4a:	6b42                	ld	s6,16(sp)
    80004b4c:	6ba2                	ld	s7,8(sp)
    80004b4e:	6c02                	ld	s8,0(sp)
    80004b50:	6161                	addi	sp,sp,80
    80004b52:	8082                	ret
    80004b54:	8082                	ret

0000000080004b56 <initlog>:
{
    80004b56:	7179                	addi	sp,sp,-48
    80004b58:	f406                	sd	ra,40(sp)
    80004b5a:	f022                	sd	s0,32(sp)
    80004b5c:	ec26                	sd	s1,24(sp)
    80004b5e:	e84a                	sd	s2,16(sp)
    80004b60:	e44e                	sd	s3,8(sp)
    80004b62:	1800                	addi	s0,sp,48
    80004b64:	84aa                	mv	s1,a0
    80004b66:	89ae                	mv	s3,a1
  initlock(&log.lock, "log");
    80004b68:	00011917          	auipc	s2,0x11
    80004b6c:	27090913          	addi	s2,s2,624 # 80015dd8 <log>
    80004b70:	00004597          	auipc	a1,0x4
    80004b74:	63858593          	addi	a1,a1,1592 # 800091a8 <etext+0x11a8>
    80004b78:	854a                	mv	a0,s2
    80004b7a:	ea2fc0ef          	jal	8000121c <initlock>
  log.start = sb->logstart;
    80004b7e:	0149a583          	lw	a1,20(s3)
    80004b82:	00b92c23          	sw	a1,24(s2)
  log.dev = dev;
    80004b86:	02992223          	sw	s1,36(s2)
  struct buf *buf = bread(log.dev, log.start);
    80004b8a:	8526                	mv	a0,s1
    80004b8c:	fa9fe0ef          	jal	80003b34 <bread>
  log.lh.n = lh->n;
    80004b90:	4d30                	lw	a2,88(a0)
    80004b92:	02c92423          	sw	a2,40(s2)
  for (i = 0; i < log.lh.n; i++) {
    80004b96:	00c05f63          	blez	a2,80004bb4 <initlog+0x5e>
    80004b9a:	87aa                	mv	a5,a0
    80004b9c:	00011717          	auipc	a4,0x11
    80004ba0:	26870713          	addi	a4,a4,616 # 80015e04 <log+0x2c>
    80004ba4:	060a                	slli	a2,a2,0x2
    80004ba6:	962a                	add	a2,a2,a0
    log.lh.block[i] = lh->block[i];
    80004ba8:	4ff4                	lw	a3,92(a5)
    80004baa:	c314                	sw	a3,0(a4)
  for (i = 0; i < log.lh.n; i++) {
    80004bac:	0791                	addi	a5,a5,4
    80004bae:	0711                	addi	a4,a4,4
    80004bb0:	fec79ce3          	bne	a5,a2,80004ba8 <initlog+0x52>
  brelse(buf);
    80004bb4:	888ff0ef          	jal	80003c3c <brelse>

static void
recover_from_log(void)
{
  read_head();
  if(log.lh.n!=0)
    80004bb8:	00011797          	auipc	a5,0x11
    80004bbc:	2487a783          	lw	a5,584(a5) # 80015e00 <log+0x28>
    80004bc0:	e79d                	bnez	a5,80004bee <initlog+0x98>
  {
    printf("recover_from_log: log remain to be recovered\n");
  }
  install_trans(1); // if committed, copy from log to disk
    80004bc2:	4505                	li	a0,1
    80004bc4:	ec7ff0ef          	jal	80004a8a <install_trans>
  log.lh.n = 0;
    80004bc8:	00011797          	auipc	a5,0x11
    80004bcc:	2207ac23          	sw	zero,568(a5) # 80015e00 <log+0x28>
  write_head(); // clear the log
    80004bd0:	e5dff0ef          	jal	80004a2c <write_head>
  printf("recover_from_log: log recovered\n");
    80004bd4:	00004517          	auipc	a0,0x4
    80004bd8:	60c50513          	addi	a0,a0,1548 # 800091e0 <etext+0x11e0>
    80004bdc:	b41fb0ef          	jal	8000071c <printf>
}
    80004be0:	70a2                	ld	ra,40(sp)
    80004be2:	7402                	ld	s0,32(sp)
    80004be4:	64e2                	ld	s1,24(sp)
    80004be6:	6942                	ld	s2,16(sp)
    80004be8:	69a2                	ld	s3,8(sp)
    80004bea:	6145                	addi	sp,sp,48
    80004bec:	8082                	ret
    printf("recover_from_log: log remain to be recovered\n");
    80004bee:	00004517          	auipc	a0,0x4
    80004bf2:	5c250513          	addi	a0,a0,1474 # 800091b0 <etext+0x11b0>
    80004bf6:	b27fb0ef          	jal	8000071c <printf>
    80004bfa:	b7e1                	j	80004bc2 <initlog+0x6c>

0000000080004bfc <begin_op>:

// called at the start of each FS system call.
//每次操作文件系统开始时调用，开始记录
void
begin_op(void)
{
    80004bfc:	1101                	addi	sp,sp,-32
    80004bfe:	ec06                	sd	ra,24(sp)
    80004c00:	e822                	sd	s0,16(sp)
    80004c02:	e426                	sd	s1,8(sp)
    80004c04:	e04a                	sd	s2,0(sp)
    80004c06:	1000                	addi	s0,sp,32
  acquire(&log.lock);
    80004c08:	00011517          	auipc	a0,0x11
    80004c0c:	1d050513          	addi	a0,a0,464 # 80015dd8 <log>
    80004c10:	e52fc0ef          	jal	80001262 <acquire>
  while(1){
    if(log.committing){
    80004c14:	00011497          	auipc	s1,0x11
    80004c18:	1c448493          	addi	s1,s1,452 # 80015dd8 <log>
      sleep(&log, &log.lock);
    } else if(log.lh.n + (log.outstanding+1)*MAXOPBLOCKS > LOGBLOCKS){
    80004c1c:	4979                	li	s2,30
    80004c1e:	a029                	j	80004c28 <begin_op+0x2c>
      sleep(&log, &log.lock);
    80004c20:	85a6                	mv	a1,s1
    80004c22:	8526                	mv	a0,s1
    80004c24:	9eefe0ef          	jal	80002e12 <sleep>
    if(log.committing){
    80004c28:	509c                	lw	a5,32(s1)
    80004c2a:	fbfd                	bnez	a5,80004c20 <begin_op+0x24>
    } else if(log.lh.n + (log.outstanding+1)*MAXOPBLOCKS > LOGBLOCKS){
    80004c2c:	4cd8                	lw	a4,28(s1)
    80004c2e:	2705                	addiw	a4,a4,1
    80004c30:	0027179b          	slliw	a5,a4,0x2
    80004c34:	9fb9                	addw	a5,a5,a4
    80004c36:	0017979b          	slliw	a5,a5,0x1
    80004c3a:	5494                	lw	a3,40(s1)
    80004c3c:	9fb5                	addw	a5,a5,a3
    80004c3e:	00f95763          	bge	s2,a5,80004c4c <begin_op+0x50>
      // this op might exhaust log space; wait for commit.
      sleep(&log, &log.lock);
    80004c42:	85a6                	mv	a1,s1
    80004c44:	8526                	mv	a0,s1
    80004c46:	9ccfe0ef          	jal	80002e12 <sleep>
    80004c4a:	bff9                	j	80004c28 <begin_op+0x2c>
    } else {
      log.outstanding += 1;
    80004c4c:	00011797          	auipc	a5,0x11
    80004c50:	1ae7a423          	sw	a4,424(a5) # 80015df4 <log+0x1c>
      release(&log.lock);
    80004c54:	00011517          	auipc	a0,0x11
    80004c58:	18450513          	addi	a0,a0,388 # 80015dd8 <log>
    80004c5c:	e4afc0ef          	jal	800012a6 <release>
      break;
    }
  }
}
    80004c60:	60e2                	ld	ra,24(sp)
    80004c62:	6442                	ld	s0,16(sp)
    80004c64:	64a2                	ld	s1,8(sp)
    80004c66:	6902                	ld	s2,0(sp)
    80004c68:	6105                	addi	sp,sp,32
    80004c6a:	8082                	ret

0000000080004c6c <end_op>:

// called at the end of each FS system call.
// commits if this was the last outstanding operation.
void
end_op(void)
{
    80004c6c:	7139                	addi	sp,sp,-64
    80004c6e:	fc06                	sd	ra,56(sp)
    80004c70:	f822                	sd	s0,48(sp)
    80004c72:	f426                	sd	s1,40(sp)
    80004c74:	f04a                	sd	s2,32(sp)
    80004c76:	0080                	addi	s0,sp,64
  int do_commit = 0;

  acquire(&log.lock);
    80004c78:	00011497          	auipc	s1,0x11
    80004c7c:	16048493          	addi	s1,s1,352 # 80015dd8 <log>
    80004c80:	8526                	mv	a0,s1
    80004c82:	de0fc0ef          	jal	80001262 <acquire>
  log.outstanding -= 1;
    80004c86:	4cdc                	lw	a5,28(s1)
    80004c88:	37fd                	addiw	a5,a5,-1
    80004c8a:	893e                	mv	s2,a5
    80004c8c:	ccdc                	sw	a5,28(s1)
  if(log.committing)
    80004c8e:	509c                	lw	a5,32(s1)
    80004c90:	12079863          	bnez	a5,80004dc0 <end_op+0x154>
    panic("log.committing");
  if(log.outstanding == 0){
    80004c94:	12091f63          	bnez	s2,80004dd2 <end_op+0x166>
    do_commit = 1;
    log.committing = 1;
    80004c98:	00011497          	auipc	s1,0x11
    80004c9c:	14048493          	addi	s1,s1,320 # 80015dd8 <log>
    80004ca0:	4785                	li	a5,1
    80004ca2:	d09c                	sw	a5,32(s1)
    // begin_op() may be waiting for log space,
    // and decrementing log.outstanding has decreased
    // the amount of reserved space.
    wakeup(&log);
  }
  release(&log.lock);
    80004ca4:	8526                	mv	a0,s1
    80004ca6:	e00fc0ef          	jal	800012a6 <release>
}

static void
commit()
{
  if (log.lh.n > 0) {
    80004caa:	549c                	lw	a5,40(s1)
    80004cac:	0ef05363          	blez	a5,80004d92 <end_op+0x126>
    80004cb0:	ec4e                	sd	s3,24(sp)
    80004cb2:	e852                	sd	s4,16(sp)
    80004cb4:	e456                	sd	s5,8(sp)
    // 崩溃点 1：刚准备写 log，还没真正写
    if (crash_in_commit && crash_point == 1) {
    80004cb6:	00005797          	auipc	a5,0x5
    80004cba:	eea7a783          	lw	a5,-278(a5) # 80009ba0 <crash_in_commit>
    80004cbe:	cb81                	beqz	a5,80004cce <end_op+0x62>
    80004cc0:	00005717          	auipc	a4,0x5
    80004cc4:	edc72703          	lw	a4,-292(a4) # 80009b9c <crash_point>
    80004cc8:	4785                	li	a5,1
    80004cca:	12f70663          	beq	a4,a5,80004df6 <end_op+0x18a>
  for (tail = 0; tail < log.lh.n; tail++) {
    80004cce:	00011a97          	auipc	s5,0x11
    80004cd2:	136a8a93          	addi	s5,s5,310 # 80015e04 <log+0x2c>
    struct buf *to = bread(log.dev, log.start+tail+1); // log block
    80004cd6:	00011a17          	auipc	s4,0x11
    80004cda:	102a0a13          	addi	s4,s4,258 # 80015dd8 <log>
    80004cde:	018a2583          	lw	a1,24(s4)
    80004ce2:	012585bb          	addw	a1,a1,s2
    80004ce6:	2585                	addiw	a1,a1,1
    80004ce8:	024a2503          	lw	a0,36(s4)
    80004cec:	e49fe0ef          	jal	80003b34 <bread>
    80004cf0:	84aa                	mv	s1,a0
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
    80004cf2:	000aa583          	lw	a1,0(s5)
    80004cf6:	024a2503          	lw	a0,36(s4)
    80004cfa:	e3bfe0ef          	jal	80003b34 <bread>
    80004cfe:	89aa                	mv	s3,a0
    memmove(to->data, from->data, BSIZE);
    80004d00:	40000613          	li	a2,1024
    80004d04:	05850593          	addi	a1,a0,88
    80004d08:	05848513          	addi	a0,s1,88
    80004d0c:	e36fc0ef          	jal	80001342 <memmove>
    bwrite(to);  // write the log
    80004d10:	8526                	mv	a0,s1
    80004d12:	ef9fe0ef          	jal	80003c0a <bwrite>
    brelse(from);
    80004d16:	854e                	mv	a0,s3
    80004d18:	f25fe0ef          	jal	80003c3c <brelse>
    brelse(to);
    80004d1c:	8526                	mv	a0,s1
    80004d1e:	f1ffe0ef          	jal	80003c3c <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
    80004d22:	2905                	addiw	s2,s2,1
    80004d24:	0a91                	addi	s5,s5,4
    80004d26:	028a2783          	lw	a5,40(s4)
    80004d2a:	faf94ae3          	blt	s2,a5,80004cde <end_op+0x72>
    }

    write_log();

    // 崩溃点 2：log block 已经写好，但 header 还没写
    if (crash_in_commit && crash_point == 2) {
    80004d2e:	00005797          	auipc	a5,0x5
    80004d32:	e727a783          	lw	a5,-398(a5) # 80009ba0 <crash_in_commit>
    80004d36:	cb81                	beqz	a5,80004d46 <end_op+0xda>
    80004d38:	00005717          	auipc	a4,0x5
    80004d3c:	e6472703          	lw	a4,-412(a4) # 80009b9c <crash_point>
    80004d40:	4789                	li	a5,2
    80004d42:	0cf70063          	beq	a4,a5,80004e02 <end_op+0x196>
      panic("crash after write_log before write_head");
    }

    write_head();  // commit point
    80004d46:	ce7ff0ef          	jal	80004a2c <write_head>

    // 崩溃点 3：已经 commit 成功，但还没把数据安装到家乡块
    if (crash_in_commit && crash_point == 3) {
    80004d4a:	00005797          	auipc	a5,0x5
    80004d4e:	e567a783          	lw	a5,-426(a5) # 80009ba0 <crash_in_commit>
    80004d52:	cb81                	beqz	a5,80004d62 <end_op+0xf6>
    80004d54:	00005717          	auipc	a4,0x5
    80004d58:	e4872703          	lw	a4,-440(a4) # 80009b9c <crash_point>
    80004d5c:	478d                	li	a5,3
    80004d5e:	0af70863          	beq	a4,a5,80004e0e <end_op+0x1a2>
      panic("crash after write_head before install_trans");
    }

    install_trans(0);
    80004d62:	4501                	li	a0,0
    80004d64:	d27ff0ef          	jal	80004a8a <install_trans>

    // 崩溃点 4：install_trans 做了一部分甚至全部，但 header 还没清空
    if (crash_in_commit && crash_point == 4) {
    80004d68:	00005797          	auipc	a5,0x5
    80004d6c:	e387a783          	lw	a5,-456(a5) # 80009ba0 <crash_in_commit>
    80004d70:	cb81                	beqz	a5,80004d80 <end_op+0x114>
    80004d72:	00005717          	auipc	a4,0x5
    80004d76:	e2a72703          	lw	a4,-470(a4) # 80009b9c <crash_point>
    80004d7a:	4791                	li	a5,4
    80004d7c:	08f70f63          	beq	a4,a5,80004e1a <end_op+0x1ae>
      panic("crash after install_trans before clear_head");
    }

    log.lh.n = 0;
    80004d80:	00011797          	auipc	a5,0x11
    80004d84:	0807a023          	sw	zero,128(a5) # 80015e00 <log+0x28>
    write_head();  // clear log
    80004d88:	ca5ff0ef          	jal	80004a2c <write_head>
    80004d8c:	69e2                	ld	s3,24(sp)
    80004d8e:	6a42                	ld	s4,16(sp)
    80004d90:	6aa2                	ld	s5,8(sp)
    acquire(&log.lock);
    80004d92:	00011517          	auipc	a0,0x11
    80004d96:	04650513          	addi	a0,a0,70 # 80015dd8 <log>
    80004d9a:	cc8fc0ef          	jal	80001262 <acquire>
    log.committing = 0;
    80004d9e:	00011797          	auipc	a5,0x11
    80004da2:	0407ad23          	sw	zero,90(a5) # 80015df8 <log+0x20>
    wakeup(&log);
    80004da6:	00011517          	auipc	a0,0x11
    80004daa:	03250513          	addi	a0,a0,50 # 80015dd8 <log>
    80004dae:	8b0fe0ef          	jal	80002e5e <wakeup>
    release(&log.lock);
    80004db2:	00011517          	auipc	a0,0x11
    80004db6:	02650513          	addi	a0,a0,38 # 80015dd8 <log>
    80004dba:	cecfc0ef          	jal	800012a6 <release>
}
    80004dbe:	a035                	j	80004dea <end_op+0x17e>
    80004dc0:	ec4e                	sd	s3,24(sp)
    80004dc2:	e852                	sd	s4,16(sp)
    80004dc4:	e456                	sd	s5,8(sp)
    panic("log.committing");
    80004dc6:	00004517          	auipc	a0,0x4
    80004dca:	44250513          	addi	a0,a0,1090 # 80009208 <etext+0x1208>
    80004dce:	c79fb0ef          	jal	80000a46 <panic>
    wakeup(&log);
    80004dd2:	00011517          	auipc	a0,0x11
    80004dd6:	00650513          	addi	a0,a0,6 # 80015dd8 <log>
    80004dda:	884fe0ef          	jal	80002e5e <wakeup>
  release(&log.lock);
    80004dde:	00011517          	auipc	a0,0x11
    80004de2:	ffa50513          	addi	a0,a0,-6 # 80015dd8 <log>
    80004de6:	cc0fc0ef          	jal	800012a6 <release>
}
    80004dea:	70e2                	ld	ra,56(sp)
    80004dec:	7442                	ld	s0,48(sp)
    80004dee:	74a2                	ld	s1,40(sp)
    80004df0:	7902                	ld	s2,32(sp)
    80004df2:	6121                	addi	sp,sp,64
    80004df4:	8082                	ret
      panic("crash before write_log");
    80004df6:	00004517          	auipc	a0,0x4
    80004dfa:	42250513          	addi	a0,a0,1058 # 80009218 <etext+0x1218>
    80004dfe:	c49fb0ef          	jal	80000a46 <panic>
      panic("crash after write_log before write_head");
    80004e02:	00004517          	auipc	a0,0x4
    80004e06:	42e50513          	addi	a0,a0,1070 # 80009230 <etext+0x1230>
    80004e0a:	c3dfb0ef          	jal	80000a46 <panic>
      panic("crash after write_head before install_trans");
    80004e0e:	00004517          	auipc	a0,0x4
    80004e12:	44a50513          	addi	a0,a0,1098 # 80009258 <etext+0x1258>
    80004e16:	c31fb0ef          	jal	80000a46 <panic>
      panic("crash after install_trans before clear_head");
    80004e1a:	00004517          	auipc	a0,0x4
    80004e1e:	46e50513          	addi	a0,a0,1134 # 80009288 <etext+0x1288>
    80004e22:	c25fb0ef          	jal	80000a46 <panic>

0000000080004e26 <log_write>:
//   log_write(bp)
//   brelse(bp)
void
log_write(struct buf *b)
//将要修改的block信息写入到内存的og中
{
    80004e26:	1101                	addi	sp,sp,-32
    80004e28:	ec06                	sd	ra,24(sp)
    80004e2a:	e822                	sd	s0,16(sp)
    80004e2c:	e426                	sd	s1,8(sp)
    80004e2e:	1000                	addi	s0,sp,32
    80004e30:	84aa                	mv	s1,a0
  int i;

  acquire(&log.lock);
    80004e32:	00011517          	auipc	a0,0x11
    80004e36:	fa650513          	addi	a0,a0,-90 # 80015dd8 <log>
    80004e3a:	c28fc0ef          	jal	80001262 <acquire>
  if (log.lh.n >= LOGBLOCKS)
    80004e3e:	00011617          	auipc	a2,0x11
    80004e42:	fc262603          	lw	a2,-62(a2) # 80015e00 <log+0x28>
    80004e46:	47f5                	li	a5,29
    80004e48:	04c7cd63          	blt	a5,a2,80004ea2 <log_write+0x7c>
    panic("too big a transaction");
  if (log.outstanding < 1)
    80004e4c:	00011797          	auipc	a5,0x11
    80004e50:	fa87a783          	lw	a5,-88(a5) # 80015df4 <log+0x1c>
    80004e54:	04f05d63          	blez	a5,80004eae <log_write+0x88>
    panic("log_write outside of trans");

  for (i = 0; i < log.lh.n; i++) {
    80004e58:	4781                	li	a5,0
    80004e5a:	06c05063          	blez	a2,80004eba <log_write+0x94>
    if (log.lh.block[i] == b->blockno)   // log absorption
    80004e5e:	44cc                	lw	a1,12(s1)
    80004e60:	00011717          	auipc	a4,0x11
    80004e64:	fa470713          	addi	a4,a4,-92 # 80015e04 <log+0x2c>
  for (i = 0; i < log.lh.n; i++) {
    80004e68:	4781                	li	a5,0
    if (log.lh.block[i] == b->blockno)   // log absorption
    80004e6a:	4314                	lw	a3,0(a4)
    80004e6c:	04b68763          	beq	a3,a1,80004eba <log_write+0x94>
  for (i = 0; i < log.lh.n; i++) {
    80004e70:	2785                	addiw	a5,a5,1
    80004e72:	0711                	addi	a4,a4,4
    80004e74:	fef61be3          	bne	a2,a5,80004e6a <log_write+0x44>
      break;
  }
  log.lh.block[i] = b->blockno;
    80004e78:	060a                	slli	a2,a2,0x2
    80004e7a:	02060613          	addi	a2,a2,32
    80004e7e:	00011797          	auipc	a5,0x11
    80004e82:	f5a78793          	addi	a5,a5,-166 # 80015dd8 <log>
    80004e86:	97b2                	add	a5,a5,a2
    80004e88:	44d8                	lw	a4,12(s1)
    80004e8a:	c7d8                	sw	a4,12(a5)
  if (i == log.lh.n) {  // Add new block to log?
    bpin(b);
    80004e8c:	8526                	mv	a0,s1
    80004e8e:	e33fe0ef          	jal	80003cc0 <bpin>
    log.lh.n++;
    80004e92:	00011717          	auipc	a4,0x11
    80004e96:	f4670713          	addi	a4,a4,-186 # 80015dd8 <log>
    80004e9a:	571c                	lw	a5,40(a4)
    80004e9c:	2785                	addiw	a5,a5,1
    80004e9e:	d71c                	sw	a5,40(a4)
    80004ea0:	a815                	j	80004ed4 <log_write+0xae>
    panic("too big a transaction");
    80004ea2:	00004517          	auipc	a0,0x4
    80004ea6:	41650513          	addi	a0,a0,1046 # 800092b8 <etext+0x12b8>
    80004eaa:	b9dfb0ef          	jal	80000a46 <panic>
    panic("log_write outside of trans");
    80004eae:	00004517          	auipc	a0,0x4
    80004eb2:	42250513          	addi	a0,a0,1058 # 800092d0 <etext+0x12d0>
    80004eb6:	b91fb0ef          	jal	80000a46 <panic>
  log.lh.block[i] = b->blockno;
    80004eba:	00279693          	slli	a3,a5,0x2
    80004ebe:	02068693          	addi	a3,a3,32
    80004ec2:	00011717          	auipc	a4,0x11
    80004ec6:	f1670713          	addi	a4,a4,-234 # 80015dd8 <log>
    80004eca:	9736                	add	a4,a4,a3
    80004ecc:	44d4                	lw	a3,12(s1)
    80004ece:	c754                	sw	a3,12(a4)
  if (i == log.lh.n) {  // Add new block to log?
    80004ed0:	faf60ee3          	beq	a2,a5,80004e8c <log_write+0x66>
  }
  release(&log.lock);
    80004ed4:	00011517          	auipc	a0,0x11
    80004ed8:	f0450513          	addi	a0,a0,-252 # 80015dd8 <log>
    80004edc:	bcafc0ef          	jal	800012a6 <release>
}
    80004ee0:	60e2                	ld	ra,24(sp)
    80004ee2:	6442                	ld	s0,16(sp)
    80004ee4:	64a2                	ld	s1,8(sp)
    80004ee6:	6105                	addi	sp,sp,32
    80004ee8:	8082                	ret

0000000080004eea <initsleeplock>:

#include "def.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    80004eea:	1101                	addi	sp,sp,-32
    80004eec:	ec06                	sd	ra,24(sp)
    80004eee:	e822                	sd	s0,16(sp)
    80004ef0:	e426                	sd	s1,8(sp)
    80004ef2:	e04a                	sd	s2,0(sp)
    80004ef4:	1000                	addi	s0,sp,32
    80004ef6:	84aa                	mv	s1,a0
    80004ef8:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    80004efa:	00004597          	auipc	a1,0x4
    80004efe:	3f658593          	addi	a1,a1,1014 # 800092f0 <etext+0x12f0>
    80004f02:	0521                	addi	a0,a0,8
    80004f04:	b18fc0ef          	jal	8000121c <initlock>
  lk->name = name;
    80004f08:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    80004f0c:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80004f10:	0204a423          	sw	zero,40(s1)
}
    80004f14:	60e2                	ld	ra,24(sp)
    80004f16:	6442                	ld	s0,16(sp)
    80004f18:	64a2                	ld	s1,8(sp)
    80004f1a:	6902                	ld	s2,0(sp)
    80004f1c:	6105                	addi	sp,sp,32
    80004f1e:	8082                	ret

0000000080004f20 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    80004f20:	1101                	addi	sp,sp,-32
    80004f22:	ec06                	sd	ra,24(sp)
    80004f24:	e822                	sd	s0,16(sp)
    80004f26:	e426                	sd	s1,8(sp)
    80004f28:	e04a                	sd	s2,0(sp)
    80004f2a:	1000                	addi	s0,sp,32
    80004f2c:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80004f2e:	00850913          	addi	s2,a0,8
    80004f32:	854a                	mv	a0,s2
    80004f34:	b2efc0ef          	jal	80001262 <acquire>
  while (lk->locked) {
    80004f38:	409c                	lw	a5,0(s1)
    80004f3a:	c799                	beqz	a5,80004f48 <acquiresleep+0x28>
    sleep(lk, &lk->lk);
    80004f3c:	85ca                	mv	a1,s2
    80004f3e:	8526                	mv	a0,s1
    80004f40:	ed3fd0ef          	jal	80002e12 <sleep>
  while (lk->locked) {
    80004f44:	409c                	lw	a5,0(s1)
    80004f46:	fbfd                	bnez	a5,80004f3c <acquiresleep+0x1c>
  }
  lk->locked = 1;
    80004f48:	4785                	li	a5,1
    80004f4a:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    80004f4c:	913fd0ef          	jal	8000285e <myproc>
    80004f50:	591c                	lw	a5,48(a0)
    80004f52:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    80004f54:	854a                	mv	a0,s2
    80004f56:	b50fc0ef          	jal	800012a6 <release>
}
    80004f5a:	60e2                	ld	ra,24(sp)
    80004f5c:	6442                	ld	s0,16(sp)
    80004f5e:	64a2                	ld	s1,8(sp)
    80004f60:	6902                	ld	s2,0(sp)
    80004f62:	6105                	addi	sp,sp,32
    80004f64:	8082                	ret

0000000080004f66 <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    80004f66:	1101                	addi	sp,sp,-32
    80004f68:	ec06                	sd	ra,24(sp)
    80004f6a:	e822                	sd	s0,16(sp)
    80004f6c:	e426                	sd	s1,8(sp)
    80004f6e:	e04a                	sd	s2,0(sp)
    80004f70:	1000                	addi	s0,sp,32
    80004f72:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80004f74:	00850913          	addi	s2,a0,8
    80004f78:	854a                	mv	a0,s2
    80004f7a:	ae8fc0ef          	jal	80001262 <acquire>
  lk->locked = 0;
    80004f7e:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80004f82:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    80004f86:	8526                	mv	a0,s1
    80004f88:	ed7fd0ef          	jal	80002e5e <wakeup>
  release(&lk->lk);
    80004f8c:	854a                	mv	a0,s2
    80004f8e:	b18fc0ef          	jal	800012a6 <release>
}
    80004f92:	60e2                	ld	ra,24(sp)
    80004f94:	6442                	ld	s0,16(sp)
    80004f96:	64a2                	ld	s1,8(sp)
    80004f98:	6902                	ld	s2,0(sp)
    80004f9a:	6105                	addi	sp,sp,32
    80004f9c:	8082                	ret

0000000080004f9e <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    80004f9e:	7179                	addi	sp,sp,-48
    80004fa0:	f406                	sd	ra,40(sp)
    80004fa2:	f022                	sd	s0,32(sp)
    80004fa4:	ec26                	sd	s1,24(sp)
    80004fa6:	e84a                	sd	s2,16(sp)
    80004fa8:	1800                	addi	s0,sp,48
    80004faa:	84aa                	mv	s1,a0
  int r;
  
  acquire(&lk->lk);
    80004fac:	00850913          	addi	s2,a0,8
    80004fb0:	854a                	mv	a0,s2
    80004fb2:	ab0fc0ef          	jal	80001262 <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    80004fb6:	409c                	lw	a5,0(s1)
    80004fb8:	ef81                	bnez	a5,80004fd0 <holdingsleep+0x32>
    80004fba:	4481                	li	s1,0
  release(&lk->lk);
    80004fbc:	854a                	mv	a0,s2
    80004fbe:	ae8fc0ef          	jal	800012a6 <release>
  return r;
}
    80004fc2:	8526                	mv	a0,s1
    80004fc4:	70a2                	ld	ra,40(sp)
    80004fc6:	7402                	ld	s0,32(sp)
    80004fc8:	64e2                	ld	s1,24(sp)
    80004fca:	6942                	ld	s2,16(sp)
    80004fcc:	6145                	addi	sp,sp,48
    80004fce:	8082                	ret
    80004fd0:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    80004fd2:	0284a983          	lw	s3,40(s1)
    80004fd6:	889fd0ef          	jal	8000285e <myproc>
    80004fda:	5904                	lw	s1,48(a0)
    80004fdc:	413484b3          	sub	s1,s1,s3
    80004fe0:	0014b493          	seqz	s1,s1
    80004fe4:	69a2                	ld	s3,8(sp)
    80004fe6:	bfd9                	j	80004fbc <holdingsleep+0x1e>

0000000080004fe8 <fileinit>:
struct {
  struct spinlock lock;
  struct file file[NFILE];
} ftable;

void fileinit(void) { initlock(&ftable.lock, "ftable"); }
    80004fe8:	1141                	addi	sp,sp,-16
    80004fea:	e406                	sd	ra,8(sp)
    80004fec:	e022                	sd	s0,0(sp)
    80004fee:	0800                	addi	s0,sp,16
    80004ff0:	00004597          	auipc	a1,0x4
    80004ff4:	31058593          	addi	a1,a1,784 # 80009300 <etext+0x1300>
    80004ff8:	00011517          	auipc	a0,0x11
    80004ffc:	f2850513          	addi	a0,a0,-216 # 80015f20 <ftable>
    80005000:	a1cfc0ef          	jal	8000121c <initlock>
    80005004:	60a2                	ld	ra,8(sp)
    80005006:	6402                	ld	s0,0(sp)
    80005008:	0141                	addi	sp,sp,16
    8000500a:	8082                	ret

000000008000500c <filealloc>:

// Allocate a file structure.
struct file *filealloc(void) {
    8000500c:	1101                	addi	sp,sp,-32
    8000500e:	ec06                	sd	ra,24(sp)
    80005010:	e822                	sd	s0,16(sp)
    80005012:	e426                	sd	s1,8(sp)
    80005014:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80005016:	00011517          	auipc	a0,0x11
    8000501a:	f0a50513          	addi	a0,a0,-246 # 80015f20 <ftable>
    8000501e:	a44fc0ef          	jal	80001262 <acquire>
  for (f = ftable.file; f < ftable.file + NFILE; f++) {
    80005022:	00011497          	auipc	s1,0x11
    80005026:	f1648493          	addi	s1,s1,-234 # 80015f38 <ftable+0x18>
    8000502a:	00012717          	auipc	a4,0x12
    8000502e:	eae70713          	addi	a4,a4,-338 # 80016ed8 <disk>
    if (f->ref == 0) {
    80005032:	40dc                	lw	a5,4(s1)
    80005034:	cf89                	beqz	a5,8000504e <filealloc+0x42>
  for (f = ftable.file; f < ftable.file + NFILE; f++) {
    80005036:	02848493          	addi	s1,s1,40
    8000503a:	fee49ce3          	bne	s1,a4,80005032 <filealloc+0x26>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    8000503e:	00011517          	auipc	a0,0x11
    80005042:	ee250513          	addi	a0,a0,-286 # 80015f20 <ftable>
    80005046:	a60fc0ef          	jal	800012a6 <release>
  return 0;
    8000504a:	4481                	li	s1,0
    8000504c:	a809                	j	8000505e <filealloc+0x52>
      f->ref = 1;
    8000504e:	4785                	li	a5,1
    80005050:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    80005052:	00011517          	auipc	a0,0x11
    80005056:	ece50513          	addi	a0,a0,-306 # 80015f20 <ftable>
    8000505a:	a4cfc0ef          	jal	800012a6 <release>
}
    8000505e:	8526                	mv	a0,s1
    80005060:	60e2                	ld	ra,24(sp)
    80005062:	6442                	ld	s0,16(sp)
    80005064:	64a2                	ld	s1,8(sp)
    80005066:	6105                	addi	sp,sp,32
    80005068:	8082                	ret

000000008000506a <filedup>:

// Increment ref count for file f.
struct file *filedup(struct file *f) {
    8000506a:	1101                	addi	sp,sp,-32
    8000506c:	ec06                	sd	ra,24(sp)
    8000506e:	e822                	sd	s0,16(sp)
    80005070:	e426                	sd	s1,8(sp)
    80005072:	1000                	addi	s0,sp,32
    80005074:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    80005076:	00011517          	auipc	a0,0x11
    8000507a:	eaa50513          	addi	a0,a0,-342 # 80015f20 <ftable>
    8000507e:	9e4fc0ef          	jal	80001262 <acquire>
  if (f->ref < 1)
    80005082:	40dc                	lw	a5,4(s1)
    80005084:	02f05063          	blez	a5,800050a4 <filedup+0x3a>
    panic("filedup");
  f->ref++;
    80005088:	2785                	addiw	a5,a5,1
    8000508a:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    8000508c:	00011517          	auipc	a0,0x11
    80005090:	e9450513          	addi	a0,a0,-364 # 80015f20 <ftable>
    80005094:	a12fc0ef          	jal	800012a6 <release>
  return f;
}
    80005098:	8526                	mv	a0,s1
    8000509a:	60e2                	ld	ra,24(sp)
    8000509c:	6442                	ld	s0,16(sp)
    8000509e:	64a2                	ld	s1,8(sp)
    800050a0:	6105                	addi	sp,sp,32
    800050a2:	8082                	ret
    panic("filedup");
    800050a4:	00004517          	auipc	a0,0x4
    800050a8:	26450513          	addi	a0,a0,612 # 80009308 <etext+0x1308>
    800050ac:	99bfb0ef          	jal	80000a46 <panic>

00000000800050b0 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void fileclose(struct file *f) {
    800050b0:	7139                	addi	sp,sp,-64
    800050b2:	fc06                	sd	ra,56(sp)
    800050b4:	f822                	sd	s0,48(sp)
    800050b6:	f426                	sd	s1,40(sp)
    800050b8:	0080                	addi	s0,sp,64
    800050ba:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    800050bc:	00011517          	auipc	a0,0x11
    800050c0:	e6450513          	addi	a0,a0,-412 # 80015f20 <ftable>
    800050c4:	99efc0ef          	jal	80001262 <acquire>
  if (f->ref < 1)
    800050c8:	40dc                	lw	a5,4(s1)
    800050ca:	04f05a63          	blez	a5,8000511e <fileclose+0x6e>
    panic("fileclose");
  if (--f->ref > 0) {
    800050ce:	37fd                	addiw	a5,a5,-1
    800050d0:	c0dc                	sw	a5,4(s1)
    800050d2:	06f04063          	bgtz	a5,80005132 <fileclose+0x82>
    800050d6:	f04a                	sd	s2,32(sp)
    800050d8:	ec4e                	sd	s3,24(sp)
    800050da:	e852                	sd	s4,16(sp)
    800050dc:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    800050de:	0004a903          	lw	s2,0(s1)
    800050e2:	0094c783          	lbu	a5,9(s1)
    800050e6:	8a3e                	mv	s4,a5
    800050e8:	689c                	ld	a5,16(s1)
    800050ea:	8abe                	mv	s5,a5
    800050ec:	6c9c                	ld	a5,24(s1)
    800050ee:	89be                	mv	s3,a5
  f->ref = 0;
    800050f0:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    800050f4:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    800050f8:	00011517          	auipc	a0,0x11
    800050fc:	e2850513          	addi	a0,a0,-472 # 80015f20 <ftable>
    80005100:	9a6fc0ef          	jal	800012a6 <release>

    if(ff.type == FD_PIPE){
    80005104:	4785                	li	a5,1
    80005106:	04f90163          	beq	s2,a5,80005148 <fileclose+0x98>
      pipeclose(ff.pipe, ff.writable);}
  if (ff.type == FD_INODE || ff.type == FD_DEVICE) {
    8000510a:	ffe9079b          	addiw	a5,s2,-2
    8000510e:	4705                	li	a4,1
    80005110:	04f77563          	bgeu	a4,a5,8000515a <fileclose+0xaa>
    80005114:	7902                	ld	s2,32(sp)
    80005116:	69e2                	ld	s3,24(sp)
    80005118:	6a42                	ld	s4,16(sp)
    8000511a:	6aa2                	ld	s5,8(sp)
    8000511c:	a00d                	j	8000513e <fileclose+0x8e>
    8000511e:	f04a                	sd	s2,32(sp)
    80005120:	ec4e                	sd	s3,24(sp)
    80005122:	e852                	sd	s4,16(sp)
    80005124:	e456                	sd	s5,8(sp)
    panic("fileclose");
    80005126:	00004517          	auipc	a0,0x4
    8000512a:	1ea50513          	addi	a0,a0,490 # 80009310 <etext+0x1310>
    8000512e:	919fb0ef          	jal	80000a46 <panic>
    release(&ftable.lock);
    80005132:	00011517          	auipc	a0,0x11
    80005136:	dee50513          	addi	a0,a0,-530 # 80015f20 <ftable>
    8000513a:	96cfc0ef          	jal	800012a6 <release>
    begin_op();
    iput(ff.ip);
    end_op();
  }
}
    8000513e:	70e2                	ld	ra,56(sp)
    80005140:	7442                	ld	s0,48(sp)
    80005142:	74a2                	ld	s1,40(sp)
    80005144:	6121                	addi	sp,sp,64
    80005146:	8082                	ret
      pipeclose(ff.pipe, ff.writable);}
    80005148:	85d2                	mv	a1,s4
    8000514a:	8556                	mv	a0,s5
    8000514c:	34a000ef          	jal	80005496 <pipeclose>
  if (ff.type == FD_INODE || ff.type == FD_DEVICE) {
    80005150:	7902                	ld	s2,32(sp)
    80005152:	69e2                	ld	s3,24(sp)
    80005154:	6a42                	ld	s4,16(sp)
    80005156:	6aa2                	ld	s5,8(sp)
    80005158:	b7dd                	j	8000513e <fileclose+0x8e>
    begin_op();
    8000515a:	aa3ff0ef          	jal	80004bfc <begin_op>
    iput(ff.ip);
    8000515e:	854e                	mv	a0,s3
    80005160:	9eeff0ef          	jal	8000434e <iput>
    end_op();
    80005164:	b09ff0ef          	jal	80004c6c <end_op>
    80005168:	7902                	ld	s2,32(sp)
    8000516a:	69e2                	ld	s3,24(sp)
    8000516c:	6a42                	ld	s4,16(sp)
    8000516e:	6aa2                	ld	s5,8(sp)
    80005170:	b7f9                	j	8000513e <fileclose+0x8e>

0000000080005172 <filestat>:

// Get metadata about file f.
// addr is a user virtual address, pointing to a struct stat.
int filestat(struct file *f, uint64 addr) {
    80005172:	715d                	addi	sp,sp,-80
    80005174:	e486                	sd	ra,72(sp)
    80005176:	e0a2                	sd	s0,64(sp)
    80005178:	fc26                	sd	s1,56(sp)
    8000517a:	f052                	sd	s4,32(sp)
    8000517c:	0880                	addi	s0,sp,80
    8000517e:	84aa                	mv	s1,a0
    80005180:	8a2e                	mv	s4,a1
  struct proc *p = myproc();
    80005182:	edcfd0ef          	jal	8000285e <myproc>
  struct stat st;

  if (f->type == FD_INODE || f->type == FD_DEVICE) {
    80005186:	409c                	lw	a5,0(s1)
    80005188:	37f9                	addiw	a5,a5,-2
    8000518a:	4705                	li	a4,1
    8000518c:	04f76263          	bltu	a4,a5,800051d0 <filestat+0x5e>
    80005190:	f84a                	sd	s2,48(sp)
    80005192:	f44e                	sd	s3,40(sp)
    80005194:	89aa                	mv	s3,a0
    ilock(f->ip);
    80005196:	6c88                	ld	a0,24(s1)
    80005198:	834ff0ef          	jal	800041cc <ilock>
    stati(f->ip, &st);
    8000519c:	fb840913          	addi	s2,s0,-72
    800051a0:	85ca                	mv	a1,s2
    800051a2:	6c88                	ld	a0,24(s1)
    800051a4:	b8cff0ef          	jal	80004530 <stati>
    iunlock(f->ip);
    800051a8:	6c88                	ld	a0,24(s1)
    800051aa:	8d0ff0ef          	jal	8000427a <iunlock>
    if (copyout(p->pagetable, addr, (char *)&st, sizeof(st)) < 0)
    800051ae:	46e1                	li	a3,24
    800051b0:	864a                	mv	a2,s2
    800051b2:	85d2                	mv	a1,s4
    800051b4:	0509b503          	ld	a0,80(s3)
    800051b8:	b5afd0ef          	jal	80002512 <copyout>
    800051bc:	41f5551b          	sraiw	a0,a0,0x1f
    800051c0:	7942                	ld	s2,48(sp)
    800051c2:	79a2                	ld	s3,40(sp)
      return -1;
    return 0;
  }
  return -1;
}
    800051c4:	60a6                	ld	ra,72(sp)
    800051c6:	6406                	ld	s0,64(sp)
    800051c8:	74e2                	ld	s1,56(sp)
    800051ca:	7a02                	ld	s4,32(sp)
    800051cc:	6161                	addi	sp,sp,80
    800051ce:	8082                	ret
  return -1;
    800051d0:	557d                	li	a0,-1
    800051d2:	bfcd                	j	800051c4 <filestat+0x52>

00000000800051d4 <fileread>:

// Read from file f.
// addr is a user virtual address.
int fileread(struct file *f, uint64 addr, int n) {
    800051d4:	7179                	addi	sp,sp,-48
    800051d6:	f406                	sd	ra,40(sp)
    800051d8:	f022                	sd	s0,32(sp)
    800051da:	e84a                	sd	s2,16(sp)
    800051dc:	1800                	addi	s0,sp,48
  int r = 0;

  if (f->readable == 0)
    800051de:	00854783          	lbu	a5,8(a0)
    800051e2:	cfd1                	beqz	a5,8000527e <fileread+0xaa>
    800051e4:	ec26                	sd	s1,24(sp)
    800051e6:	e44e                	sd	s3,8(sp)
    800051e8:	84aa                	mv	s1,a0
    800051ea:	892e                	mv	s2,a1
    800051ec:	89b2                	mv	s3,a2
    return -1;

    if(f->type == FD_PIPE){
    800051ee:	4118                	lw	a4,0(a0)
    800051f0:	4785                	li	a5,1
    800051f2:	04f70463          	beq	a4,a5,8000523a <fileread+0x66>
      r = piperead(f->pipe, addr, n);}
  if (f->type == FD_DEVICE) {
    800051f6:	409c                	lw	a5,0(s1)
    800051f8:	470d                	li	a4,3
    800051fa:	04e78463          	beq	a5,a4,80005242 <fileread+0x6e>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
      return -1;
    r = devsw[f->major].read(1, addr, n);
  } else if (f->type == FD_INODE) {
    800051fe:	4709                	li	a4,2
    80005200:	06e79963          	bne	a5,a4,80005272 <fileread+0x9e>
    ilock(f->ip);
    80005204:	6c88                	ld	a0,24(s1)
    80005206:	fc7fe0ef          	jal	800041cc <ilock>
    if ((r = readi(f->ip, 1, addr, f->off, n)) > 0)
    8000520a:	874e                	mv	a4,s3
    8000520c:	5094                	lw	a3,32(s1)
    8000520e:	864a                	mv	a2,s2
    80005210:	4585                	li	a1,1
    80005212:	6c88                	ld	a0,24(s1)
    80005214:	b4aff0ef          	jal	8000455e <readi>
    80005218:	892a                	mv	s2,a0
    8000521a:	00a05563          	blez	a0,80005224 <fileread+0x50>
      f->off += r;
    8000521e:	509c                	lw	a5,32(s1)
    80005220:	9fa9                	addw	a5,a5,a0
    80005222:	d09c                	sw	a5,32(s1)
    iunlock(f->ip);
    80005224:	6c88                	ld	a0,24(s1)
    80005226:	854ff0ef          	jal	8000427a <iunlock>
    8000522a:	64e2                	ld	s1,24(sp)
    8000522c:	69a2                	ld	s3,8(sp)
  } else {
    panic("fileread");
  }

  return r;
}
    8000522e:	854a                	mv	a0,s2
    80005230:	70a2                	ld	ra,40(sp)
    80005232:	7402                	ld	s0,32(sp)
    80005234:	6942                	ld	s2,16(sp)
    80005236:	6145                	addi	sp,sp,48
    80005238:	8082                	ret
      r = piperead(f->pipe, addr, n);}
    8000523a:	6908                	ld	a0,16(a0)
    8000523c:	3b0000ef          	jal	800055ec <piperead>
    80005240:	bf5d                	j	800051f6 <fileread+0x22>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    80005242:	02449783          	lh	a5,36(s1)
    80005246:	03079693          	slli	a3,a5,0x30
    8000524a:	92c1                	srli	a3,a3,0x30
    8000524c:	4725                	li	a4,9
    8000524e:	02d76a63          	bltu	a4,a3,80005282 <fileread+0xae>
    80005252:	0792                	slli	a5,a5,0x4
    80005254:	00011717          	auipc	a4,0x11
    80005258:	c2c70713          	addi	a4,a4,-980 # 80015e80 <devsw>
    8000525c:	97ba                	add	a5,a5,a4
    8000525e:	639c                	ld	a5,0(a5)
    80005260:	c78d                	beqz	a5,8000528a <fileread+0xb6>
    r = devsw[f->major].read(1, addr, n);
    80005262:	864e                	mv	a2,s3
    80005264:	85ca                	mv	a1,s2
    80005266:	4505                	li	a0,1
    80005268:	9782                	jalr	a5
    8000526a:	892a                	mv	s2,a0
    8000526c:	64e2                	ld	s1,24(sp)
    8000526e:	69a2                	ld	s3,8(sp)
    80005270:	bf7d                	j	8000522e <fileread+0x5a>
    panic("fileread");
    80005272:	00004517          	auipc	a0,0x4
    80005276:	0ae50513          	addi	a0,a0,174 # 80009320 <etext+0x1320>
    8000527a:	fccfb0ef          	jal	80000a46 <panic>
    return -1;
    8000527e:	597d                	li	s2,-1
    80005280:	b77d                	j	8000522e <fileread+0x5a>
      return -1;
    80005282:	597d                	li	s2,-1
    80005284:	64e2                	ld	s1,24(sp)
    80005286:	69a2                	ld	s3,8(sp)
    80005288:	b75d                	j	8000522e <fileread+0x5a>
    8000528a:	597d                	li	s2,-1
    8000528c:	64e2                	ld	s1,24(sp)
    8000528e:	69a2                	ld	s3,8(sp)
    80005290:	bf79                	j	8000522e <fileread+0x5a>

0000000080005292 <filewrite>:
// Write to file f.
// addr is a user virtual address.
int filewrite(struct file *f, uint64 addr, int n) {
  int r, ret = 0;

  if (f->writable == 0)
    80005292:	00954783          	lbu	a5,9(a0)
    80005296:	12078363          	beqz	a5,800053bc <filewrite+0x12a>
int filewrite(struct file *f, uint64 addr, int n) {
    8000529a:	711d                	addi	sp,sp,-96
    8000529c:	ec86                	sd	ra,88(sp)
    8000529e:	e8a2                	sd	s0,80(sp)
    800052a0:	e0ca                	sd	s2,64(sp)
    800052a2:	f456                	sd	s5,40(sp)
    800052a4:	f05a                	sd	s6,32(sp)
    800052a6:	1080                	addi	s0,sp,96
    800052a8:	892a                	mv	s2,a0
    800052aa:	8b2e                	mv	s6,a1
    800052ac:	8ab2                	mv	s5,a2
    return -1;

     if(f->type == FD_PIPE){
    800052ae:	4118                	lw	a4,0(a0)
    800052b0:	4785                	li	a5,1
    800052b2:	02f70c63          	beq	a4,a5,800052ea <filewrite+0x58>
       ret = pipewrite(f->pipe, addr, n);}
  if (f->type == FD_DEVICE) {
    800052b6:	00092783          	lw	a5,0(s2)
    800052ba:	470d                	li	a4,3
    800052bc:	02e78b63          	beq	a5,a4,800052f2 <filewrite+0x60>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if (f->type == FD_INODE) {
    800052c0:	4709                	li	a4,2
    800052c2:	0ee79163          	bne	a5,a4,800053a4 <filewrite+0x112>
    800052c6:	f852                	sd	s4,48(sp)
    // the maximum log transaction size, including
    // i-node, indirect block, allocation blocks,
    // and 2 blocks of slop for non-aligned writes.
    int max = ((MAXOPBLOCKS - 1 - 1 - 2) / 2) * BSIZE;
    int i = 0;
    while (i < n) {
    800052c8:	0b505c63          	blez	s5,80005380 <filewrite+0xee>
    800052cc:	e4a6                	sd	s1,72(sp)
    800052ce:	fc4e                	sd	s3,56(sp)
    800052d0:	ec5e                	sd	s7,24(sp)
    800052d2:	e862                	sd	s8,16(sp)
    800052d4:	e466                	sd	s9,8(sp)
    int i = 0;
    800052d6:	4a01                	li	s4,0
      int n1 = n - i;
      if (n1 > max)
    800052d8:	6b85                	lui	s7,0x1
    800052da:	c00b8b93          	addi	s7,s7,-1024 # c00 <_entry-0x7ffff400>
    800052de:	6785                	lui	a5,0x1
    800052e0:	c007879b          	addiw	a5,a5,-1024 # c00 <_entry-0x7ffff400>
    800052e4:	8cbe                	mv	s9,a5
        n1 = max;

      begin_op();
      ilock(f->ip);
      if ((r = writei(f->ip, 1, addr + i, f->off, n1)) > 0)
    800052e6:	4c05                	li	s8,1
    800052e8:	a8bd                	j	80005366 <filewrite+0xd4>
       ret = pipewrite(f->pipe, addr, n);}
    800052ea:	6908                	ld	a0,16(a0)
    800052ec:	208000ef          	jal	800054f4 <pipewrite>
    800052f0:	b7d9                	j	800052b6 <filewrite+0x24>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    800052f2:	02491783          	lh	a5,36(s2)
    800052f6:	03079693          	slli	a3,a5,0x30
    800052fa:	92c1                	srli	a3,a3,0x30
    800052fc:	4725                	li	a4,9
    800052fe:	0cd76163          	bltu	a4,a3,800053c0 <filewrite+0x12e>
    80005302:	0792                	slli	a5,a5,0x4
    80005304:	00011717          	auipc	a4,0x11
    80005308:	b7c70713          	addi	a4,a4,-1156 # 80015e80 <devsw>
    8000530c:	97ba                	add	a5,a5,a4
    8000530e:	679c                	ld	a5,8(a5)
    80005310:	cbd5                	beqz	a5,800053c4 <filewrite+0x132>
    ret = devsw[f->major].write(1, addr, n);
    80005312:	8656                	mv	a2,s5
    80005314:	85da                	mv	a1,s6
    80005316:	4505                	li	a0,1
    80005318:	9782                	jalr	a5
    8000531a:	a8b5                	j	80005396 <filewrite+0x104>
      if (n1 > max)
    8000531c:	2981                	sext.w	s3,s3
      begin_op();
    8000531e:	8dfff0ef          	jal	80004bfc <begin_op>
      ilock(f->ip);
    80005322:	01893503          	ld	a0,24(s2)
    80005326:	ea7fe0ef          	jal	800041cc <ilock>
      if ((r = writei(f->ip, 1, addr + i, f->off, n1)) > 0)
    8000532a:	874e                	mv	a4,s3
    8000532c:	02092683          	lw	a3,32(s2)
    80005330:	016a0633          	add	a2,s4,s6
    80005334:	85e2                	mv	a1,s8
    80005336:	01893503          	ld	a0,24(s2)
    8000533a:	b16ff0ef          	jal	80004650 <writei>
    8000533e:	84aa                	mv	s1,a0
    80005340:	00a05763          	blez	a0,8000534e <filewrite+0xbc>
        f->off += r;
    80005344:	02092783          	lw	a5,32(s2)
    80005348:	9fa9                	addw	a5,a5,a0
    8000534a:	02f92023          	sw	a5,32(s2)
      iunlock(f->ip);
    8000534e:	01893503          	ld	a0,24(s2)
    80005352:	f29fe0ef          	jal	8000427a <iunlock>
      end_op();
    80005356:	917ff0ef          	jal	80004c6c <end_op>

      if (r != n1) {
    8000535a:	02999563          	bne	s3,s1,80005384 <filewrite+0xf2>
        // error from writei
        break;
      }
      i += r;
    8000535e:	01448a3b          	addw	s4,s1,s4
    while (i < n) {
    80005362:	015a5963          	bge	s4,s5,80005374 <filewrite+0xe2>
      int n1 = n - i;
    80005366:	414a87bb          	subw	a5,s5,s4
    8000536a:	89be                	mv	s3,a5
      if (n1 > max)
    8000536c:	fafbd8e3          	bge	s7,a5,8000531c <filewrite+0x8a>
    80005370:	89e6                	mv	s3,s9
    80005372:	b76d                	j	8000531c <filewrite+0x8a>
    80005374:	64a6                	ld	s1,72(sp)
    80005376:	79e2                	ld	s3,56(sp)
    80005378:	6be2                	ld	s7,24(sp)
    8000537a:	6c42                	ld	s8,16(sp)
    8000537c:	6ca2                	ld	s9,8(sp)
    8000537e:	a801                	j	8000538e <filewrite+0xfc>
    int i = 0;
    80005380:	4a01                	li	s4,0
    80005382:	a031                	j	8000538e <filewrite+0xfc>
    80005384:	64a6                	ld	s1,72(sp)
    80005386:	79e2                	ld	s3,56(sp)
    80005388:	6be2                	ld	s7,24(sp)
    8000538a:	6c42                	ld	s8,16(sp)
    8000538c:	6ca2                	ld	s9,8(sp)
    }
    ret = (i == n ? n : -1);
    8000538e:	034a9d63          	bne	s5,s4,800053c8 <filewrite+0x136>
    80005392:	8556                	mv	a0,s5
    80005394:	7a42                	ld	s4,48(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    80005396:	60e6                	ld	ra,88(sp)
    80005398:	6446                	ld	s0,80(sp)
    8000539a:	6906                	ld	s2,64(sp)
    8000539c:	7aa2                	ld	s5,40(sp)
    8000539e:	7b02                	ld	s6,32(sp)
    800053a0:	6125                	addi	sp,sp,96
    800053a2:	8082                	ret
    800053a4:	e4a6                	sd	s1,72(sp)
    800053a6:	fc4e                	sd	s3,56(sp)
    800053a8:	f852                	sd	s4,48(sp)
    800053aa:	ec5e                	sd	s7,24(sp)
    800053ac:	e862                	sd	s8,16(sp)
    800053ae:	e466                	sd	s9,8(sp)
    panic("filewrite");
    800053b0:	00004517          	auipc	a0,0x4
    800053b4:	f8050513          	addi	a0,a0,-128 # 80009330 <etext+0x1330>
    800053b8:	e8efb0ef          	jal	80000a46 <panic>
    return -1;
    800053bc:	557d                	li	a0,-1
}
    800053be:	8082                	ret
      return -1;
    800053c0:	557d                	li	a0,-1
    800053c2:	bfd1                	j	80005396 <filewrite+0x104>
    800053c4:	557d                	li	a0,-1
    800053c6:	bfc1                	j	80005396 <filewrite+0x104>
    ret = (i == n ? n : -1);
    800053c8:	557d                	li	a0,-1
    800053ca:	7a42                	ld	s4,48(sp)
    800053cc:	b7e9                	j	80005396 <filewrite+0x104>

00000000800053ce <pipealloc>:
  int writeopen;  // write fd is still open
};

int
pipealloc(struct file **f0, struct file **f1)
{
    800053ce:	7179                	addi	sp,sp,-48
    800053d0:	f406                	sd	ra,40(sp)
    800053d2:	f022                	sd	s0,32(sp)
    800053d4:	ec26                	sd	s1,24(sp)
    800053d6:	e052                	sd	s4,0(sp)
    800053d8:	1800                	addi	s0,sp,48
    800053da:	84aa                	mv	s1,a0
    800053dc:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    800053de:	0005b023          	sd	zero,0(a1)
    800053e2:	00053023          	sd	zero,0(a0)
  if((*f0 = filealloc()) == 0 || (*f1 = filealloc()) == 0)
    800053e6:	c27ff0ef          	jal	8000500c <filealloc>
    800053ea:	e088                	sd	a0,0(s1)
    800053ec:	c549                	beqz	a0,80005476 <pipealloc+0xa8>
    800053ee:	c1fff0ef          	jal	8000500c <filealloc>
    800053f2:	00aa3023          	sd	a0,0(s4)
    800053f6:	cd25                	beqz	a0,8000546e <pipealloc+0xa0>
    800053f8:	e84a                	sd	s2,16(sp)
    goto bad;
  if((pi = (struct pipe*)kalloc()) == 0)
    800053fa:	d5bfb0ef          	jal	80001154 <kalloc>
    800053fe:	892a                	mv	s2,a0
    80005400:	c12d                	beqz	a0,80005462 <pipealloc+0x94>
    80005402:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80005404:	4985                	li	s3,1
    80005406:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    8000540a:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    8000540e:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80005412:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80005416:	00004597          	auipc	a1,0x4
    8000541a:	f2a58593          	addi	a1,a1,-214 # 80009340 <etext+0x1340>
    8000541e:	dfffb0ef          	jal	8000121c <initlock>
  (*f0)->type = FD_PIPE;
    80005422:	609c                	ld	a5,0(s1)
    80005424:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80005428:	609c                	ld	a5,0(s1)
    8000542a:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    8000542e:	609c                	ld	a5,0(s1)
    80005430:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80005434:	609c                	ld	a5,0(s1)
    80005436:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    8000543a:	000a3783          	ld	a5,0(s4)
    8000543e:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    80005442:	000a3783          	ld	a5,0(s4)
    80005446:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    8000544a:	000a3783          	ld	a5,0(s4)
    8000544e:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    80005452:	000a3783          	ld	a5,0(s4)
    80005456:	0127b823          	sd	s2,16(a5)
  return 0;
    8000545a:	4501                	li	a0,0
    8000545c:	6942                	ld	s2,16(sp)
    8000545e:	69a2                	ld	s3,8(sp)
    80005460:	a01d                	j	80005486 <pipealloc+0xb8>

 bad:
  if(pi)
    kfree((char*)pi);
  if(*f0)
    80005462:	6088                	ld	a0,0(s1)
    80005464:	c119                	beqz	a0,8000546a <pipealloc+0x9c>
    80005466:	6942                	ld	s2,16(sp)
    80005468:	a029                	j	80005472 <pipealloc+0xa4>
    8000546a:	6942                	ld	s2,16(sp)
    8000546c:	a029                	j	80005476 <pipealloc+0xa8>
    8000546e:	6088                	ld	a0,0(s1)
    80005470:	c10d                	beqz	a0,80005492 <pipealloc+0xc4>
    fileclose(*f0);
    80005472:	c3fff0ef          	jal	800050b0 <fileclose>
  if(*f1)
    80005476:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    8000547a:	557d                	li	a0,-1
  if(*f1)
    8000547c:	c789                	beqz	a5,80005486 <pipealloc+0xb8>
    fileclose(*f1);
    8000547e:	853e                	mv	a0,a5
    80005480:	c31ff0ef          	jal	800050b0 <fileclose>
  return -1;
    80005484:	557d                	li	a0,-1
}
    80005486:	70a2                	ld	ra,40(sp)
    80005488:	7402                	ld	s0,32(sp)
    8000548a:	64e2                	ld	s1,24(sp)
    8000548c:	6a02                	ld	s4,0(sp)
    8000548e:	6145                	addi	sp,sp,48
    80005490:	8082                	ret
  return -1;
    80005492:	557d                	li	a0,-1
    80005494:	bfcd                	j	80005486 <pipealloc+0xb8>

0000000080005496 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    80005496:	1101                	addi	sp,sp,-32
    80005498:	ec06                	sd	ra,24(sp)
    8000549a:	e822                	sd	s0,16(sp)
    8000549c:	e426                	sd	s1,8(sp)
    8000549e:	e04a                	sd	s2,0(sp)
    800054a0:	1000                	addi	s0,sp,32
    800054a2:	84aa                	mv	s1,a0
    800054a4:	892e                	mv	s2,a1
  acquire(&pi->lock);
    800054a6:	dbdfb0ef          	jal	80001262 <acquire>
  if(writable){
    800054aa:	02090763          	beqz	s2,800054d8 <pipeclose+0x42>
    pi->writeopen = 0;
    800054ae:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    800054b2:	21848513          	addi	a0,s1,536
    800054b6:	9a9fd0ef          	jal	80002e5e <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if(pi->readopen == 0 && pi->writeopen == 0){
    800054ba:	2204a783          	lw	a5,544(s1)
    800054be:	e781                	bnez	a5,800054c6 <pipeclose+0x30>
    800054c0:	2244a783          	lw	a5,548(s1)
    800054c4:	c38d                	beqz	a5,800054e6 <pipeclose+0x50>
    release(&pi->lock);
    kfree((char*)pi);
  } else
    release(&pi->lock);
    800054c6:	8526                	mv	a0,s1
    800054c8:	ddffb0ef          	jal	800012a6 <release>
}
    800054cc:	60e2                	ld	ra,24(sp)
    800054ce:	6442                	ld	s0,16(sp)
    800054d0:	64a2                	ld	s1,8(sp)
    800054d2:	6902                	ld	s2,0(sp)
    800054d4:	6105                	addi	sp,sp,32
    800054d6:	8082                	ret
    pi->readopen = 0;
    800054d8:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    800054dc:	21c48513          	addi	a0,s1,540
    800054e0:	97ffd0ef          	jal	80002e5e <wakeup>
    800054e4:	bfd9                	j	800054ba <pipeclose+0x24>
    release(&pi->lock);
    800054e6:	8526                	mv	a0,s1
    800054e8:	dbffb0ef          	jal	800012a6 <release>
    kfree((char*)pi);
    800054ec:	8526                	mv	a0,s1
    800054ee:	b0ffb0ef          	jal	80000ffc <kfree>
    800054f2:	bfe9                	j	800054cc <pipeclose+0x36>

00000000800054f4 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    800054f4:	7159                	addi	sp,sp,-112
    800054f6:	f486                	sd	ra,104(sp)
    800054f8:	f0a2                	sd	s0,96(sp)
    800054fa:	eca6                	sd	s1,88(sp)
    800054fc:	e8ca                	sd	s2,80(sp)
    800054fe:	e4ce                	sd	s3,72(sp)
    80005500:	e0d2                	sd	s4,64(sp)
    80005502:	fc56                	sd	s5,56(sp)
    80005504:	1880                	addi	s0,sp,112
    80005506:	84aa                	mv	s1,a0
    80005508:	8aae                	mv	s5,a1
    8000550a:	8a32                	mv	s4,a2
  int i = 0;
  struct proc *pr = myproc();
    8000550c:	b52fd0ef          	jal	8000285e <myproc>
    80005510:	89aa                	mv	s3,a0

  acquire(&pi->lock);
    80005512:	8526                	mv	a0,s1
    80005514:	d4ffb0ef          	jal	80001262 <acquire>
  while(i < n){
    80005518:	0d405263          	blez	s4,800055dc <pipewrite+0xe8>
    8000551c:	f85a                	sd	s6,48(sp)
    8000551e:	f45e                	sd	s7,40(sp)
    80005520:	f062                	sd	s8,32(sp)
    80005522:	ec66                	sd	s9,24(sp)
    80005524:	e86a                	sd	s10,16(sp)
  int i = 0;
    80005526:	4901                	li	s2,0
    if(pi->nwrite == pi->nread + PIPESIZE){ //DOC: pipewrite-full
      wakeup(&pi->nread);
      sleep(&pi->nwrite, &pi->lock);
    } else {
      char ch;
      if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    80005528:	f9f40c13          	addi	s8,s0,-97
    8000552c:	4b85                	li	s7,1
    8000552e:	5b7d                	li	s6,-1
      wakeup(&pi->nread);
    80005530:	21848d13          	addi	s10,s1,536
      sleep(&pi->nwrite, &pi->lock);
    80005534:	21c48c93          	addi	s9,s1,540
    80005538:	a82d                	j	80005572 <pipewrite+0x7e>
      release(&pi->lock);
    8000553a:	8526                	mv	a0,s1
    8000553c:	d6bfb0ef          	jal	800012a6 <release>
      return -1;
    80005540:	597d                	li	s2,-1
    80005542:	7b42                	ld	s6,48(sp)
    80005544:	7ba2                	ld	s7,40(sp)
    80005546:	7c02                	ld	s8,32(sp)
    80005548:	6ce2                	ld	s9,24(sp)
    8000554a:	6d42                	ld	s10,16(sp)
  }
  wakeup(&pi->nread);
  release(&pi->lock);

  return i;
}
    8000554c:	854a                	mv	a0,s2
    8000554e:	70a6                	ld	ra,104(sp)
    80005550:	7406                	ld	s0,96(sp)
    80005552:	64e6                	ld	s1,88(sp)
    80005554:	6946                	ld	s2,80(sp)
    80005556:	69a6                	ld	s3,72(sp)
    80005558:	6a06                	ld	s4,64(sp)
    8000555a:	7ae2                	ld	s5,56(sp)
    8000555c:	6165                	addi	sp,sp,112
    8000555e:	8082                	ret
      wakeup(&pi->nread);
    80005560:	856a                	mv	a0,s10
    80005562:	8fdfd0ef          	jal	80002e5e <wakeup>
      sleep(&pi->nwrite, &pi->lock);
    80005566:	85a6                	mv	a1,s1
    80005568:	8566                	mv	a0,s9
    8000556a:	8a9fd0ef          	jal	80002e12 <sleep>
  while(i < n){
    8000556e:	05495a63          	bge	s2,s4,800055c2 <pipewrite+0xce>
    if(pi->readopen == 0 || killed(pr)){
    80005572:	2204a783          	lw	a5,544(s1)
    80005576:	d3f1                	beqz	a5,8000553a <pipewrite+0x46>
    80005578:	854e                	mv	a0,s3
    8000557a:	86ffd0ef          	jal	80002de8 <killed>
    8000557e:	fd55                	bnez	a0,8000553a <pipewrite+0x46>
    if(pi->nwrite == pi->nread + PIPESIZE){ //DOC: pipewrite-full
    80005580:	2184a783          	lw	a5,536(s1)
    80005584:	21c4a703          	lw	a4,540(s1)
    80005588:	2007879b          	addiw	a5,a5,512
    8000558c:	fcf70ae3          	beq	a4,a5,80005560 <pipewrite+0x6c>
      if(copyin(pr->pagetable, &ch, addr + i, 1) == -1)
    80005590:	86de                	mv	a3,s7
    80005592:	01590633          	add	a2,s2,s5
    80005596:	85e2                	mv	a1,s8
    80005598:	0509b503          	ld	a0,80(s3)
    8000559c:	834fd0ef          	jal	800025d0 <copyin>
    800055a0:	05650063          	beq	a0,s6,800055e0 <pipewrite+0xec>
      pi->data[pi->nwrite++ % PIPESIZE] = ch;
    800055a4:	21c4a783          	lw	a5,540(s1)
    800055a8:	0017871b          	addiw	a4,a5,1
    800055ac:	20e4ae23          	sw	a4,540(s1)
    800055b0:	1ff7f793          	andi	a5,a5,511
    800055b4:	97a6                	add	a5,a5,s1
    800055b6:	f9f44703          	lbu	a4,-97(s0)
    800055ba:	00e78c23          	sb	a4,24(a5)
      i++;
    800055be:	2905                	addiw	s2,s2,1
    800055c0:	b77d                	j	8000556e <pipewrite+0x7a>
    800055c2:	7b42                	ld	s6,48(sp)
    800055c4:	7ba2                	ld	s7,40(sp)
    800055c6:	7c02                	ld	s8,32(sp)
    800055c8:	6ce2                	ld	s9,24(sp)
    800055ca:	6d42                	ld	s10,16(sp)
  wakeup(&pi->nread);
    800055cc:	21848513          	addi	a0,s1,536
    800055d0:	88ffd0ef          	jal	80002e5e <wakeup>
  release(&pi->lock);
    800055d4:	8526                	mv	a0,s1
    800055d6:	cd1fb0ef          	jal	800012a6 <release>
  return i;
    800055da:	bf8d                	j	8000554c <pipewrite+0x58>
  int i = 0;
    800055dc:	4901                	li	s2,0
    800055de:	b7fd                	j	800055cc <pipewrite+0xd8>
    800055e0:	7b42                	ld	s6,48(sp)
    800055e2:	7ba2                	ld	s7,40(sp)
    800055e4:	7c02                	ld	s8,32(sp)
    800055e6:	6ce2                	ld	s9,24(sp)
    800055e8:	6d42                	ld	s10,16(sp)
    800055ea:	b7cd                	j	800055cc <pipewrite+0xd8>

00000000800055ec <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    800055ec:	711d                	addi	sp,sp,-96
    800055ee:	ec86                	sd	ra,88(sp)
    800055f0:	e8a2                	sd	s0,80(sp)
    800055f2:	e4a6                	sd	s1,72(sp)
    800055f4:	e0ca                	sd	s2,64(sp)
    800055f6:	fc4e                	sd	s3,56(sp)
    800055f8:	f852                	sd	s4,48(sp)
    800055fa:	f456                	sd	s5,40(sp)
    800055fc:	1080                	addi	s0,sp,96
    800055fe:	84aa                	mv	s1,a0
    80005600:	892e                	mv	s2,a1
    80005602:	8ab2                	mv	s5,a2
  int i;
  struct proc *pr = myproc();
    80005604:	a5afd0ef          	jal	8000285e <myproc>
    80005608:	8a2a                	mv	s4,a0
  char ch;

  acquire(&pi->lock);
    8000560a:	8526                	mv	a0,s1
    8000560c:	c57fb0ef          	jal	80001262 <acquire>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80005610:	2184a703          	lw	a4,536(s1)
    80005614:	21c4a783          	lw	a5,540(s1)
    if(killed(pr)){
      release(&pi->lock);
      return -1;
    }
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    80005618:	21848993          	addi	s3,s1,536
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    8000561c:	02f71763          	bne	a4,a5,8000564a <piperead+0x5e>
    80005620:	2244a783          	lw	a5,548(s1)
    80005624:	cf85                	beqz	a5,8000565c <piperead+0x70>
    if(killed(pr)){
    80005626:	8552                	mv	a0,s4
    80005628:	fc0fd0ef          	jal	80002de8 <killed>
    8000562c:	e11d                	bnez	a0,80005652 <piperead+0x66>
    sleep(&pi->nread, &pi->lock); //DOC: piperead-sleep
    8000562e:	85a6                	mv	a1,s1
    80005630:	854e                	mv	a0,s3
    80005632:	fe0fd0ef          	jal	80002e12 <sleep>
  while(pi->nread == pi->nwrite && pi->writeopen){  //DOC: pipe-empty
    80005636:	2184a703          	lw	a4,536(s1)
    8000563a:	21c4a783          	lw	a5,540(s1)
    8000563e:	fef701e3          	beq	a4,a5,80005620 <piperead+0x34>
    80005642:	f05a                	sd	s6,32(sp)
    80005644:	ec5e                	sd	s7,24(sp)
    80005646:	e862                	sd	s8,16(sp)
    80005648:	a829                	j	80005662 <piperead+0x76>
    8000564a:	f05a                	sd	s6,32(sp)
    8000564c:	ec5e                	sd	s7,24(sp)
    8000564e:	e862                	sd	s8,16(sp)
    80005650:	a809                	j	80005662 <piperead+0x76>
      release(&pi->lock);
    80005652:	8526                	mv	a0,s1
    80005654:	c53fb0ef          	jal	800012a6 <release>
      return -1;
    80005658:	59fd                	li	s3,-1
    8000565a:	a09d                	j	800056c0 <piperead+0xd4>
    8000565c:	f05a                	sd	s6,32(sp)
    8000565e:	ec5e                	sd	s7,24(sp)
    80005660:	e862                	sd	s8,16(sp)
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    80005662:	4981                	li	s3,0
    if(pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread++ % PIPESIZE];
    if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    80005664:	faf40c13          	addi	s8,s0,-81
    80005668:	4b85                	li	s7,1
    8000566a:	5b7d                	li	s6,-1
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    8000566c:	05505063          	blez	s5,800056ac <piperead+0xc0>
    if(pi->nread == pi->nwrite)
    80005670:	2184a783          	lw	a5,536(s1)
    80005674:	21c4a703          	lw	a4,540(s1)
    80005678:	02f70a63          	beq	a4,a5,800056ac <piperead+0xc0>
    ch = pi->data[pi->nread++ % PIPESIZE];
    8000567c:	0017871b          	addiw	a4,a5,1
    80005680:	20e4ac23          	sw	a4,536(s1)
    80005684:	1ff7f793          	andi	a5,a5,511
    80005688:	97a6                	add	a5,a5,s1
    8000568a:	0187c783          	lbu	a5,24(a5)
    8000568e:	faf407a3          	sb	a5,-81(s0)
    if(copyout(pr->pagetable, addr + i, &ch, 1) == -1)
    80005692:	86de                	mv	a3,s7
    80005694:	8662                	mv	a2,s8
    80005696:	85ca                	mv	a1,s2
    80005698:	050a3503          	ld	a0,80(s4)
    8000569c:	e77fc0ef          	jal	80002512 <copyout>
    800056a0:	01650663          	beq	a0,s6,800056ac <piperead+0xc0>
  for(i = 0; i < n; i++){  //DOC: piperead-copy
    800056a4:	2985                	addiw	s3,s3,1
    800056a6:	0905                	addi	s2,s2,1
    800056a8:	fd3a94e3          	bne	s5,s3,80005670 <piperead+0x84>
      break;
  }
  wakeup(&pi->nwrite);  //DOC: piperead-wakeup
    800056ac:	21c48513          	addi	a0,s1,540
    800056b0:	faefd0ef          	jal	80002e5e <wakeup>
  release(&pi->lock);
    800056b4:	8526                	mv	a0,s1
    800056b6:	bf1fb0ef          	jal	800012a6 <release>
    800056ba:	7b02                	ld	s6,32(sp)
    800056bc:	6be2                	ld	s7,24(sp)
    800056be:	6c42                	ld	s8,16(sp)
  return i;
}
    800056c0:	854e                	mv	a0,s3
    800056c2:	60e6                	ld	ra,88(sp)
    800056c4:	6446                	ld	s0,80(sp)
    800056c6:	64a6                	ld	s1,72(sp)
    800056c8:	6906                	ld	s2,64(sp)
    800056ca:	79e2                	ld	s3,56(sp)
    800056cc:	7a42                	ld	s4,48(sp)
    800056ce:	7aa2                	ld	s5,40(sp)
    800056d0:	6125                	addi	sp,sp,96
    800056d2:	8082                	ret

00000000800056d4 <flags2perm>:

static int loadseg(pde_t *, uint64, struct inode *, uint, uint);

// map ELF permissions to PTE permission bits.
int flags2perm(int flags)
{
    800056d4:	1141                	addi	sp,sp,-16
    800056d6:	e406                	sd	ra,8(sp)
    800056d8:	e022                	sd	s0,0(sp)
    800056da:	0800                	addi	s0,sp,16
    800056dc:	87aa                	mv	a5,a0
    int perm = 0;
    if(flags & 0x1)
    800056de:	0035151b          	slliw	a0,a0,0x3
    800056e2:	8921                	andi	a0,a0,8
      perm = PTE_X;
    if(flags & 0x2)
    800056e4:	8b89                	andi	a5,a5,2
    800056e6:	c399                	beqz	a5,800056ec <flags2perm+0x18>
      perm |= PTE_W;
    800056e8:	00456513          	ori	a0,a0,4
    return perm;
}
    800056ec:	60a2                	ld	ra,8(sp)
    800056ee:	6402                	ld	s0,0(sp)
    800056f0:	0141                	addi	sp,sp,16
    800056f2:	8082                	ret

00000000800056f4 <kexec>:
//
// the implementation of the exec() system call
// 加载exe文件,分配用户进程使用的页表和栈
int
kexec(char *path, char **argv)
{
    800056f4:	de010113          	addi	sp,sp,-544
    800056f8:	20113c23          	sd	ra,536(sp)
    800056fc:	20813823          	sd	s0,528(sp)
    80005700:	20913423          	sd	s1,520(sp)
    80005704:	21213023          	sd	s2,512(sp)
    80005708:	1400                	addi	s0,sp,544
    8000570a:	892a                	mv	s2,a0
    8000570c:	dea43423          	sd	a0,-536(s0)
    80005710:	deb43c23          	sd	a1,-520(s0)
  printf("kexec called to execute %s\n",path);
    80005714:	85aa                	mv	a1,a0
    80005716:	00004517          	auipc	a0,0x4
    8000571a:	c3250513          	addi	a0,a0,-974 # 80009348 <etext+0x1348>
    8000571e:	ffffa0ef          	jal	8000071c <printf>
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
  struct elfhdr elf;
  struct inode *ip;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  struct proc *p = myproc();
    80005722:	93cfd0ef          	jal	8000285e <myproc>
    80005726:	84aa                	mv	s1,a0

  begin_op();
    80005728:	cd4ff0ef          	jal	80004bfc <begin_op>

  // Open the executable file.
  if((ip = namei(path)) == 0){
    8000572c:	854a                	mv	a0,s2
    8000572e:	accff0ef          	jal	800049fa <namei>
    80005732:	c135                	beqz	a0,80005796 <kexec+0xa2>
    80005734:	fbd2                	sd	s4,496(sp)
    80005736:	8a2a                	mv	s4,a0
   printf("debug: exec: namei failed for %s\n", path);
    end_op();
    return -1;
  }
  ilock(ip);
    80005738:	a95fe0ef          	jal	800041cc <ilock>
//  printf("debug: exec: namei succeeded, reading ELF header...\n");

  // Read the ELF header.
  if(readi(ip, 0, (uint64)&elf, 0, sizeof(elf)) != sizeof(elf))
    8000573c:	04000713          	li	a4,64
    80005740:	4681                	li	a3,0
    80005742:	e5040613          	addi	a2,s0,-432
    80005746:	4581                	li	a1,0
    80005748:	8552                	mv	a0,s4
    8000574a:	e15fe0ef          	jal	8000455e <readi>
    8000574e:	04000793          	li	a5,64
    80005752:	04f51e63          	bne	a0,a5,800057ae <kexec+0xba>
   printf("debug: exec: read elf header failed\n");
    goto bad;
  }

  // Is this really an ELF file?
  if(elf.magic != ELF_MAGIC)
    80005756:	e5042703          	lw	a4,-432(s0)
    8000575a:	464c47b7          	lui	a5,0x464c4
    8000575e:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39b3ba81>
    80005762:	04f70d63          	beq	a4,a5,800057bc <kexec+0xc8>
  {
   printf("debug: exec: not an elf file\n");
    80005766:	00004517          	auipc	a0,0x4
    8000576a:	c5250513          	addi	a0,a0,-942 # 800093b8 <etext+0x13b8>
    8000576e:	faffa0ef          	jal	8000071c <printf>

bad:
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(ip){
    iunlockput(ip);
    80005772:	8552                	mv	a0,s4
    80005774:	c65fe0ef          	jal	800043d8 <iunlockput>
    end_op();
    80005778:	cf4ff0ef          	jal	80004c6c <end_op>
  }
  return -1;
    8000577c:	557d                	li	a0,-1
    8000577e:	7a5e                	ld	s4,496(sp)
}
    80005780:	21813083          	ld	ra,536(sp)
    80005784:	21013403          	ld	s0,528(sp)
    80005788:	20813483          	ld	s1,520(sp)
    8000578c:	20013903          	ld	s2,512(sp)
    80005790:	22010113          	addi	sp,sp,544
    80005794:	8082                	ret
   printf("debug: exec: namei failed for %s\n", path);
    80005796:	de843583          	ld	a1,-536(s0)
    8000579a:	00004517          	auipc	a0,0x4
    8000579e:	bce50513          	addi	a0,a0,-1074 # 80009368 <etext+0x1368>
    800057a2:	f7bfa0ef          	jal	8000071c <printf>
    end_op();
    800057a6:	cc6ff0ef          	jal	80004c6c <end_op>
    return -1;
    800057aa:	557d                	li	a0,-1
    800057ac:	bfd1                	j	80005780 <kexec+0x8c>
   printf("debug: exec: read elf header failed\n");
    800057ae:	00004517          	auipc	a0,0x4
    800057b2:	be250513          	addi	a0,a0,-1054 # 80009390 <etext+0x1390>
    800057b6:	f67fa0ef          	jal	8000071c <printf>
  if(pagetable)
    800057ba:	bf65                	j	80005772 <kexec+0x7e>
    800057bc:	f3da                	sd	s6,480(sp)
  if((pagetable = proc_pagetable(p)) == 0)
    800057be:	8526                	mv	a0,s1
    800057c0:	96afd0ef          	jal	8000292a <proc_pagetable>
    800057c4:	8b2a                	mv	s6,a0
    800057c6:	c90d                	beqz	a0,800057f8 <kexec+0x104>
    800057c8:	ffce                	sd	s3,504(sp)
    800057ca:	f7d6                	sd	s5,488(sp)
    800057cc:	efde                	sd	s7,472(sp)
    800057ce:	ebe2                	sd	s8,464(sp)
    800057d0:	e7e6                	sd	s9,456(sp)
    800057d2:	e3ea                	sd	s10,448(sp)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    800057d4:	e8845783          	lhu	a5,-376(s0)
    800057d8:	22078663          	beqz	a5,80005a04 <kexec+0x310>
    800057dc:	ff6e                	sd	s11,440(sp)
    800057de:	e7042683          	lw	a3,-400(s0)
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
    800057e2:	4481                	li	s1,0
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    800057e4:	4d01                	li	s10,0
    if(readi(ip, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    800057e6:	03800d93          	li	s11,56
    if(ph.vaddr % PGSIZE != 0)
    800057ea:	6c85                	lui	s9,0x1
    800057ec:	fffc8793          	addi	a5,s9,-1 # fff <_entry-0x7ffff001>
    800057f0:	def43823          	sd	a5,-528(s0)

  for(i = 0; i < sz; i += PGSIZE){
    pa = walkaddr(pagetable, va + i);
    if(pa == 0)
      panic("loadseg: address should exist");
    if(sz - i < PGSIZE)
    800057f4:	6a85                	lui	s5,0x1
    800057f6:	a0d5                	j	800058da <kexec+0x1e6>
   printf("debug: exec: failed to get pagetable\n");
    800057f8:	00004517          	auipc	a0,0x4
    800057fc:	be050513          	addi	a0,a0,-1056 # 800093d8 <etext+0x13d8>
    80005800:	f1dfa0ef          	jal	8000071c <printf>
  if(ip){
    80005804:	7b1e                	ld	s6,480(sp)
    80005806:	b7b5                	j	80005772 <kexec+0x7e>
      printf("debug: exec: failed to read program header %d\n", i);
    80005808:	85ea                	mv	a1,s10
    8000580a:	00004517          	auipc	a0,0x4
    8000580e:	bf650513          	addi	a0,a0,-1034 # 80009400 <etext+0x1400>
    80005812:	f0bfa0ef          	jal	8000071c <printf>
      goto bad;
    80005816:	7dfa                	ld	s11,440(sp)
    proc_freepagetable(pagetable, sz);
    80005818:	85a6                	mv	a1,s1
    8000581a:	855a                	mv	a0,s6
    8000581c:	992fd0ef          	jal	800029ae <proc_freepagetable>
  if(ip){
    80005820:	2e0a1063          	bnez	s4,80005b00 <kexec+0x40c>
  return -1;
    80005824:	557d                	li	a0,-1
    80005826:	79fe                	ld	s3,504(sp)
    80005828:	7a5e                	ld	s4,496(sp)
    8000582a:	7abe                	ld	s5,488(sp)
    8000582c:	7b1e                	ld	s6,480(sp)
    8000582e:	6bfe                	ld	s7,472(sp)
    80005830:	6c5e                	ld	s8,464(sp)
    80005832:	6cbe                	ld	s9,456(sp)
    80005834:	6d1e                	ld	s10,448(sp)
    80005836:	b7a9                	j	80005780 <kexec+0x8c>
      printf("debug: exec: program segment size mismatch\n");
    80005838:	00004517          	auipc	a0,0x4
    8000583c:	bf850513          	addi	a0,a0,-1032 # 80009430 <etext+0x1430>
    80005840:	eddfa0ef          	jal	8000071c <printf>
      goto bad;
    80005844:	7dfa                	ld	s11,440(sp)
    80005846:	bfc9                	j	80005818 <kexec+0x124>
      printf("debug: exec: address overflow in segment %d\n", i);
    80005848:	85ea                	mv	a1,s10
    8000584a:	00004517          	auipc	a0,0x4
    8000584e:	c1650513          	addi	a0,a0,-1002 # 80009460 <etext+0x1460>
    80005852:	ecbfa0ef          	jal	8000071c <printf>
      goto bad;
    80005856:	7dfa                	ld	s11,440(sp)
    80005858:	b7c1                	j	80005818 <kexec+0x124>
      printf("debug: exec: unaligned segment address %p\n", ph.vaddr);
    8000585a:	00004517          	auipc	a0,0x4
    8000585e:	c3650513          	addi	a0,a0,-970 # 80009490 <etext+0x1490>
    80005862:	ebbfa0ef          	jal	8000071c <printf>
      goto bad;
    80005866:	7dfa                	ld	s11,440(sp)
    80005868:	bf45                	j	80005818 <kexec+0x124>
      printf("debug: exec: failed to allocate memory for segment %d\n", i);
    8000586a:	85ea                	mv	a1,s10
    8000586c:	00004517          	auipc	a0,0x4
    80005870:	c5450513          	addi	a0,a0,-940 # 800094c0 <etext+0x14c0>
    80005874:	ea9fa0ef          	jal	8000071c <printf>
      goto bad;
    80005878:	7dfa                	ld	s11,440(sp)
    8000587a:	bf79                	j	80005818 <kexec+0x124>
      panic("loadseg: address should exist");
    8000587c:	00004517          	auipc	a0,0x4
    80005880:	c7c50513          	addi	a0,a0,-900 # 800094f8 <etext+0x14f8>
    80005884:	9c2fb0ef          	jal	80000a46 <panic>
    if(sz - i < PGSIZE)
    80005888:	2901                	sext.w	s2,s2
      n = sz - i;
    else
      n = PGSIZE;
    if(readi(ip, 0, (uint64)pa, offset+i, n) != n)
    8000588a:	874a                	mv	a4,s2
    8000588c:	009b86bb          	addw	a3,s7,s1
    80005890:	4581                	li	a1,0
    80005892:	8552                	mv	a0,s4
    80005894:	ccbfe0ef          	jal	8000455e <readi>
    80005898:	26a91c63          	bne	s2,a0,80005b10 <kexec+0x41c>
  for(i = 0; i < sz; i += PGSIZE){
    8000589c:	009a84bb          	addw	s1,s5,s1
    800058a0:	0334f263          	bgeu	s1,s3,800058c4 <kexec+0x1d0>
    pa = walkaddr(pagetable, va + i);
    800058a4:	02049593          	slli	a1,s1,0x20
    800058a8:	9181                	srli	a1,a1,0x20
    800058aa:	95e2                	add	a1,a1,s8
    800058ac:	855a                	mv	a0,s6
    800058ae:	e36fc0ef          	jal	80001ee4 <walkaddr>
    800058b2:	862a                	mv	a2,a0
    if(pa == 0)
    800058b4:	d561                	beqz	a0,8000587c <kexec+0x188>
    if(sz - i < PGSIZE)
    800058b6:	409987bb          	subw	a5,s3,s1
    800058ba:	893e                	mv	s2,a5
    800058bc:	fcfcf6e3          	bgeu	s9,a5,80005888 <kexec+0x194>
    800058c0:	8956                	mv	s2,s5
    800058c2:	b7d9                	j	80005888 <kexec+0x194>
    sz = sz1;
    800058c4:	e0043483          	ld	s1,-512(s0)
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    800058c8:	2d05                	addiw	s10,s10,1
    800058ca:	e0843783          	ld	a5,-504(s0)
    800058ce:	0387869b          	addiw	a3,a5,56
    800058d2:	e8845783          	lhu	a5,-376(s0)
    800058d6:	06fd5b63          	bge	s10,a5,8000594c <kexec+0x258>
    if(readi(ip, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    800058da:	e0d43423          	sd	a3,-504(s0)
    800058de:	876e                	mv	a4,s11
    800058e0:	e1840613          	addi	a2,s0,-488
    800058e4:	4581                	li	a1,0
    800058e6:	8552                	mv	a0,s4
    800058e8:	c77fe0ef          	jal	8000455e <readi>
    800058ec:	f1b51ee3          	bne	a0,s11,80005808 <kexec+0x114>
    if(ph.type != ELF_PROG_LOAD)
    800058f0:	e1842783          	lw	a5,-488(s0)
    800058f4:	4705                	li	a4,1
    800058f6:	fce799e3          	bne	a5,a4,800058c8 <kexec+0x1d4>
    if(ph.memsz < ph.filesz)
    800058fa:	e4043903          	ld	s2,-448(s0)
    800058fe:	e3843783          	ld	a5,-456(s0)
    80005902:	f2f96be3          	bltu	s2,a5,80005838 <kexec+0x144>
    if(ph.vaddr + ph.memsz < ph.vaddr)
    80005906:	e2843583          	ld	a1,-472(s0)
    8000590a:	992e                	add	s2,s2,a1
    8000590c:	f2b96ee3          	bltu	s2,a1,80005848 <kexec+0x154>
    if(ph.vaddr % PGSIZE != 0)
    80005910:	df043783          	ld	a5,-528(s0)
    80005914:	8fed                	and	a5,a5,a1
    80005916:	f3b1                	bnez	a5,8000585a <kexec+0x166>
    if((sz1 = uvmalloc(pagetable, sz, ph.vaddr + ph.memsz, flags2perm(ph.flags))) == 0)
    80005918:	e1c42503          	lw	a0,-484(s0)
    8000591c:	db9ff0ef          	jal	800056d4 <flags2perm>
    80005920:	86aa                	mv	a3,a0
    80005922:	864a                	mv	a2,s2
    80005924:	85a6                	mv	a1,s1
    80005926:	855a                	mv	a0,s6
    80005928:	893fc0ef          	jal	800021ba <uvmalloc>
    8000592c:	e0a43023          	sd	a0,-512(s0)
    80005930:	dd0d                	beqz	a0,8000586a <kexec+0x176>
    if(loadseg(pagetable, ph.vaddr, ip, ph.off, ph.filesz) < 0)
    80005932:	e3842983          	lw	s3,-456(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80005936:	00098863          	beqz	s3,80005946 <kexec+0x252>
    if(loadseg(pagetable, ph.vaddr, ip, ph.off, ph.filesz) < 0)
    8000593a:	e2843c03          	ld	s8,-472(s0)
    8000593e:	e2042b83          	lw	s7,-480(s0)
  for(i = 0; i < sz; i += PGSIZE){
    80005942:	4481                	li	s1,0
    80005944:	b785                	j	800058a4 <kexec+0x1b0>
    sz = sz1;
    80005946:	e0043483          	ld	s1,-512(s0)
    8000594a:	bfbd                	j	800058c8 <kexec+0x1d4>
    8000594c:	7dfa                	ld	s11,440(sp)
  iunlockput(ip);
    8000594e:	8552                	mv	a0,s4
    80005950:	a89fe0ef          	jal	800043d8 <iunlockput>
  end_op();
    80005954:	b18ff0ef          	jal	80004c6c <end_op>
  p = myproc();
    80005958:	f07fc0ef          	jal	8000285e <myproc>
    8000595c:	8baa                	mv	s7,a0
  uint64 oldsz = p->sz;
    8000595e:	04853d03          	ld	s10,72(a0)
  sz = PGROUNDUP(sz);
    80005962:	6905                	lui	s2,0x1
    80005964:	197d                	addi	s2,s2,-1 # fff <_entry-0x7ffff001>
    80005966:	9926                	add	s2,s2,s1
    80005968:	77fd                	lui	a5,0xfffff
    8000596a:	00f97933          	and	s2,s2,a5
  if((sz1 = uvmalloc(pagetable, sz, sz + (USERSTACK+1)*PGSIZE, PTE_W)) == 0)
    8000596e:	4691                	li	a3,4
    80005970:	6615                	lui	a2,0x5
    80005972:	964a                	add	a2,a2,s2
    80005974:	85ca                	mv	a1,s2
    80005976:	855a                	mv	a0,s6
    80005978:	843fc0ef          	jal	800021ba <uvmalloc>
    8000597c:	84aa                	mv	s1,a0
    8000597e:	c549                	beqz	a0,80005a08 <kexec+0x314>
  uvmclear(pagetable, sz - (USERSTACK+1)*PGSIZE);
    80005980:	75ed                	lui	a1,0xffffb
    80005982:	95aa                	add	a1,a1,a0
    80005984:	855a                	mv	a0,s6
    80005986:	a07fc0ef          	jal	8000238c <uvmclear>
  stackbase = sp - USERSTACK*PGSIZE;
    8000598a:	7af1                	lui	s5,0xffffc
    8000598c:	9aa6                	add	s5,s5,s1
  for(argc = 0; argv[argc]; argc++) {
    8000598e:	df843783          	ld	a5,-520(s0)
    80005992:	6388                	ld	a0,0(a5)
  sp = sz;
    80005994:	89a6                	mv	s3,s1
  for(argc = 0; argv[argc]; argc++) {
    80005996:	4901                	li	s2,0
    ustack[argc] = sp;
    80005998:	e9040c13          	addi	s8,s0,-368
    if(argc >= MAXARG)
    8000599c:	02000c93          	li	s9,32
  for(argc = 0; argv[argc]; argc++) {
    800059a0:	cd51                	beqz	a0,80005a3c <kexec+0x348>
    sp -= strlen(argv[argc]) + 1;
    800059a2:	acbfb0ef          	jal	8000146c <strlen>
    800059a6:	0015079b          	addiw	a5,a0,1
    800059aa:	40f987b3          	sub	a5,s3,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    800059ae:	ff07f993          	andi	s3,a5,-16
    if(sp < stackbase)
    800059b2:	0759e463          	bltu	s3,s5,80005a1a <kexec+0x326>
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    800059b6:	df843783          	ld	a5,-520(s0)
    800059ba:	0007ba03          	ld	s4,0(a5) # fffffffffffff000 <__bss_end+0xffffffff7ffe7fe8>
    800059be:	8552                	mv	a0,s4
    800059c0:	aadfb0ef          	jal	8000146c <strlen>
    800059c4:	0015069b          	addiw	a3,a0,1
    800059c8:	8652                	mv	a2,s4
    800059ca:	85ce                	mv	a1,s3
    800059cc:	855a                	mv	a0,s6
    800059ce:	b45fc0ef          	jal	80002512 <copyout>
    800059d2:	04054c63          	bltz	a0,80005a2a <kexec+0x336>
    ustack[argc] = sp;
    800059d6:	00391793          	slli	a5,s2,0x3
    800059da:	97e2                	add	a5,a5,s8
    800059dc:	0137b023          	sd	s3,0(a5)
  for(argc = 0; argv[argc]; argc++) {
    800059e0:	0905                	addi	s2,s2,1
    800059e2:	df843783          	ld	a5,-520(s0)
    800059e6:	07a1                	addi	a5,a5,8
    800059e8:	def43c23          	sd	a5,-520(s0)
    800059ec:	6388                	ld	a0,0(a5)
    800059ee:	c539                	beqz	a0,80005a3c <kexec+0x348>
    if(argc >= MAXARG)
    800059f0:	fb9919e3          	bne	s2,s9,800059a2 <kexec+0x2ae>
      printf("debug: exec: too many arguments\n");
    800059f4:	00004517          	auipc	a0,0x4
    800059f8:	b5450513          	addi	a0,a0,-1196 # 80009548 <etext+0x1548>
    800059fc:	d21fa0ef          	jal	8000071c <printf>
  ip = 0;
    80005a00:	4a01                	li	s4,0
      goto bad;
    80005a02:	bd19                	j	80005818 <kexec+0x124>
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
    80005a04:	4481                	li	s1,0
    80005a06:	b7a1                	j	8000594e <kexec+0x25a>
    printf("debug: exec: failed to allocate user stack\n");
    80005a08:	00004517          	auipc	a0,0x4
    80005a0c:	b1050513          	addi	a0,a0,-1264 # 80009518 <etext+0x1518>
    80005a10:	d0dfa0ef          	jal	8000071c <printf>
  sz = PGROUNDUP(sz);
    80005a14:	84ca                	mv	s1,s2
  ip = 0;
    80005a16:	4a01                	li	s4,0
    goto bad;
    80005a18:	b501                	j	80005818 <kexec+0x124>
      printf("debug: exec: stack overflow\n");
    80005a1a:	00004517          	auipc	a0,0x4
    80005a1e:	b5650513          	addi	a0,a0,-1194 # 80009570 <etext+0x1570>
    80005a22:	cfbfa0ef          	jal	8000071c <printf>
  ip = 0;
    80005a26:	4a01                	li	s4,0
      goto bad;
    80005a28:	bbc5                	j	80005818 <kexec+0x124>
      printf("debug: exec: failed to copy argument %d\n", argc);
    80005a2a:	85ca                	mv	a1,s2
    80005a2c:	00004517          	auipc	a0,0x4
    80005a30:	b6450513          	addi	a0,a0,-1180 # 80009590 <etext+0x1590>
    80005a34:	ce9fa0ef          	jal	8000071c <printf>
  ip = 0;
    80005a38:	4a01                	li	s4,0
      goto bad;
    80005a3a:	bbf9                	j	80005818 <kexec+0x124>
  ustack[argc] = 0;
    80005a3c:	00391793          	slli	a5,s2,0x3
    80005a40:	f9078793          	addi	a5,a5,-112
    80005a44:	97a2                	add	a5,a5,s0
    80005a46:	f007b023          	sd	zero,-256(a5)
  sp -= (argc+1) * sizeof(uint64);
    80005a4a:	00391693          	slli	a3,s2,0x3
    80005a4e:	06a1                	addi	a3,a3,8
    80005a50:	40d989b3          	sub	s3,s3,a3
  sp -= sp % 16;
    80005a54:	ff09f993          	andi	s3,s3,-16
  if(sp < stackbase)
    80005a58:	0359e763          	bltu	s3,s5,80005a86 <kexec+0x392>
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
    80005a5c:	e9040613          	addi	a2,s0,-368
    80005a60:	85ce                	mv	a1,s3
    80005a62:	855a                	mv	a0,s6
    80005a64:	aaffc0ef          	jal	80002512 <copyout>
    80005a68:	02054763          	bltz	a0,80005a96 <kexec+0x3a2>
  p->trapframe->a1 = sp;
    80005a6c:	058bb783          	ld	a5,88(s7)
    80005a70:	0737bc23          	sd	s3,120(a5)
  for(last=s=path; *s; s++)
    80005a74:	de843783          	ld	a5,-536(s0)
    80005a78:	0007c703          	lbu	a4,0(a5)
    80005a7c:	cf15                	beqz	a4,80005ab8 <kexec+0x3c4>
    80005a7e:	0785                	addi	a5,a5,1
    if(*s == '/')
    80005a80:	02f00693          	li	a3,47
    80005a84:	a02d                	j	80005aae <kexec+0x3ba>
    printf("debug: exec: stack pointer overflow while pushing ustack\n");
    80005a86:	00004517          	auipc	a0,0x4
    80005a8a:	b3a50513          	addi	a0,a0,-1222 # 800095c0 <etext+0x15c0>
    80005a8e:	c8ffa0ef          	jal	8000071c <printf>
  ip = 0;
    80005a92:	4a01                	li	s4,0
    goto bad;
    80005a94:	b351                	j	80005818 <kexec+0x124>
    printf("debug: exec: failed to copy ustack\n");
    80005a96:	00004517          	auipc	a0,0x4
    80005a9a:	b6a50513          	addi	a0,a0,-1174 # 80009600 <etext+0x1600>
    80005a9e:	c7ffa0ef          	jal	8000071c <printf>
  ip = 0;
    80005aa2:	4a01                	li	s4,0
    goto bad;
    80005aa4:	bb95                	j	80005818 <kexec+0x124>
  for(last=s=path; *s; s++)
    80005aa6:	0785                	addi	a5,a5,1
    80005aa8:	fff7c703          	lbu	a4,-1(a5)
    80005aac:	c711                	beqz	a4,80005ab8 <kexec+0x3c4>
    if(*s == '/')
    80005aae:	fed71ce3          	bne	a4,a3,80005aa6 <kexec+0x3b2>
      last = s+1;
    80005ab2:	def43423          	sd	a5,-536(s0)
    80005ab6:	bfc5                	j	80005aa6 <kexec+0x3b2>
  safestrcpy(p->name, last, sizeof(p->name));
    80005ab8:	4641                	li	a2,16
    80005aba:	de843583          	ld	a1,-536(s0)
    80005abe:	158b8513          	addi	a0,s7,344
    80005ac2:	975fb0ef          	jal	80001436 <safestrcpy>
  oldpagetable = p->pagetable;
    80005ac6:	050bb503          	ld	a0,80(s7)
  p->pagetable = pagetable;
    80005aca:	056bb823          	sd	s6,80(s7)
  p->sz = sz;
    80005ace:	049bb423          	sd	s1,72(s7)
  p->trapframe->epc = elf.entry;  // initial program counter = ulib.c:start()
    80005ad2:	058bb783          	ld	a5,88(s7)
    80005ad6:	e6843703          	ld	a4,-408(s0)
    80005ada:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp; // initial stack pointer
    80005adc:	058bb783          	ld	a5,88(s7)
    80005ae0:	0337b823          	sd	s3,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    80005ae4:	85ea                	mv	a1,s10
    80005ae6:	ec9fc0ef          	jal	800029ae <proc_freepagetable>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80005aea:	0009051b          	sext.w	a0,s2
    80005aee:	79fe                	ld	s3,504(sp)
    80005af0:	7a5e                	ld	s4,496(sp)
    80005af2:	7abe                	ld	s5,488(sp)
    80005af4:	7b1e                	ld	s6,480(sp)
    80005af6:	6bfe                	ld	s7,472(sp)
    80005af8:	6c5e                	ld	s8,464(sp)
    80005afa:	6cbe                	ld	s9,456(sp)
    80005afc:	6d1e                	ld	s10,448(sp)
    80005afe:	b149                	j	80005780 <kexec+0x8c>
    80005b00:	79fe                	ld	s3,504(sp)
    80005b02:	7abe                	ld	s5,488(sp)
    80005b04:	7b1e                	ld	s6,480(sp)
    80005b06:	6bfe                	ld	s7,472(sp)
    80005b08:	6c5e                	ld	s8,464(sp)
    80005b0a:	6cbe                	ld	s9,456(sp)
    80005b0c:	6d1e                	ld	s10,448(sp)
    80005b0e:	b195                	j	80005772 <kexec+0x7e>
      printf("debug: exec: failed to load segment %d\n", i);
    80005b10:	85ea                	mv	a1,s10
    80005b12:	00004517          	auipc	a0,0x4
    80005b16:	b1650513          	addi	a0,a0,-1258 # 80009628 <etext+0x1628>
    80005b1a:	c03fa0ef          	jal	8000071c <printf>
    sz = sz1;
    80005b1e:	e0043483          	ld	s1,-512(s0)
      goto bad;
    80005b22:	7dfa                	ld	s11,440(sp)
    80005b24:	b9d5                	j	80005818 <kexec+0x124>

0000000080005b26 <argfd>:

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    80005b26:	7179                	addi	sp,sp,-48
    80005b28:	f406                	sd	ra,40(sp)
    80005b2a:	f022                	sd	s0,32(sp)
    80005b2c:	ec26                	sd	s1,24(sp)
    80005b2e:	e84a                	sd	s2,16(sp)
    80005b30:	1800                	addi	s0,sp,48
    80005b32:	892e                	mv	s2,a1
    80005b34:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  argint(n, &fd);
    80005b36:	fdc40593          	addi	a1,s0,-36
    80005b3a:	d49fd0ef          	jal	80003882 <argint>
  if(fd < 0 || fd >= NOFILE || (f=myproc()->ofile[fd]) == 0)
    80005b3e:	fdc42703          	lw	a4,-36(s0)
    80005b42:	47bd                	li	a5,15
    80005b44:	02e7ea63          	bltu	a5,a4,80005b78 <argfd+0x52>
    80005b48:	d17fc0ef          	jal	8000285e <myproc>
    80005b4c:	fdc42703          	lw	a4,-36(s0)
    80005b50:	00371793          	slli	a5,a4,0x3
    80005b54:	0d078793          	addi	a5,a5,208
    80005b58:	953e                	add	a0,a0,a5
    80005b5a:	611c                	ld	a5,0(a0)
    80005b5c:	c385                	beqz	a5,80005b7c <argfd+0x56>
    return -1;
  if(pfd)
    80005b5e:	00090463          	beqz	s2,80005b66 <argfd+0x40>
    *pfd = fd;
    80005b62:	00e92023          	sw	a4,0(s2)
  if(pf)
    *pf = f;
  return 0;
    80005b66:	4501                	li	a0,0
  if(pf)
    80005b68:	c091                	beqz	s1,80005b6c <argfd+0x46>
    *pf = f;
    80005b6a:	e09c                	sd	a5,0(s1)
}
    80005b6c:	70a2                	ld	ra,40(sp)
    80005b6e:	7402                	ld	s0,32(sp)
    80005b70:	64e2                	ld	s1,24(sp)
    80005b72:	6942                	ld	s2,16(sp)
    80005b74:	6145                	addi	sp,sp,48
    80005b76:	8082                	ret
    return -1;
    80005b78:	557d                	li	a0,-1
    80005b7a:	bfcd                	j	80005b6c <argfd+0x46>
    80005b7c:	557d                	li	a0,-1
    80005b7e:	b7fd                	j	80005b6c <argfd+0x46>

0000000080005b80 <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    80005b80:	1101                	addi	sp,sp,-32
    80005b82:	ec06                	sd	ra,24(sp)
    80005b84:	e822                	sd	s0,16(sp)
    80005b86:	e426                	sd	s1,8(sp)
    80005b88:	1000                	addi	s0,sp,32
    80005b8a:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    80005b8c:	cd3fc0ef          	jal	8000285e <myproc>
    80005b90:	862a                	mv	a2,a0

  for(fd = 0; fd < NOFILE; fd++){
    80005b92:	0d050793          	addi	a5,a0,208
    80005b96:	4501                	li	a0,0
    80005b98:	46c1                	li	a3,16
    if(p->ofile[fd] == 0){
    80005b9a:	6398                	ld	a4,0(a5)
    80005b9c:	cb19                	beqz	a4,80005bb2 <fdalloc+0x32>
  for(fd = 0; fd < NOFILE; fd++){
    80005b9e:	2505                	addiw	a0,a0,1
    80005ba0:	07a1                	addi	a5,a5,8
    80005ba2:	fed51ce3          	bne	a0,a3,80005b9a <fdalloc+0x1a>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    80005ba6:	557d                	li	a0,-1
}
    80005ba8:	60e2                	ld	ra,24(sp)
    80005baa:	6442                	ld	s0,16(sp)
    80005bac:	64a2                	ld	s1,8(sp)
    80005bae:	6105                	addi	sp,sp,32
    80005bb0:	8082                	ret
      p->ofile[fd] = f;
    80005bb2:	00351793          	slli	a5,a0,0x3
    80005bb6:	0d078793          	addi	a5,a5,208
    80005bba:	963e                	add	a2,a2,a5
    80005bbc:	e204                	sd	s1,0(a2)
      return fd;
    80005bbe:	b7ed                	j	80005ba8 <fdalloc+0x28>

0000000080005bc0 <create>:
  return -1;
}

static struct inode*
create(char *path, short type, short major, short minor)
{
    80005bc0:	715d                	addi	sp,sp,-80
    80005bc2:	e486                	sd	ra,72(sp)
    80005bc4:	e0a2                	sd	s0,64(sp)
    80005bc6:	fc26                	sd	s1,56(sp)
    80005bc8:	f84a                	sd	s2,48(sp)
    80005bca:	f44e                	sd	s3,40(sp)
    80005bcc:	f052                	sd	s4,32(sp)
    80005bce:	ec56                	sd	s5,24(sp)
    80005bd0:	e85a                	sd	s6,16(sp)
    80005bd2:	0880                	addi	s0,sp,80
    80005bd4:	892e                	mv	s2,a1
    80005bd6:	8a2e                	mv	s4,a1
    80005bd8:	8ab2                	mv	s5,a2
    80005bda:	8b36                	mv	s6,a3
  struct inode *ip, *dp;
  char name[DIRSIZ];

  if((dp = nameiparent(path, name)) == 0)
    80005bdc:	fb040593          	addi	a1,s0,-80
    80005be0:	e35fe0ef          	jal	80004a14 <nameiparent>
    80005be4:	84aa                	mv	s1,a0
    80005be6:	10050763          	beqz	a0,80005cf4 <create+0x134>
    return 0;

  ilock(dp);
    80005bea:	de2fe0ef          	jal	800041cc <ilock>

  if((ip = dirlookup(dp, name, 0)) != 0){
    80005bee:	4601                	li	a2,0
    80005bf0:	fb040593          	addi	a1,s0,-80
    80005bf4:	8526                	mv	a0,s1
    80005bf6:	b71fe0ef          	jal	80004766 <dirlookup>
    80005bfa:	89aa                	mv	s3,a0
    80005bfc:	c131                	beqz	a0,80005c40 <create+0x80>
    iunlockput(dp);
    80005bfe:	8526                	mv	a0,s1
    80005c00:	fd8fe0ef          	jal	800043d8 <iunlockput>
    ilock(ip);
    80005c04:	854e                	mv	a0,s3
    80005c06:	dc6fe0ef          	jal	800041cc <ilock>
    if(type == T_FILE && (ip->type == T_FILE || ip->type == T_DEVICE))
    80005c0a:	4789                	li	a5,2
    80005c0c:	02f91563          	bne	s2,a5,80005c36 <create+0x76>
    80005c10:	0449d783          	lhu	a5,68(s3)
    80005c14:	37f9                	addiw	a5,a5,-2
    80005c16:	17c2                	slli	a5,a5,0x30
    80005c18:	93c1                	srli	a5,a5,0x30
    80005c1a:	4705                	li	a4,1
    80005c1c:	00f76d63          	bltu	a4,a5,80005c36 <create+0x76>
  ip->nlink = 0;
  iupdate(ip);
  iunlockput(ip);
  iunlockput(dp);
  return 0;
}
    80005c20:	854e                	mv	a0,s3
    80005c22:	60a6                	ld	ra,72(sp)
    80005c24:	6406                	ld	s0,64(sp)
    80005c26:	74e2                	ld	s1,56(sp)
    80005c28:	7942                	ld	s2,48(sp)
    80005c2a:	79a2                	ld	s3,40(sp)
    80005c2c:	7a02                	ld	s4,32(sp)
    80005c2e:	6ae2                	ld	s5,24(sp)
    80005c30:	6b42                	ld	s6,16(sp)
    80005c32:	6161                	addi	sp,sp,80
    80005c34:	8082                	ret
    iunlockput(ip);
    80005c36:	854e                	mv	a0,s3
    80005c38:	fa0fe0ef          	jal	800043d8 <iunlockput>
    return 0;
    80005c3c:	4981                	li	s3,0
    80005c3e:	b7cd                	j	80005c20 <create+0x60>
  if((ip = ialloc(dp->dev, type)) == 0){
    80005c40:	85ca                	mv	a1,s2
    80005c42:	4088                	lw	a0,0(s1)
    80005c44:	c18fe0ef          	jal	8000405c <ialloc>
    80005c48:	892a                	mv	s2,a0
    80005c4a:	cd15                	beqz	a0,80005c86 <create+0xc6>
  ilock(ip);
    80005c4c:	d80fe0ef          	jal	800041cc <ilock>
  ip->major = major;
    80005c50:	05591323          	sh	s5,70(s2)
  ip->minor = minor;
    80005c54:	05691423          	sh	s6,72(s2)
  ip->nlink = 1;
    80005c58:	4785                	li	a5,1
    80005c5a:	04f91523          	sh	a5,74(s2)
  iupdate(ip);
    80005c5e:	854a                	mv	a0,s2
    80005c60:	cb8fe0ef          	jal	80004118 <iupdate>
  if(type == T_DIR){  // Create . and .. entries.
    80005c64:	4705                	li	a4,1
    80005c66:	02ea0463          	beq	s4,a4,80005c8e <create+0xce>
  if(dirlink(dp, name, ip->inum) < 0)
    80005c6a:	00492603          	lw	a2,4(s2)
    80005c6e:	fb040593          	addi	a1,s0,-80
    80005c72:	8526                	mv	a0,s1
    80005c74:	cddfe0ef          	jal	80004950 <dirlink>
    80005c78:	06054263          	bltz	a0,80005cdc <create+0x11c>
  iunlockput(dp);
    80005c7c:	8526                	mv	a0,s1
    80005c7e:	f5afe0ef          	jal	800043d8 <iunlockput>
  return ip;
    80005c82:	89ca                	mv	s3,s2
    80005c84:	bf71                	j	80005c20 <create+0x60>
    iunlockput(dp);
    80005c86:	8526                	mv	a0,s1
    80005c88:	f50fe0ef          	jal	800043d8 <iunlockput>
    return 0;
    80005c8c:	bf51                	j	80005c20 <create+0x60>
    if(dirlink(ip, ".", ip->inum) < 0 || dirlink(ip, "..", dp->inum) < 0)
    80005c8e:	00492603          	lw	a2,4(s2)
    80005c92:	00004597          	auipc	a1,0x4
    80005c96:	9be58593          	addi	a1,a1,-1602 # 80009650 <etext+0x1650>
    80005c9a:	854a                	mv	a0,s2
    80005c9c:	cb5fe0ef          	jal	80004950 <dirlink>
    80005ca0:	02054e63          	bltz	a0,80005cdc <create+0x11c>
    80005ca4:	40d0                	lw	a2,4(s1)
    80005ca6:	00004597          	auipc	a1,0x4
    80005caa:	9b258593          	addi	a1,a1,-1614 # 80009658 <etext+0x1658>
    80005cae:	854a                	mv	a0,s2
    80005cb0:	ca1fe0ef          	jal	80004950 <dirlink>
    80005cb4:	02054463          	bltz	a0,80005cdc <create+0x11c>
  if(dirlink(dp, name, ip->inum) < 0)
    80005cb8:	00492603          	lw	a2,4(s2)
    80005cbc:	fb040593          	addi	a1,s0,-80
    80005cc0:	8526                	mv	a0,s1
    80005cc2:	c8ffe0ef          	jal	80004950 <dirlink>
    80005cc6:	00054b63          	bltz	a0,80005cdc <create+0x11c>
    dp->nlink++;  // for ".."
    80005cca:	04a4d783          	lhu	a5,74(s1)
    80005cce:	2785                	addiw	a5,a5,1
    80005cd0:	04f49523          	sh	a5,74(s1)
    iupdate(dp);
    80005cd4:	8526                	mv	a0,s1
    80005cd6:	c42fe0ef          	jal	80004118 <iupdate>
    80005cda:	b74d                	j	80005c7c <create+0xbc>
  ip->nlink = 0;
    80005cdc:	04091523          	sh	zero,74(s2)
  iupdate(ip);
    80005ce0:	854a                	mv	a0,s2
    80005ce2:	c36fe0ef          	jal	80004118 <iupdate>
  iunlockput(ip);
    80005ce6:	854a                	mv	a0,s2
    80005ce8:	ef0fe0ef          	jal	800043d8 <iunlockput>
  iunlockput(dp);
    80005cec:	8526                	mv	a0,s1
    80005cee:	eeafe0ef          	jal	800043d8 <iunlockput>
  return 0;
    80005cf2:	b73d                	j	80005c20 <create+0x60>
    return 0;
    80005cf4:	89aa                	mv	s3,a0
    80005cf6:	b72d                	j	80005c20 <create+0x60>

0000000080005cf8 <sys_dup>:
{
    80005cf8:	7179                	addi	sp,sp,-48
    80005cfa:	f406                	sd	ra,40(sp)
    80005cfc:	f022                	sd	s0,32(sp)
    80005cfe:	1800                	addi	s0,sp,48
  if(argfd(0, 0, &f) < 0)
    80005d00:	fd840613          	addi	a2,s0,-40
    80005d04:	4581                	li	a1,0
    80005d06:	4501                	li	a0,0
    80005d08:	e1fff0ef          	jal	80005b26 <argfd>
    return -1;
    80005d0c:	57fd                	li	a5,-1
  if(argfd(0, 0, &f) < 0)
    80005d0e:	02054363          	bltz	a0,80005d34 <sys_dup+0x3c>
    80005d12:	ec26                	sd	s1,24(sp)
    80005d14:	e84a                	sd	s2,16(sp)
  if((fd=fdalloc(f)) < 0)
    80005d16:	fd843483          	ld	s1,-40(s0)
    80005d1a:	8526                	mv	a0,s1
    80005d1c:	e65ff0ef          	jal	80005b80 <fdalloc>
    80005d20:	892a                	mv	s2,a0
    return -1;
    80005d22:	57fd                	li	a5,-1
  if((fd=fdalloc(f)) < 0)
    80005d24:	00054d63          	bltz	a0,80005d3e <sys_dup+0x46>
  filedup(f);
    80005d28:	8526                	mv	a0,s1
    80005d2a:	b40ff0ef          	jal	8000506a <filedup>
  return fd;
    80005d2e:	87ca                	mv	a5,s2
    80005d30:	64e2                	ld	s1,24(sp)
    80005d32:	6942                	ld	s2,16(sp)
}
    80005d34:	853e                	mv	a0,a5
    80005d36:	70a2                	ld	ra,40(sp)
    80005d38:	7402                	ld	s0,32(sp)
    80005d3a:	6145                	addi	sp,sp,48
    80005d3c:	8082                	ret
    80005d3e:	64e2                	ld	s1,24(sp)
    80005d40:	6942                	ld	s2,16(sp)
    80005d42:	bfcd                	j	80005d34 <sys_dup+0x3c>

0000000080005d44 <sys_read>:
{
    80005d44:	7179                	addi	sp,sp,-48
    80005d46:	f406                	sd	ra,40(sp)
    80005d48:	f022                	sd	s0,32(sp)
    80005d4a:	1800                	addi	s0,sp,48
  argaddr(1, &p);
    80005d4c:	fd840593          	addi	a1,s0,-40
    80005d50:	4505                	li	a0,1
    80005d52:	b4dfd0ef          	jal	8000389e <argaddr>
  argint(2, &n);
    80005d56:	fe440593          	addi	a1,s0,-28
    80005d5a:	4509                	li	a0,2
    80005d5c:	b27fd0ef          	jal	80003882 <argint>
  if(argfd(0, 0, &f) < 0)
    80005d60:	fe840613          	addi	a2,s0,-24
    80005d64:	4581                	li	a1,0
    80005d66:	4501                	li	a0,0
    80005d68:	dbfff0ef          	jal	80005b26 <argfd>
    80005d6c:	87aa                	mv	a5,a0
    return -1;
    80005d6e:	557d                	li	a0,-1
  if(argfd(0, 0, &f) < 0)
    80005d70:	0007ca63          	bltz	a5,80005d84 <sys_read+0x40>
  return fileread(f, p, n);
    80005d74:	fe442603          	lw	a2,-28(s0)
    80005d78:	fd843583          	ld	a1,-40(s0)
    80005d7c:	fe843503          	ld	a0,-24(s0)
    80005d80:	c54ff0ef          	jal	800051d4 <fileread>
}
    80005d84:	70a2                	ld	ra,40(sp)
    80005d86:	7402                	ld	s0,32(sp)
    80005d88:	6145                	addi	sp,sp,48
    80005d8a:	8082                	ret

0000000080005d8c <sys_write>:
{
    80005d8c:	7179                	addi	sp,sp,-48
    80005d8e:	f406                	sd	ra,40(sp)
    80005d90:	f022                	sd	s0,32(sp)
    80005d92:	1800                	addi	s0,sp,48
  argaddr(1, &p);
    80005d94:	fd840593          	addi	a1,s0,-40
    80005d98:	4505                	li	a0,1
    80005d9a:	b05fd0ef          	jal	8000389e <argaddr>
  argint(2, &n);
    80005d9e:	fe440593          	addi	a1,s0,-28
    80005da2:	4509                	li	a0,2
    80005da4:	adffd0ef          	jal	80003882 <argint>
  if(argfd(0, 0, &f) < 0)
    80005da8:	fe840613          	addi	a2,s0,-24
    80005dac:	4581                	li	a1,0
    80005dae:	4501                	li	a0,0
    80005db0:	d77ff0ef          	jal	80005b26 <argfd>
    80005db4:	87aa                	mv	a5,a0
    return -1;
    80005db6:	557d                	li	a0,-1
  if(argfd(0, 0, &f) < 0)
    80005db8:	0007ca63          	bltz	a5,80005dcc <sys_write+0x40>
  return filewrite(f, p, n);
    80005dbc:	fe442603          	lw	a2,-28(s0)
    80005dc0:	fd843583          	ld	a1,-40(s0)
    80005dc4:	fe843503          	ld	a0,-24(s0)
    80005dc8:	ccaff0ef          	jal	80005292 <filewrite>
}
    80005dcc:	70a2                	ld	ra,40(sp)
    80005dce:	7402                	ld	s0,32(sp)
    80005dd0:	6145                	addi	sp,sp,48
    80005dd2:	8082                	ret

0000000080005dd4 <sys_close>:
{
    80005dd4:	1101                	addi	sp,sp,-32
    80005dd6:	ec06                	sd	ra,24(sp)
    80005dd8:	e822                	sd	s0,16(sp)
    80005dda:	1000                	addi	s0,sp,32
  if(argfd(0, &fd, &f) < 0)
    80005ddc:	fe040613          	addi	a2,s0,-32
    80005de0:	fec40593          	addi	a1,s0,-20
    80005de4:	4501                	li	a0,0
    80005de6:	d41ff0ef          	jal	80005b26 <argfd>
    return -1;
    80005dea:	57fd                	li	a5,-1
  if(argfd(0, &fd, &f) < 0)
    80005dec:	02054163          	bltz	a0,80005e0e <sys_close+0x3a>
  myproc()->ofile[fd] = 0;
    80005df0:	a6ffc0ef          	jal	8000285e <myproc>
    80005df4:	fec42783          	lw	a5,-20(s0)
    80005df8:	078e                	slli	a5,a5,0x3
    80005dfa:	0d078793          	addi	a5,a5,208
    80005dfe:	953e                	add	a0,a0,a5
    80005e00:	00053023          	sd	zero,0(a0)
  fileclose(f);
    80005e04:	fe043503          	ld	a0,-32(s0)
    80005e08:	aa8ff0ef          	jal	800050b0 <fileclose>
  return 0;
    80005e0c:	4781                	li	a5,0
}
    80005e0e:	853e                	mv	a0,a5
    80005e10:	60e2                	ld	ra,24(sp)
    80005e12:	6442                	ld	s0,16(sp)
    80005e14:	6105                	addi	sp,sp,32
    80005e16:	8082                	ret

0000000080005e18 <sys_fstat>:
{
    80005e18:	1101                	addi	sp,sp,-32
    80005e1a:	ec06                	sd	ra,24(sp)
    80005e1c:	e822                	sd	s0,16(sp)
    80005e1e:	1000                	addi	s0,sp,32
  argaddr(1, &st);
    80005e20:	fe040593          	addi	a1,s0,-32
    80005e24:	4505                	li	a0,1
    80005e26:	a79fd0ef          	jal	8000389e <argaddr>
  if(argfd(0, 0, &f) < 0)
    80005e2a:	fe840613          	addi	a2,s0,-24
    80005e2e:	4581                	li	a1,0
    80005e30:	4501                	li	a0,0
    80005e32:	cf5ff0ef          	jal	80005b26 <argfd>
    80005e36:	87aa                	mv	a5,a0
    return -1;
    80005e38:	557d                	li	a0,-1
  if(argfd(0, 0, &f) < 0)
    80005e3a:	0007c863          	bltz	a5,80005e4a <sys_fstat+0x32>
  return filestat(f, st);
    80005e3e:	fe043583          	ld	a1,-32(s0)
    80005e42:	fe843503          	ld	a0,-24(s0)
    80005e46:	b2cff0ef          	jal	80005172 <filestat>
}
    80005e4a:	60e2                	ld	ra,24(sp)
    80005e4c:	6442                	ld	s0,16(sp)
    80005e4e:	6105                	addi	sp,sp,32
    80005e50:	8082                	ret

0000000080005e52 <sys_link>:
{
    80005e52:	7169                	addi	sp,sp,-304
    80005e54:	f606                	sd	ra,296(sp)
    80005e56:	f222                	sd	s0,288(sp)
    80005e58:	1a00                	addi	s0,sp,304
  if(argstr(0, old, MAXPATH) < 0 || argstr(1, new, MAXPATH) < 0)
    80005e5a:	08000613          	li	a2,128
    80005e5e:	ed040593          	addi	a1,s0,-304
    80005e62:	4501                	li	a0,0
    80005e64:	a57fd0ef          	jal	800038ba <argstr>
    return -1;
    80005e68:	57fd                	li	a5,-1
  if(argstr(0, old, MAXPATH) < 0 || argstr(1, new, MAXPATH) < 0)
    80005e6a:	0c054e63          	bltz	a0,80005f46 <sys_link+0xf4>
    80005e6e:	08000613          	li	a2,128
    80005e72:	f5040593          	addi	a1,s0,-176
    80005e76:	4505                	li	a0,1
    80005e78:	a43fd0ef          	jal	800038ba <argstr>
    return -1;
    80005e7c:	57fd                	li	a5,-1
  if(argstr(0, old, MAXPATH) < 0 || argstr(1, new, MAXPATH) < 0)
    80005e7e:	0c054463          	bltz	a0,80005f46 <sys_link+0xf4>
    80005e82:	ee26                	sd	s1,280(sp)
  begin_op();
    80005e84:	d79fe0ef          	jal	80004bfc <begin_op>
  if((ip = namei(old)) == 0){
    80005e88:	ed040513          	addi	a0,s0,-304
    80005e8c:	b6ffe0ef          	jal	800049fa <namei>
    80005e90:	84aa                	mv	s1,a0
    80005e92:	c53d                	beqz	a0,80005f00 <sys_link+0xae>
  ilock(ip);
    80005e94:	b38fe0ef          	jal	800041cc <ilock>
  if(ip->type == T_DIR){
    80005e98:	04449703          	lh	a4,68(s1)
    80005e9c:	4785                	li	a5,1
    80005e9e:	06f70663          	beq	a4,a5,80005f0a <sys_link+0xb8>
    80005ea2:	ea4a                	sd	s2,272(sp)
  ip->nlink++;
    80005ea4:	04a4d783          	lhu	a5,74(s1)
    80005ea8:	2785                	addiw	a5,a5,1
    80005eaa:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    80005eae:	8526                	mv	a0,s1
    80005eb0:	a68fe0ef          	jal	80004118 <iupdate>
  iunlock(ip);
    80005eb4:	8526                	mv	a0,s1
    80005eb6:	bc4fe0ef          	jal	8000427a <iunlock>
  if((dp = nameiparent(new, name)) == 0)
    80005eba:	fd040593          	addi	a1,s0,-48
    80005ebe:	f5040513          	addi	a0,s0,-176
    80005ec2:	b53fe0ef          	jal	80004a14 <nameiparent>
    80005ec6:	892a                	mv	s2,a0
    80005ec8:	cd21                	beqz	a0,80005f20 <sys_link+0xce>
  ilock(dp);
    80005eca:	b02fe0ef          	jal	800041cc <ilock>
  if(dp->dev != ip->dev || dirlink(dp, name, ip->inum) < 0){
    80005ece:	854a                	mv	a0,s2
    80005ed0:	00092703          	lw	a4,0(s2)
    80005ed4:	409c                	lw	a5,0(s1)
    80005ed6:	04f71263          	bne	a4,a5,80005f1a <sys_link+0xc8>
    80005eda:	40d0                	lw	a2,4(s1)
    80005edc:	fd040593          	addi	a1,s0,-48
    80005ee0:	a71fe0ef          	jal	80004950 <dirlink>
    80005ee4:	02054b63          	bltz	a0,80005f1a <sys_link+0xc8>
  iunlockput(dp);
    80005ee8:	854a                	mv	a0,s2
    80005eea:	ceefe0ef          	jal	800043d8 <iunlockput>
  iput(ip);
    80005eee:	8526                	mv	a0,s1
    80005ef0:	c5efe0ef          	jal	8000434e <iput>
  end_op();
    80005ef4:	d79fe0ef          	jal	80004c6c <end_op>
  return 0;
    80005ef8:	4781                	li	a5,0
    80005efa:	64f2                	ld	s1,280(sp)
    80005efc:	6952                	ld	s2,272(sp)
    80005efe:	a0a1                	j	80005f46 <sys_link+0xf4>
    end_op();
    80005f00:	d6dfe0ef          	jal	80004c6c <end_op>
    return -1;
    80005f04:	57fd                	li	a5,-1
    80005f06:	64f2                	ld	s1,280(sp)
    80005f08:	a83d                	j	80005f46 <sys_link+0xf4>
    iunlockput(ip);
    80005f0a:	8526                	mv	a0,s1
    80005f0c:	cccfe0ef          	jal	800043d8 <iunlockput>
    end_op();
    80005f10:	d5dfe0ef          	jal	80004c6c <end_op>
    return -1;
    80005f14:	57fd                	li	a5,-1
    80005f16:	64f2                	ld	s1,280(sp)
    80005f18:	a03d                	j	80005f46 <sys_link+0xf4>
    iunlockput(dp);
    80005f1a:	854a                	mv	a0,s2
    80005f1c:	cbcfe0ef          	jal	800043d8 <iunlockput>
  ilock(ip);
    80005f20:	8526                	mv	a0,s1
    80005f22:	aaafe0ef          	jal	800041cc <ilock>
  ip->nlink--;
    80005f26:	04a4d783          	lhu	a5,74(s1)
    80005f2a:	37fd                	addiw	a5,a5,-1
    80005f2c:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    80005f30:	8526                	mv	a0,s1
    80005f32:	9e6fe0ef          	jal	80004118 <iupdate>
  iunlockput(ip);
    80005f36:	8526                	mv	a0,s1
    80005f38:	ca0fe0ef          	jal	800043d8 <iunlockput>
  end_op();
    80005f3c:	d31fe0ef          	jal	80004c6c <end_op>
  return -1;
    80005f40:	57fd                	li	a5,-1
    80005f42:	64f2                	ld	s1,280(sp)
    80005f44:	6952                	ld	s2,272(sp)
}
    80005f46:	853e                	mv	a0,a5
    80005f48:	70b2                	ld	ra,296(sp)
    80005f4a:	7412                	ld	s0,288(sp)
    80005f4c:	6155                	addi	sp,sp,304
    80005f4e:	8082                	ret

0000000080005f50 <sys_unlink>:
{
    80005f50:	7151                	addi	sp,sp,-240
    80005f52:	f586                	sd	ra,232(sp)
    80005f54:	f1a2                	sd	s0,224(sp)
    80005f56:	1980                	addi	s0,sp,240
  if(argstr(0, path, MAXPATH) < 0)
    80005f58:	08000613          	li	a2,128
    80005f5c:	f3040593          	addi	a1,s0,-208
    80005f60:	4501                	li	a0,0
    80005f62:	959fd0ef          	jal	800038ba <argstr>
    80005f66:	14054d63          	bltz	a0,800060c0 <sys_unlink+0x170>
    80005f6a:	eda6                	sd	s1,216(sp)
  begin_op();
    80005f6c:	c91fe0ef          	jal	80004bfc <begin_op>
  if((dp = nameiparent(path, name)) == 0){
    80005f70:	fb040593          	addi	a1,s0,-80
    80005f74:	f3040513          	addi	a0,s0,-208
    80005f78:	a9dfe0ef          	jal	80004a14 <nameiparent>
    80005f7c:	84aa                	mv	s1,a0
    80005f7e:	c955                	beqz	a0,80006032 <sys_unlink+0xe2>
  ilock(dp);
    80005f80:	a4cfe0ef          	jal	800041cc <ilock>
  if(namecmp(name, ".") == 0 || namecmp(name, "..") == 0)
    80005f84:	00003597          	auipc	a1,0x3
    80005f88:	6cc58593          	addi	a1,a1,1740 # 80009650 <etext+0x1650>
    80005f8c:	fb040513          	addi	a0,s0,-80
    80005f90:	fc0fe0ef          	jal	80004750 <namecmp>
    80005f94:	10050b63          	beqz	a0,800060aa <sys_unlink+0x15a>
    80005f98:	00003597          	auipc	a1,0x3
    80005f9c:	6c058593          	addi	a1,a1,1728 # 80009658 <etext+0x1658>
    80005fa0:	fb040513          	addi	a0,s0,-80
    80005fa4:	facfe0ef          	jal	80004750 <namecmp>
    80005fa8:	10050163          	beqz	a0,800060aa <sys_unlink+0x15a>
    80005fac:	e9ca                	sd	s2,208(sp)
  if((ip = dirlookup(dp, name, &off)) == 0)
    80005fae:	f2c40613          	addi	a2,s0,-212
    80005fb2:	fb040593          	addi	a1,s0,-80
    80005fb6:	8526                	mv	a0,s1
    80005fb8:	faefe0ef          	jal	80004766 <dirlookup>
    80005fbc:	892a                	mv	s2,a0
    80005fbe:	0e050563          	beqz	a0,800060a8 <sys_unlink+0x158>
    80005fc2:	e5ce                	sd	s3,200(sp)
  ilock(ip);
    80005fc4:	a08fe0ef          	jal	800041cc <ilock>
  if(ip->nlink < 1)
    80005fc8:	04a91783          	lh	a5,74(s2)
    80005fcc:	06f05863          	blez	a5,8000603c <sys_unlink+0xec>
  if(ip->type == T_DIR && !isdirempty(ip)){
    80005fd0:	04491703          	lh	a4,68(s2)
    80005fd4:	4785                	li	a5,1
    80005fd6:	06f70963          	beq	a4,a5,80006048 <sys_unlink+0xf8>
  memset(&de, 0, sizeof(de));
    80005fda:	fc040993          	addi	s3,s0,-64
    80005fde:	4641                	li	a2,16
    80005fe0:	4581                	li	a1,0
    80005fe2:	854e                	mv	a0,s3
    80005fe4:	afefb0ef          	jal	800012e2 <memset>
  if(writei(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80005fe8:	4741                	li	a4,16
    80005fea:	f2c42683          	lw	a3,-212(s0)
    80005fee:	864e                	mv	a2,s3
    80005ff0:	4581                	li	a1,0
    80005ff2:	8526                	mv	a0,s1
    80005ff4:	e5cfe0ef          	jal	80004650 <writei>
    80005ff8:	47c1                	li	a5,16
    80005ffa:	08f51863          	bne	a0,a5,8000608a <sys_unlink+0x13a>
  if(ip->type == T_DIR){
    80005ffe:	04491703          	lh	a4,68(s2)
    80006002:	4785                	li	a5,1
    80006004:	08f70963          	beq	a4,a5,80006096 <sys_unlink+0x146>
  iunlockput(dp);
    80006008:	8526                	mv	a0,s1
    8000600a:	bcefe0ef          	jal	800043d8 <iunlockput>
  ip->nlink--;
    8000600e:	04a95783          	lhu	a5,74(s2)
    80006012:	37fd                	addiw	a5,a5,-1
    80006014:	04f91523          	sh	a5,74(s2)
  iupdate(ip);
    80006018:	854a                	mv	a0,s2
    8000601a:	8fefe0ef          	jal	80004118 <iupdate>
  iunlockput(ip);
    8000601e:	854a                	mv	a0,s2
    80006020:	bb8fe0ef          	jal	800043d8 <iunlockput>
  end_op();
    80006024:	c49fe0ef          	jal	80004c6c <end_op>
  return 0;
    80006028:	4501                	li	a0,0
    8000602a:	64ee                	ld	s1,216(sp)
    8000602c:	694e                	ld	s2,208(sp)
    8000602e:	69ae                	ld	s3,200(sp)
    80006030:	a061                	j	800060b8 <sys_unlink+0x168>
    end_op();
    80006032:	c3bfe0ef          	jal	80004c6c <end_op>
    return -1;
    80006036:	557d                	li	a0,-1
    80006038:	64ee                	ld	s1,216(sp)
    8000603a:	a8bd                	j	800060b8 <sys_unlink+0x168>
    panic("unlink: nlink < 1");
    8000603c:	00003517          	auipc	a0,0x3
    80006040:	62450513          	addi	a0,a0,1572 # 80009660 <etext+0x1660>
    80006044:	a03fa0ef          	jal	80000a46 <panic>
  for(off=2*sizeof(de); off<dp->size; off+=sizeof(de)){
    80006048:	04c92703          	lw	a4,76(s2)
    8000604c:	02000793          	li	a5,32
    80006050:	f8e7f5e3          	bgeu	a5,a4,80005fda <sys_unlink+0x8a>
    80006054:	89be                	mv	s3,a5
    if(readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80006056:	4741                	li	a4,16
    80006058:	86ce                	mv	a3,s3
    8000605a:	f1840613          	addi	a2,s0,-232
    8000605e:	4581                	li	a1,0
    80006060:	854a                	mv	a0,s2
    80006062:	cfcfe0ef          	jal	8000455e <readi>
    80006066:	47c1                	li	a5,16
    80006068:	00f51b63          	bne	a0,a5,8000607e <sys_unlink+0x12e>
    if(de.inum != 0)
    8000606c:	f1845783          	lhu	a5,-232(s0)
    80006070:	ebb1                	bnez	a5,800060c4 <sys_unlink+0x174>
  for(off=2*sizeof(de); off<dp->size; off+=sizeof(de)){
    80006072:	29c1                	addiw	s3,s3,16
    80006074:	04c92783          	lw	a5,76(s2)
    80006078:	fcf9efe3          	bltu	s3,a5,80006056 <sys_unlink+0x106>
    8000607c:	bfb9                	j	80005fda <sys_unlink+0x8a>
      panic("isdirempty: readi");
    8000607e:	00003517          	auipc	a0,0x3
    80006082:	5fa50513          	addi	a0,a0,1530 # 80009678 <etext+0x1678>
    80006086:	9c1fa0ef          	jal	80000a46 <panic>
    panic("unlink: writei");
    8000608a:	00003517          	auipc	a0,0x3
    8000608e:	60650513          	addi	a0,a0,1542 # 80009690 <etext+0x1690>
    80006092:	9b5fa0ef          	jal	80000a46 <panic>
    dp->nlink--;
    80006096:	04a4d783          	lhu	a5,74(s1)
    8000609a:	37fd                	addiw	a5,a5,-1
    8000609c:	04f49523          	sh	a5,74(s1)
    iupdate(dp);
    800060a0:	8526                	mv	a0,s1
    800060a2:	876fe0ef          	jal	80004118 <iupdate>
    800060a6:	b78d                	j	80006008 <sys_unlink+0xb8>
    800060a8:	694e                	ld	s2,208(sp)
  iunlockput(dp);
    800060aa:	8526                	mv	a0,s1
    800060ac:	b2cfe0ef          	jal	800043d8 <iunlockput>
  end_op();
    800060b0:	bbdfe0ef          	jal	80004c6c <end_op>
  return -1;
    800060b4:	557d                	li	a0,-1
    800060b6:	64ee                	ld	s1,216(sp)
}
    800060b8:	70ae                	ld	ra,232(sp)
    800060ba:	740e                	ld	s0,224(sp)
    800060bc:	616d                	addi	sp,sp,240
    800060be:	8082                	ret
    return -1;
    800060c0:	557d                	li	a0,-1
    800060c2:	bfdd                	j	800060b8 <sys_unlink+0x168>
    iunlockput(ip);
    800060c4:	854a                	mv	a0,s2
    800060c6:	b12fe0ef          	jal	800043d8 <iunlockput>
    goto bad;
    800060ca:	694e                	ld	s2,208(sp)
    800060cc:	69ae                	ld	s3,200(sp)
    800060ce:	bff1                	j	800060aa <sys_unlink+0x15a>

00000000800060d0 <sys_open>:

uint64
sys_open(void)
{
    800060d0:	7131                	addi	sp,sp,-192
    800060d2:	fd06                	sd	ra,184(sp)
    800060d4:	f922                	sd	s0,176(sp)
    800060d6:	0180                	addi	s0,sp,192
  int fd, omode;
  struct file *f;
  struct inode *ip;
  int n;

  argint(1, &omode);
    800060d8:	f4c40593          	addi	a1,s0,-180
    800060dc:	4505                	li	a0,1
    800060de:	fa4fd0ef          	jal	80003882 <argint>
  if((n = argstr(0, path, MAXPATH)) < 0)
    800060e2:	08000613          	li	a2,128
    800060e6:	f5040593          	addi	a1,s0,-176
    800060ea:	4501                	li	a0,0
    800060ec:	fcefd0ef          	jal	800038ba <argstr>
    800060f0:	87aa                	mv	a5,a0
    return -1;
    800060f2:	557d                	li	a0,-1
  if((n = argstr(0, path, MAXPATH)) < 0)
    800060f4:	0a07c363          	bltz	a5,8000619a <sys_open+0xca>
    800060f8:	f526                	sd	s1,168(sp)

  begin_op();
    800060fa:	b03fe0ef          	jal	80004bfc <begin_op>

  if(omode & O_CREATE){
    800060fe:	f4c42783          	lw	a5,-180(s0)
    80006102:	2007f793          	andi	a5,a5,512
    80006106:	c3dd                	beqz	a5,800061ac <sys_open+0xdc>
    ip = create(path, T_FILE, 0, 0);
    80006108:	4681                	li	a3,0
    8000610a:	4601                	li	a2,0
    8000610c:	4589                	li	a1,2
    8000610e:	f5040513          	addi	a0,s0,-176
    80006112:	aafff0ef          	jal	80005bc0 <create>
    80006116:	84aa                	mv	s1,a0
    if(ip == 0){
    80006118:	c549                	beqz	a0,800061a2 <sys_open+0xd2>
      end_op();
      return -1;
    }
  }

  if(ip->type == T_DEVICE && (ip->major < 0 || ip->major >= NDEV)){
    8000611a:	04449703          	lh	a4,68(s1)
    8000611e:	478d                	li	a5,3
    80006120:	00f71763          	bne	a4,a5,8000612e <sys_open+0x5e>
    80006124:	0464d703          	lhu	a4,70(s1)
    80006128:	47a5                	li	a5,9
    8000612a:	0ae7ee63          	bltu	a5,a4,800061e6 <sys_open+0x116>
    8000612e:	f14a                	sd	s2,160(sp)
    iunlockput(ip);
    end_op();
    return -1;
  }

  if((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0){
    80006130:	eddfe0ef          	jal	8000500c <filealloc>
    80006134:	892a                	mv	s2,a0
    80006136:	c561                	beqz	a0,800061fe <sys_open+0x12e>
    80006138:	ed4e                	sd	s3,152(sp)
    8000613a:	a47ff0ef          	jal	80005b80 <fdalloc>
    8000613e:	89aa                	mv	s3,a0
    80006140:	0a054b63          	bltz	a0,800061f6 <sys_open+0x126>
    iunlockput(ip);
    end_op();
    return -1;
  }

  if(ip->type == T_DEVICE){
    80006144:	04449703          	lh	a4,68(s1)
    80006148:	478d                	li	a5,3
    8000614a:	0cf70363          	beq	a4,a5,80006210 <sys_open+0x140>
    f->type = FD_DEVICE;
    f->major = ip->major;
  } else {
    f->type = FD_INODE;
    8000614e:	4789                	li	a5,2
    80006150:	00f92023          	sw	a5,0(s2)
    f->off = 0;
    80006154:	02092023          	sw	zero,32(s2)
  }
  f->ip = ip;
    80006158:	00993c23          	sd	s1,24(s2)
  f->readable = !(omode & O_WRONLY);
    8000615c:	f4c42783          	lw	a5,-180(s0)
    80006160:	0017f713          	andi	a4,a5,1
    80006164:	00174713          	xori	a4,a4,1
    80006168:	00e90423          	sb	a4,8(s2)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    8000616c:	0037f713          	andi	a4,a5,3
    80006170:	00e03733          	snez	a4,a4
    80006174:	00e904a3          	sb	a4,9(s2)

  if((omode & O_TRUNC) && ip->type == T_FILE){
    80006178:	4007f793          	andi	a5,a5,1024
    8000617c:	c791                	beqz	a5,80006188 <sys_open+0xb8>
    8000617e:	04449703          	lh	a4,68(s1)
    80006182:	4789                	li	a5,2
    80006184:	08f70d63          	beq	a4,a5,8000621e <sys_open+0x14e>
    itrunc(ip);
  }

  iunlock(ip);
    80006188:	8526                	mv	a0,s1
    8000618a:	8f0fe0ef          	jal	8000427a <iunlock>
  end_op();
    8000618e:	adffe0ef          	jal	80004c6c <end_op>

  return fd;
    80006192:	854e                	mv	a0,s3
    80006194:	74aa                	ld	s1,168(sp)
    80006196:	790a                	ld	s2,160(sp)
    80006198:	69ea                	ld	s3,152(sp)
}
    8000619a:	70ea                	ld	ra,184(sp)
    8000619c:	744a                	ld	s0,176(sp)
    8000619e:	6129                	addi	sp,sp,192
    800061a0:	8082                	ret
      end_op();
    800061a2:	acbfe0ef          	jal	80004c6c <end_op>
      return -1;
    800061a6:	557d                	li	a0,-1
    800061a8:	74aa                	ld	s1,168(sp)
    800061aa:	bfc5                	j	8000619a <sys_open+0xca>
    if((ip = namei(path)) == 0){
    800061ac:	f5040513          	addi	a0,s0,-176
    800061b0:	84bfe0ef          	jal	800049fa <namei>
    800061b4:	84aa                	mv	s1,a0
    800061b6:	c11d                	beqz	a0,800061dc <sys_open+0x10c>
    ilock(ip);
    800061b8:	814fe0ef          	jal	800041cc <ilock>
    if(ip->type == T_DIR && omode != O_RDONLY){
    800061bc:	04449703          	lh	a4,68(s1)
    800061c0:	4785                	li	a5,1
    800061c2:	f4f71ce3          	bne	a4,a5,8000611a <sys_open+0x4a>
    800061c6:	f4c42783          	lw	a5,-180(s0)
    800061ca:	d3b5                	beqz	a5,8000612e <sys_open+0x5e>
      iunlockput(ip);
    800061cc:	8526                	mv	a0,s1
    800061ce:	a0afe0ef          	jal	800043d8 <iunlockput>
      end_op();
    800061d2:	a9bfe0ef          	jal	80004c6c <end_op>
      return -1;
    800061d6:	557d                	li	a0,-1
    800061d8:	74aa                	ld	s1,168(sp)
    800061da:	b7c1                	j	8000619a <sys_open+0xca>
      end_op();
    800061dc:	a91fe0ef          	jal	80004c6c <end_op>
      return -1;
    800061e0:	557d                	li	a0,-1
    800061e2:	74aa                	ld	s1,168(sp)
    800061e4:	bf5d                	j	8000619a <sys_open+0xca>
    iunlockput(ip);
    800061e6:	8526                	mv	a0,s1
    800061e8:	9f0fe0ef          	jal	800043d8 <iunlockput>
    end_op();
    800061ec:	a81fe0ef          	jal	80004c6c <end_op>
    return -1;
    800061f0:	557d                	li	a0,-1
    800061f2:	74aa                	ld	s1,168(sp)
    800061f4:	b75d                	j	8000619a <sys_open+0xca>
      fileclose(f);
    800061f6:	854a                	mv	a0,s2
    800061f8:	eb9fe0ef          	jal	800050b0 <fileclose>
    800061fc:	69ea                	ld	s3,152(sp)
    iunlockput(ip);
    800061fe:	8526                	mv	a0,s1
    80006200:	9d8fe0ef          	jal	800043d8 <iunlockput>
    end_op();
    80006204:	a69fe0ef          	jal	80004c6c <end_op>
    return -1;
    80006208:	557d                	li	a0,-1
    8000620a:	74aa                	ld	s1,168(sp)
    8000620c:	790a                	ld	s2,160(sp)
    8000620e:	b771                	j	8000619a <sys_open+0xca>
    f->type = FD_DEVICE;
    80006210:	00e92023          	sw	a4,0(s2)
    f->major = ip->major;
    80006214:	04649783          	lh	a5,70(s1)
    80006218:	02f91223          	sh	a5,36(s2)
    8000621c:	bf35                	j	80006158 <sys_open+0x88>
    itrunc(ip);
    8000621e:	8526                	mv	a0,s1
    80006220:	89afe0ef          	jal	800042ba <itrunc>
    80006224:	b795                	j	80006188 <sys_open+0xb8>

0000000080006226 <sys_mkdir>:

uint64
sys_mkdir(void)
{
    80006226:	7175                	addi	sp,sp,-144
    80006228:	e506                	sd	ra,136(sp)
    8000622a:	e122                	sd	s0,128(sp)
    8000622c:	0900                	addi	s0,sp,144
  char path[MAXPATH];
  struct inode *ip;

  begin_op();
    8000622e:	9cffe0ef          	jal	80004bfc <begin_op>
  if(argstr(0, path, MAXPATH) < 0 || (ip = create(path, T_DIR, 0, 0)) == 0){
    80006232:	08000613          	li	a2,128
    80006236:	f7040593          	addi	a1,s0,-144
    8000623a:	4501                	li	a0,0
    8000623c:	e7efd0ef          	jal	800038ba <argstr>
    80006240:	02054363          	bltz	a0,80006266 <sys_mkdir+0x40>
    80006244:	4681                	li	a3,0
    80006246:	4601                	li	a2,0
    80006248:	4585                	li	a1,1
    8000624a:	f7040513          	addi	a0,s0,-144
    8000624e:	973ff0ef          	jal	80005bc0 <create>
    80006252:	c911                	beqz	a0,80006266 <sys_mkdir+0x40>
    end_op();
    return -1;
  }
  iunlockput(ip);
    80006254:	984fe0ef          	jal	800043d8 <iunlockput>
  end_op();
    80006258:	a15fe0ef          	jal	80004c6c <end_op>
  return 0;
    8000625c:	4501                	li	a0,0
}
    8000625e:	60aa                	ld	ra,136(sp)
    80006260:	640a                	ld	s0,128(sp)
    80006262:	6149                	addi	sp,sp,144
    80006264:	8082                	ret
    end_op();
    80006266:	a07fe0ef          	jal	80004c6c <end_op>
    return -1;
    8000626a:	557d                	li	a0,-1
    8000626c:	bfcd                	j	8000625e <sys_mkdir+0x38>

000000008000626e <sys_mknod>:

uint64
sys_mknod(void)
{
    8000626e:	7135                	addi	sp,sp,-160
    80006270:	ed06                	sd	ra,152(sp)
    80006272:	e922                	sd	s0,144(sp)
    80006274:	1100                	addi	s0,sp,160
  struct inode *ip;
  char path[MAXPATH];
  int major, minor;

  begin_op();
    80006276:	987fe0ef          	jal	80004bfc <begin_op>
  argint(1, &major);
    8000627a:	f6c40593          	addi	a1,s0,-148
    8000627e:	4505                	li	a0,1
    80006280:	e02fd0ef          	jal	80003882 <argint>
  argint(2, &minor);
    80006284:	f6840593          	addi	a1,s0,-152
    80006288:	4509                	li	a0,2
    8000628a:	df8fd0ef          	jal	80003882 <argint>
  if((argstr(0, path, MAXPATH)) < 0 ||
    8000628e:	08000613          	li	a2,128
    80006292:	f7040593          	addi	a1,s0,-144
    80006296:	4501                	li	a0,0
    80006298:	e22fd0ef          	jal	800038ba <argstr>
    8000629c:	02054563          	bltz	a0,800062c6 <sys_mknod+0x58>
     (ip = create(path, T_DEVICE, major, minor)) == 0){
    800062a0:	f6841683          	lh	a3,-152(s0)
    800062a4:	f6c41603          	lh	a2,-148(s0)
    800062a8:	458d                	li	a1,3
    800062aa:	f7040513          	addi	a0,s0,-144
    800062ae:	913ff0ef          	jal	80005bc0 <create>
  if((argstr(0, path, MAXPATH)) < 0 ||
    800062b2:	c911                	beqz	a0,800062c6 <sys_mknod+0x58>
    end_op();
    return -1;
  }
  iunlockput(ip);
    800062b4:	924fe0ef          	jal	800043d8 <iunlockput>
  end_op();
    800062b8:	9b5fe0ef          	jal	80004c6c <end_op>
  return 0;
    800062bc:	4501                	li	a0,0
}
    800062be:	60ea                	ld	ra,152(sp)
    800062c0:	644a                	ld	s0,144(sp)
    800062c2:	610d                	addi	sp,sp,160
    800062c4:	8082                	ret
    end_op();
    800062c6:	9a7fe0ef          	jal	80004c6c <end_op>
    return -1;
    800062ca:	557d                	li	a0,-1
    800062cc:	bfcd                	j	800062be <sys_mknod+0x50>

00000000800062ce <sys_chdir>:

uint64
sys_chdir(void)
{
    800062ce:	7135                	addi	sp,sp,-160
    800062d0:	ed06                	sd	ra,152(sp)
    800062d2:	e922                	sd	s0,144(sp)
    800062d4:	e14a                	sd	s2,128(sp)
    800062d6:	1100                	addi	s0,sp,160
  char path[MAXPATH];
  struct inode *ip;
  struct proc *p = myproc();
    800062d8:	d86fc0ef          	jal	8000285e <myproc>
    800062dc:	892a                	mv	s2,a0
  
  begin_op();
    800062de:	91ffe0ef          	jal	80004bfc <begin_op>
  if(argstr(0, path, MAXPATH) < 0 || (ip = namei(path)) == 0){
    800062e2:	08000613          	li	a2,128
    800062e6:	f6040593          	addi	a1,s0,-160
    800062ea:	4501                	li	a0,0
    800062ec:	dcefd0ef          	jal	800038ba <argstr>
    800062f0:	04054363          	bltz	a0,80006336 <sys_chdir+0x68>
    800062f4:	e526                	sd	s1,136(sp)
    800062f6:	f6040513          	addi	a0,s0,-160
    800062fa:	f00fe0ef          	jal	800049fa <namei>
    800062fe:	84aa                	mv	s1,a0
    80006300:	c915                	beqz	a0,80006334 <sys_chdir+0x66>
    end_op();
    return -1;
  }
  ilock(ip);
    80006302:	ecbfd0ef          	jal	800041cc <ilock>
  if(ip->type != T_DIR){
    80006306:	04449703          	lh	a4,68(s1)
    8000630a:	4785                	li	a5,1
    8000630c:	02f71963          	bne	a4,a5,8000633e <sys_chdir+0x70>
    iunlockput(ip);
    end_op();
    return -1;
  }
  iunlock(ip);
    80006310:	8526                	mv	a0,s1
    80006312:	f69fd0ef          	jal	8000427a <iunlock>
  iput(p->cwd);
    80006316:	15093503          	ld	a0,336(s2)
    8000631a:	834fe0ef          	jal	8000434e <iput>
  end_op();
    8000631e:	94ffe0ef          	jal	80004c6c <end_op>
  p->cwd = ip;
    80006322:	14993823          	sd	s1,336(s2)
  return 0;
    80006326:	4501                	li	a0,0
    80006328:	64aa                	ld	s1,136(sp)
}
    8000632a:	60ea                	ld	ra,152(sp)
    8000632c:	644a                	ld	s0,144(sp)
    8000632e:	690a                	ld	s2,128(sp)
    80006330:	610d                	addi	sp,sp,160
    80006332:	8082                	ret
    80006334:	64aa                	ld	s1,136(sp)
    end_op();
    80006336:	937fe0ef          	jal	80004c6c <end_op>
    return -1;
    8000633a:	557d                	li	a0,-1
    8000633c:	b7fd                	j	8000632a <sys_chdir+0x5c>
    iunlockput(ip);
    8000633e:	8526                	mv	a0,s1
    80006340:	898fe0ef          	jal	800043d8 <iunlockput>
    end_op();
    80006344:	929fe0ef          	jal	80004c6c <end_op>
    return -1;
    80006348:	557d                	li	a0,-1
    8000634a:	64aa                	ld	s1,136(sp)
    8000634c:	bff9                	j	8000632a <sys_chdir+0x5c>

000000008000634e <sys_exec>:

uint64
sys_exec(void)
{
    8000634e:	7105                	addi	sp,sp,-480
    80006350:	ef86                	sd	ra,472(sp)
    80006352:	eba2                	sd	s0,464(sp)
    80006354:	1380                	addi	s0,sp,480

  char path[MAXPATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  argaddr(1, &uargv);
    80006356:	e2840593          	addi	a1,s0,-472
    8000635a:	4505                	li	a0,1
    8000635c:	d42fd0ef          	jal	8000389e <argaddr>
  // 读取第 1 个参数：user 空间里的 path 字符串
  if(argstr(0, path, MAXPATH) < 0) {
    80006360:	08000613          	li	a2,128
    80006364:	f3040593          	addi	a1,s0,-208
    80006368:	4501                	li	a0,0
    8000636a:	d50fd0ef          	jal	800038ba <argstr>
    8000636e:	0c054663          	bltz	a0,8000643a <sys_exec+0xec>
    80006372:	e7a6                	sd	s1,456(sp)
    80006374:	e3ca                	sd	s2,448(sp)
    80006376:	ff4e                	sd	s3,440(sp)
    80006378:	fb52                	sd	s4,432(sp)
    8000637a:	f756                	sd	s5,424(sp)
    8000637c:	f35a                	sd	s6,416(sp)
    8000637e:	ef5e                	sd	s7,408(sp)
    80006380:	eb62                	sd	s8,400(sp)
    printf("[sys_exec] argstr(0, path) failed\n");
    return -1;
  }
  // printf("[sys_exec] path = '%s'\n", path);

  memset(argv, 0, sizeof(argv));
    80006382:	e3040c13          	addi	s8,s0,-464
    80006386:	10000613          	li	a2,256
    8000638a:	4581                	li	a1,0
    8000638c:	8562                	mv	a0,s8
    8000638e:	f55fa0ef          	jal	800012e2 <memset>


  // 从用户栈中把 argv 数组挨个取出来复制到内核
  for(i = 0; ; i++){
    if(i >= NELEM(argv)){
    80006392:	84e2                	mv	s1,s8
  memset(argv, 0, sizeof(argv));
    80006394:	8a62                	mv	s4,s8
    80006396:	4981                	li	s3,0
  for(i = 0; ; i++){
    80006398:	4901                	li	s2,0
      printf("[sys_exec] too many args, i=%d >= MAXARG\n", i);
      goto bad;
    }

    // 先从 uargv[i] 取出用户态的 char* 指针
    if(fetchaddr(uargv + sizeof(uint64)*i, (uint64*)&uarg) < 0){
    8000639a:	e2040a93          	addi	s5,s0,-480
      printf("[sys_exec] kalloc for argv[%d] failed\n", i);
      goto bad;
    }

    // 把用户态的字符串拷到内核
    if(fetchstr(uarg, argv[i], PGSIZE) < 0){
    8000639e:	6b05                	lui	s6,0x1
    if(i >= NELEM(argv)){
    800063a0:	02000b93          	li	s7,32
    if(fetchaddr(uargv + sizeof(uint64)*i, (uint64*)&uarg) < 0){
    800063a4:	85d6                	mv	a1,s5
    800063a6:	e2843503          	ld	a0,-472(s0)
    800063aa:	954e                	add	a0,a0,s3
    800063ac:	c4cfd0ef          	jal	800037f8 <fetchaddr>
    800063b0:	08054d63          	bltz	a0,8000644a <sys_exec+0xfc>
    if(uarg == 0){
    800063b4:	e2043783          	ld	a5,-480(s0)
    800063b8:	c7c5                	beqz	a5,80006460 <sys_exec+0x112>
    argv[i] = kalloc();
    800063ba:	d9bfa0ef          	jal	80001154 <kalloc>
    800063be:	85aa                	mv	a1,a0
    800063c0:	00aa3023          	sd	a0,0(s4)
    if(argv[i] == 0){
    800063c4:	0e050363          	beqz	a0,800064aa <sys_exec+0x15c>
    if(fetchstr(uarg, argv[i], PGSIZE) < 0){
    800063c8:	865a                	mv	a2,s6
    800063ca:	e2043503          	ld	a0,-480(s0)
    800063ce:	c74fd0ef          	jal	80003842 <fetchstr>
    800063d2:	0e054463          	bltz	a0,800064ba <sys_exec+0x16c>
  for(i = 0; ; i++){
    800063d6:	2905                	addiw	s2,s2,1
    if(i >= NELEM(argv)){
    800063d8:	09a1                	addi	s3,s3,8
    800063da:	0a21                	addi	s4,s4,8
    800063dc:	fd7914e3          	bne	s2,s7,800063a4 <sys_exec+0x56>
      printf("[sys_exec] too many args, i=%d >= MAXARG\n", i);
    800063e0:	02000593          	li	a1,32
    800063e4:	00003517          	auipc	a0,0x3
    800063e8:	2e450513          	addi	a0,a0,740 # 800096c8 <etext+0x16c8>
    800063ec:	b30fa0ef          	jal	8000071c <printf>

  // printf("[sys_exec] returning %d\n", ret);
  return ret;

bad:
  printf("[sys_exec] bad path, cleaning up argv and returning -1\n");
    800063f0:	00003517          	auipc	a0,0x3
    800063f4:	40050513          	addi	a0,a0,1024 # 800097f0 <etext+0x17f0>
    800063f8:	b24fa0ef          	jal	8000071c <printf>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++){
    800063fc:	4901                	li	s2,0
    printf("[sys_exec] kfree argv[%d] (during error)\n", i);
    800063fe:	00003a17          	auipc	s4,0x3
    80006402:	42aa0a13          	addi	s4,s4,1066 # 80009828 <etext+0x1828>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++){
    80006406:	02000993          	li	s3,32
    8000640a:	609c                	ld	a5,0(s1)
    8000640c:	0e078263          	beqz	a5,800064f0 <sys_exec+0x1a2>
    printf("[sys_exec] kfree argv[%d] (during error)\n", i);
    80006410:	85ca                	mv	a1,s2
    80006412:	8552                	mv	a0,s4
    80006414:	b08fa0ef          	jal	8000071c <printf>
    kfree(argv[i]);
    80006418:	6088                	ld	a0,0(s1)
    8000641a:	be3fa0ef          	jal	80000ffc <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++){
    8000641e:	2905                	addiw	s2,s2,1
    80006420:	04a1                	addi	s1,s1,8
    80006422:	ff3914e3          	bne	s2,s3,8000640a <sys_exec+0xbc>
  }
  return -1;
    80006426:	557d                	li	a0,-1
    80006428:	64be                	ld	s1,456(sp)
    8000642a:	691e                	ld	s2,448(sp)
    8000642c:	79fa                	ld	s3,440(sp)
    8000642e:	7a5a                	ld	s4,432(sp)
    80006430:	7aba                	ld	s5,424(sp)
    80006432:	7b1a                	ld	s6,416(sp)
    80006434:	6bfa                	ld	s7,408(sp)
    80006436:	6c5a                	ld	s8,400(sp)
    80006438:	a0e9                	j	80006502 <sys_exec+0x1b4>
    printf("[sys_exec] argstr(0, path) failed\n");
    8000643a:	00003517          	auipc	a0,0x3
    8000643e:	26650513          	addi	a0,a0,614 # 800096a0 <etext+0x16a0>
    80006442:	adafa0ef          	jal	8000071c <printf>
    return -1;
    80006446:	557d                	li	a0,-1
    80006448:	a86d                	j	80006502 <sys_exec+0x1b4>
      printf("[sys_exec] fetchaddr failed at i=%d, addr=0x%p\n",
    8000644a:	e2843603          	ld	a2,-472(s0)
    8000644e:	964e                	add	a2,a2,s3
    80006450:	85ca                	mv	a1,s2
    80006452:	00003517          	auipc	a0,0x3
    80006456:	2a650513          	addi	a0,a0,678 # 800096f8 <etext+0x16f8>
    8000645a:	ac2fa0ef          	jal	8000071c <printf>
      goto bad;
    8000645e:	bf49                	j	800063f0 <sys_exec+0xa2>
      printf("[sys_exec] argv[%d] = NULL (end of argv)\n", i);
    80006460:	85ca                	mv	a1,s2
    80006462:	00003517          	auipc	a0,0x3
    80006466:	2c650513          	addi	a0,a0,710 # 80009728 <etext+0x1728>
    8000646a:	ab2fa0ef          	jal	8000071c <printf>
      argv[i] = 0;
    8000646e:	e3040593          	addi	a1,s0,-464
    80006472:	090e                	slli	s2,s2,0x3
    80006474:	992e                	add	s2,s2,a1
    80006476:	00093023          	sd	zero,0(s2)
  int ret = kexec(path, argv);
    8000647a:	f3040513          	addi	a0,s0,-208
    8000647e:	a76ff0ef          	jal	800056f4 <kexec>
    80006482:	892a                	mv	s2,a0
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++){
    80006484:	100c0c13          	addi	s8,s8,256
    80006488:	6088                	ld	a0,0(s1)
    8000648a:	c511                	beqz	a0,80006496 <sys_exec+0x148>
    kfree(argv[i]);
    8000648c:	b71fa0ef          	jal	80000ffc <kfree>
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++){
    80006490:	04a1                	addi	s1,s1,8
    80006492:	ff849be3          	bne	s1,s8,80006488 <sys_exec+0x13a>
  return ret;
    80006496:	854a                	mv	a0,s2
    80006498:	64be                	ld	s1,456(sp)
    8000649a:	691e                	ld	s2,448(sp)
    8000649c:	79fa                	ld	s3,440(sp)
    8000649e:	7a5a                	ld	s4,432(sp)
    800064a0:	7aba                	ld	s5,424(sp)
    800064a2:	7b1a                	ld	s6,416(sp)
    800064a4:	6bfa                	ld	s7,408(sp)
    800064a6:	6c5a                	ld	s8,400(sp)
    800064a8:	a8a9                	j	80006502 <sys_exec+0x1b4>
      printf("[sys_exec] kalloc for argv[%d] failed\n", i);
    800064aa:	85ca                	mv	a1,s2
    800064ac:	00003517          	auipc	a0,0x3
    800064b0:	2ac50513          	addi	a0,a0,684 # 80009758 <etext+0x1758>
    800064b4:	a68fa0ef          	jal	8000071c <printf>
      goto bad;
    800064b8:	bf25                	j	800063f0 <sys_exec+0xa2>
      printf("[sys_exec] fetchstr failed for argv[%d] (uarg=0x%p)\n", i, uarg);
    800064ba:	e2043603          	ld	a2,-480(s0)
    800064be:	85ca                	mv	a1,s2
    800064c0:	00003517          	auipc	a0,0x3
    800064c4:	2c050513          	addi	a0,a0,704 # 80009780 <etext+0x1780>
    800064c8:	a54fa0ef          	jal	8000071c <printf>
      printf("[sys_exec] p->sz = 0x%p\n", myproc()->sz);
    800064cc:	b92fc0ef          	jal	8000285e <myproc>
    800064d0:	652c                	ld	a1,72(a0)
    800064d2:	00003517          	auipc	a0,0x3
    800064d6:	2e650513          	addi	a0,a0,742 # 800097b8 <etext+0x17b8>
    800064da:	a42fa0ef          	jal	8000071c <printf>
  printf("[sys_exec] uarg = 0x%p\n", uarg); 
    800064de:	e2043583          	ld	a1,-480(s0)
    800064e2:	00003517          	auipc	a0,0x3
    800064e6:	2f650513          	addi	a0,a0,758 # 800097d8 <etext+0x17d8>
    800064ea:	a32fa0ef          	jal	8000071c <printf>
      goto bad;
    800064ee:	b709                	j	800063f0 <sys_exec+0xa2>
  return -1;
    800064f0:	557d                	li	a0,-1
    800064f2:	64be                	ld	s1,456(sp)
    800064f4:	691e                	ld	s2,448(sp)
    800064f6:	79fa                	ld	s3,440(sp)
    800064f8:	7a5a                	ld	s4,432(sp)
    800064fa:	7aba                	ld	s5,424(sp)
    800064fc:	7b1a                	ld	s6,416(sp)
    800064fe:	6bfa                	ld	s7,408(sp)
    80006500:	6c5a                	ld	s8,400(sp)
}
    80006502:	60fe                	ld	ra,472(sp)
    80006504:	645e                	ld	s0,464(sp)
    80006506:	613d                	addi	sp,sp,480
    80006508:	8082                	ret

000000008000650a <sys_pipe>:



uint64
sys_pipe(void)
{
    8000650a:	7139                	addi	sp,sp,-64
    8000650c:	fc06                	sd	ra,56(sp)
    8000650e:	f822                	sd	s0,48(sp)
    80006510:	f426                	sd	s1,40(sp)
    80006512:	0080                	addi	s0,sp,64
  uint64 fdarray; // user pointer to array of two integers
  struct file *rf, *wf;
  int fd0, fd1;
  struct proc *p = myproc();
    80006514:	b4afc0ef          	jal	8000285e <myproc>
    80006518:	84aa                	mv	s1,a0

  argaddr(0, &fdarray);
    8000651a:	fd840593          	addi	a1,s0,-40
    8000651e:	4501                	li	a0,0
    80006520:	b7efd0ef          	jal	8000389e <argaddr>
  if(pipealloc(&rf, &wf) < 0)
    80006524:	fc840593          	addi	a1,s0,-56
    80006528:	fd040513          	addi	a0,s0,-48
    8000652c:	ea3fe0ef          	jal	800053ce <pipealloc>
    return -1;
    80006530:	57fd                	li	a5,-1
  if(pipealloc(&rf, &wf) < 0)
    80006532:	0a054763          	bltz	a0,800065e0 <sys_pipe+0xd6>
  fd0 = -1;
    80006536:	fcf42223          	sw	a5,-60(s0)
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
    8000653a:	fd043503          	ld	a0,-48(s0)
    8000653e:	e42ff0ef          	jal	80005b80 <fdalloc>
    80006542:	fca42223          	sw	a0,-60(s0)
    80006546:	08054463          	bltz	a0,800065ce <sys_pipe+0xc4>
    8000654a:	fc843503          	ld	a0,-56(s0)
    8000654e:	e32ff0ef          	jal	80005b80 <fdalloc>
    80006552:	fca42023          	sw	a0,-64(s0)
    80006556:	06054263          	bltz	a0,800065ba <sys_pipe+0xb0>
      p->ofile[fd0] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  if(copyout(p->pagetable, fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    8000655a:	4691                	li	a3,4
    8000655c:	fc440613          	addi	a2,s0,-60
    80006560:	fd843583          	ld	a1,-40(s0)
    80006564:	68a8                	ld	a0,80(s1)
    80006566:	fadfb0ef          	jal	80002512 <copyout>
    8000656a:	00054e63          	bltz	a0,80006586 <sys_pipe+0x7c>
     copyout(p->pagetable, fdarray+sizeof(fd0), (char *)&fd1, sizeof(fd1)) < 0){
    8000656e:	4691                	li	a3,4
    80006570:	fc040613          	addi	a2,s0,-64
    80006574:	fd843583          	ld	a1,-40(s0)
    80006578:	95b6                	add	a1,a1,a3
    8000657a:	68a8                	ld	a0,80(s1)
    8000657c:	f97fb0ef          	jal	80002512 <copyout>
    p->ofile[fd1] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  return 0;
    80006580:	4781                	li	a5,0
  if(copyout(p->pagetable, fdarray, (char*)&fd0, sizeof(fd0)) < 0 ||
    80006582:	04055f63          	bgez	a0,800065e0 <sys_pipe+0xd6>
    p->ofile[fd0] = 0;
    80006586:	fc442783          	lw	a5,-60(s0)
    8000658a:	078e                	slli	a5,a5,0x3
    8000658c:	0d078793          	addi	a5,a5,208
    80006590:	97a6                	add	a5,a5,s1
    80006592:	0007b023          	sd	zero,0(a5)
    p->ofile[fd1] = 0;
    80006596:	fc042783          	lw	a5,-64(s0)
    8000659a:	078e                	slli	a5,a5,0x3
    8000659c:	0d078793          	addi	a5,a5,208
    800065a0:	97a6                	add	a5,a5,s1
    800065a2:	0007b023          	sd	zero,0(a5)
    fileclose(rf);
    800065a6:	fd043503          	ld	a0,-48(s0)
    800065aa:	b07fe0ef          	jal	800050b0 <fileclose>
    fileclose(wf);
    800065ae:	fc843503          	ld	a0,-56(s0)
    800065b2:	afffe0ef          	jal	800050b0 <fileclose>
    return -1;
    800065b6:	57fd                	li	a5,-1
    800065b8:	a025                	j	800065e0 <sys_pipe+0xd6>
    if(fd0 >= 0)
    800065ba:	fc442783          	lw	a5,-60(s0)
    800065be:	0007c863          	bltz	a5,800065ce <sys_pipe+0xc4>
      p->ofile[fd0] = 0;
    800065c2:	078e                	slli	a5,a5,0x3
    800065c4:	0d078793          	addi	a5,a5,208
    800065c8:	97a6                	add	a5,a5,s1
    800065ca:	0007b023          	sd	zero,0(a5)
    fileclose(rf);
    800065ce:	fd043503          	ld	a0,-48(s0)
    800065d2:	adffe0ef          	jal	800050b0 <fileclose>
    fileclose(wf);
    800065d6:	fc843503          	ld	a0,-56(s0)
    800065da:	ad7fe0ef          	jal	800050b0 <fileclose>
    return -1;
    800065de:	57fd                	li	a5,-1
}
    800065e0:	853e                	mv	a0,a5
    800065e2:	70e2                	ld	ra,56(sp)
    800065e4:	7442                	ld	s0,48(sp)
    800065e6:	74a2                	ld	s1,40(sp)
    800065e8:	6121                	addi	sp,sp,64
    800065ea:	8082                	ret
    800065ec:	0000                	unimp
	...

00000000800065f0 <kernelvec>:
.globl load_context_start_time
.globl load_context_end_time
.align 4
kernelvec:

addi sp,sp,-256
    800065f0:	7111                	addi	sp,sp,-256

sd t0,32(sp)
    800065f2:	f016                	sd	t0,32(sp)
sd t1,40(sp)
    800065f4:	f41a                	sd	t1,40(sp)

csrr t0,time 
    800065f6:	c01022f3          	rdtime	t0
la t1,interrupt_start_time
    800065fa:	00003317          	auipc	t1,0x3
    800065fe:	58630313          	addi	t1,t1,1414 # 80009b80 <interrupt_start_time>
sd t0,0(t1)
    80006602:	00533023          	sd	t0,0(t1)

csrr t0,time 
    80006606:	c01022f3          	rdtime	t0
la t1,save_context_start_time
    8000660a:	00003317          	auipc	t1,0x3
    8000660e:	56630313          	addi	t1,t1,1382 # 80009b70 <save_context_start_time>
sd t0,0(t1)
    80006612:	00533023          	sd	t0,0(t1)

# caller saved registers
sd ra,0(sp)
    80006616:	e006                	sd	ra,0(sp)
sd gp,16(sp)
    80006618:	e80e                	sd	gp,16(sp)
sd tp,24(sp)
    8000661a:	ec12                	sd	tp,24(sp)
sd t2,48(sp)
    8000661c:	f81e                	sd	t2,48(sp)
sd a0,72(sp)
    8000661e:	e4aa                	sd	a0,72(sp)
sd a1,80(sp)
    80006620:	e8ae                	sd	a1,80(sp)
sd a2,88(sp)
    80006622:	ecb2                	sd	a2,88(sp)
sd a3,96(sp)
    80006624:	f0b6                	sd	a3,96(sp)
sd a4,104(sp)
    80006626:	f4ba                	sd	a4,104(sp)
sd a5,112(sp)
    80006628:	f8be                	sd	a5,112(sp)
sd a6,120(sp)
    8000662a:	fcc2                	sd	a6,120(sp)
sd a7,128(sp)
    8000662c:	e146                	sd	a7,128(sp)
sd t3,216(sp)
    8000662e:	edf2                	sd	t3,216(sp)
sd t4,224(sp)
    80006630:	f1f6                	sd	t4,224(sp)
sd t5,232(sp)
    80006632:	f5fa                	sd	t5,232(sp)
sd t6,240(sp)
    80006634:	f9fe                	sd	t6,240(sp)

csrr t0,time
    80006636:	c01022f3          	rdtime	t0
la t1,save_context_end_time
    8000663a:	00003317          	auipc	t1,0x3
    8000663e:	52e30313          	addi	t1,t1,1326 # 80009b68 <save_context_end_time>
sd t0,0(t1)
    80006642:	00533023          	sd	t0,0(t1)

call kerneltrap
    80006646:	f05fc0ef          	jal	8000354a <kerneltrap>

csrr t0,time
    8000664a:	c01022f3          	rdtime	t0
la t1,load_context_start_time
    8000664e:	00003317          	auipc	t1,0x3
    80006652:	51230313          	addi	t1,t1,1298 # 80009b60 <load_context_start_time>
sd t0,0(t1)
    80006656:	00533023          	sd	t0,0(t1)

# restore caller saved registers
ld ra,0(sp)
    8000665a:	6082                	ld	ra,0(sp)
ld gp,16(sp)
    8000665c:	61c2                	ld	gp,16(sp)
ld t2,48(sp)
    8000665e:	73c2                	ld	t2,48(sp)
ld a0,72(sp)
    80006660:	6526                	ld	a0,72(sp)
ld a1,80(sp)
    80006662:	65c6                	ld	a1,80(sp)
ld a2,88(sp)
    80006664:	6666                	ld	a2,88(sp)
ld a3,96(sp)
    80006666:	7686                	ld	a3,96(sp)
ld a4,104(sp)
    80006668:	7726                	ld	a4,104(sp)
ld a5,112(sp)
    8000666a:	77c6                	ld	a5,112(sp)
ld a6,120(sp)
    8000666c:	7866                	ld	a6,120(sp)
ld a7,128(sp)
    8000666e:	688a                	ld	a7,128(sp)
ld t3,216(sp)
    80006670:	6e6e                	ld	t3,216(sp)
ld t4,224(sp)
    80006672:	7e8e                	ld	t4,224(sp)
ld t5,232(sp)
    80006674:	7f2e                	ld	t5,232(sp)
ld t6,240(sp)
    80006676:	7fce                	ld	t6,240(sp)

csrr t0,time
    80006678:	c01022f3          	rdtime	t0
la t1,load_context_end_time
    8000667c:	00003317          	auipc	t1,0x3
    80006680:	4dc30313          	addi	t1,t1,1244 # 80009b58 <load_context_end_time>
sd t0,0(t1)
    80006684:	00533023          	sd	t0,0(t1)

csrr t0,time
    80006688:	c01022f3          	rdtime	t0
la t1,interrupt_end_time
    8000668c:	00003317          	auipc	t1,0x3
    80006690:	4ec30313          	addi	t1,t1,1260 # 80009b78 <interrupt_end_time>
sd t0,0(t1)
    80006694:	00533023          	sd	t0,0(t1)

ld t0,32(sp)
    80006698:	7282                	ld	t0,32(sp)
ld t1,40(sp)
    8000669a:	7322                	ld	t1,40(sp)

addi sp,sp,256
    8000669c:	6111                	addi	sp,sp,256

sret
    8000669e:	10200073          	sret
    800066a2:	00000013          	nop
    800066a6:	00000013          	nop
    800066aa:	00000013          	nop

00000000800066ae <plicinit>:

//
// the riscv Platform Level Interrupt Controller (PLIC).
//

void plicinit(void) {
    800066ae:	1141                	addi	sp,sp,-16
    800066b0:	e406                	sd	ra,8(sp)
    800066b2:	e022                	sd	s0,0(sp)
    800066b4:	0800                	addi	s0,sp,16
  printf("PLIC init called\n");
    800066b6:	00003517          	auipc	a0,0x3
    800066ba:	1a250513          	addi	a0,a0,418 # 80009858 <etext+0x1858>
    800066be:	85efa0ef          	jal	8000071c <printf>
  // set desired IRQ priorities non-zero (otherwise disabled).
  *(uint32 *)(PLIC + UART0_IRQ * 4) = 1;
    800066c2:	0c000737          	lui	a4,0xc000
    800066c6:	4785                	li	a5,1
    800066c8:	d71c                	sw	a5,40(a4)
  *(uint32 *)(PLIC + VIRTIO0_IRQ * 4) = 1;
    800066ca:	c35c                	sw	a5,4(a4)
}
    800066cc:	60a2                	ld	ra,8(sp)
    800066ce:	6402                	ld	s0,0(sp)
    800066d0:	0141                	addi	sp,sp,16
    800066d2:	8082                	ret

00000000800066d4 <plicinithart>:

void plicinithart(void) {
    800066d4:	1141                	addi	sp,sp,-16
    800066d6:	e406                	sd	ra,8(sp)
    800066d8:	e022                	sd	s0,0(sp)
    800066da:	0800                	addi	s0,sp,16
  printf("PLIC hart init called\n");
    800066dc:	00003517          	auipc	a0,0x3
    800066e0:	19450513          	addi	a0,a0,404 # 80009870 <etext+0x1870>
    800066e4:	838fa0ef          	jal	8000071c <printf>
  int hart =0;

  // set enable bits for this hart's S-mode
  // for the uart and virtio disk.
  *(uint32 *)PLIC_SENABLE(hart) = (1 << UART0_IRQ) | (1 << VIRTIO0_IRQ);
    800066e8:	0c0027b7          	lui	a5,0xc002
    800066ec:	40200713          	li	a4,1026
    800066f0:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>

  // set this hart's S-mode priority threshold to 0.
  *(uint32 *)PLIC_SPRIORITY(hart) = 0;
    800066f4:	0c2017b7          	lui	a5,0xc201
    800066f8:	0007a023          	sw	zero,0(a5) # c201000 <_entry-0x73dff000>
}
    800066fc:	60a2                	ld	ra,8(sp)
    800066fe:	6402                	ld	s0,0(sp)
    80006700:	0141                	addi	sp,sp,16
    80006702:	8082                	ret

0000000080006704 <plic_claim>:

// ask the PLIC what interrupt we should serve.
int plic_claim(void) {
    80006704:	1141                	addi	sp,sp,-16
    80006706:	e406                	sd	ra,8(sp)
    80006708:	e022                	sd	s0,0(sp)
    8000670a:	0800                	addi	s0,sp,16
  int hart = 0;
  int irq = *(uint32 *)PLIC_SCLAIM(hart);
    8000670c:	0c2017b7          	lui	a5,0xc201
  return irq;
}
    80006710:	43c8                	lw	a0,4(a5)
    80006712:	60a2                	ld	ra,8(sp)
    80006714:	6402                	ld	s0,0(sp)
    80006716:	0141                	addi	sp,sp,16
    80006718:	8082                	ret

000000008000671a <plic_complete>:

// tell the PLIC we've served this IRQ.
void plic_complete(int irq) {
    8000671a:	1141                	addi	sp,sp,-16
    8000671c:	e406                	sd	ra,8(sp)
    8000671e:	e022                	sd	s0,0(sp)
    80006720:	0800                	addi	s0,sp,16
  int hart = 0;
  *(uint32 *)PLIC_SCLAIM(hart) = irq;
    80006722:	0c2017b7          	lui	a5,0xc201
    80006726:	c3c8                	sw	a0,4(a5)
}
    80006728:	60a2                	ld	ra,8(sp)
    8000672a:	6402                	ld	s0,0(sp)
    8000672c:	0141                	addi	sp,sp,16
    8000672e:	8082                	ret

0000000080006730 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    80006730:	1141                	addi	sp,sp,-16
    80006732:	e406                	sd	ra,8(sp)
    80006734:	e022                	sd	s0,0(sp)
    80006736:	0800                	addi	s0,sp,16
  if(i >= NUM)
    80006738:	479d                	li	a5,7
    8000673a:	04a7ca63          	blt	a5,a0,8000678e <free_desc+0x5e>
    panic("free_desc 1");
  if(disk.free[i])
    8000673e:	00010797          	auipc	a5,0x10
    80006742:	79a78793          	addi	a5,a5,1946 # 80016ed8 <disk>
    80006746:	97aa                	add	a5,a5,a0
    80006748:	0187c783          	lbu	a5,24(a5)
    8000674c:	e7b9                	bnez	a5,8000679a <free_desc+0x6a>
    panic("free_desc 2");
  disk.desc[i].addr = 0;
    8000674e:	00451693          	slli	a3,a0,0x4
    80006752:	00010797          	auipc	a5,0x10
    80006756:	78678793          	addi	a5,a5,1926 # 80016ed8 <disk>
    8000675a:	6398                	ld	a4,0(a5)
    8000675c:	9736                	add	a4,a4,a3
    8000675e:	00073023          	sd	zero,0(a4) # c000000 <_entry-0x74000000>
  disk.desc[i].len = 0;
    80006762:	6398                	ld	a4,0(a5)
    80006764:	9736                	add	a4,a4,a3
    80006766:	00072423          	sw	zero,8(a4)
  disk.desc[i].flags = 0;
    8000676a:	00071623          	sh	zero,12(a4)
  disk.desc[i].next = 0;
    8000676e:	00071723          	sh	zero,14(a4)
  disk.free[i] = 1;
    80006772:	97aa                	add	a5,a5,a0
    80006774:	4705                	li	a4,1
    80006776:	00e78c23          	sb	a4,24(a5)
  wakeup(&disk.free[0]);
    8000677a:	00010517          	auipc	a0,0x10
    8000677e:	77650513          	addi	a0,a0,1910 # 80016ef0 <disk+0x18>
    80006782:	edcfc0ef          	jal	80002e5e <wakeup>
}
    80006786:	60a2                	ld	ra,8(sp)
    80006788:	6402                	ld	s0,0(sp)
    8000678a:	0141                	addi	sp,sp,16
    8000678c:	8082                	ret
    panic("free_desc 1");
    8000678e:	00003517          	auipc	a0,0x3
    80006792:	0fa50513          	addi	a0,a0,250 # 80009888 <etext+0x1888>
    80006796:	ab0fa0ef          	jal	80000a46 <panic>
    panic("free_desc 2");
    8000679a:	00003517          	auipc	a0,0x3
    8000679e:	0fe50513          	addi	a0,a0,254 # 80009898 <etext+0x1898>
    800067a2:	aa4fa0ef          	jal	80000a46 <panic>

00000000800067a6 <virtio_disk_init>:
{
    800067a6:	1101                	addi	sp,sp,-32
    800067a8:	ec06                	sd	ra,24(sp)
    800067aa:	e822                	sd	s0,16(sp)
    800067ac:	e426                	sd	s1,8(sp)
    800067ae:	e04a                	sd	s2,0(sp)
    800067b0:	1000                	addi	s0,sp,32
  initlock(&disk.vdisk_lock, "virtio_disk");
    800067b2:	00003597          	auipc	a1,0x3
    800067b6:	0f658593          	addi	a1,a1,246 # 800098a8 <etext+0x18a8>
    800067ba:	00011517          	auipc	a0,0x11
    800067be:	84650513          	addi	a0,a0,-1978 # 80017000 <disk+0x128>
    800067c2:	a5bfa0ef          	jal	8000121c <initlock>
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    800067c6:	100017b7          	lui	a5,0x10001
    800067ca:	4398                	lw	a4,0(a5)
    800067cc:	2701                	sext.w	a4,a4
    800067ce:	747277b7          	lui	a5,0x74727
    800067d2:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xb8d968a>
    800067d6:	14f71863          	bne	a4,a5,80006926 <virtio_disk_init+0x180>
     *R(VIRTIO_MMIO_VERSION) != 2 ||
    800067da:	100017b7          	lui	a5,0x10001
    800067de:	43dc                	lw	a5,4(a5)
    800067e0:	2781                	sext.w	a5,a5
  if(*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    800067e2:	4709                	li	a4,2
    800067e4:	14e79163          	bne	a5,a4,80006926 <virtio_disk_init+0x180>
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    800067e8:	100017b7          	lui	a5,0x10001
    800067ec:	479c                	lw	a5,8(a5)
    800067ee:	2781                	sext.w	a5,a5
     *R(VIRTIO_MMIO_VERSION) != 2 ||
    800067f0:	12e79b63          	bne	a5,a4,80006926 <virtio_disk_init+0x180>
     *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551){
    800067f4:	100017b7          	lui	a5,0x10001
    800067f8:	47d8                	lw	a4,12(a5)
    800067fa:	2701                	sext.w	a4,a4
     *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    800067fc:	554d47b7          	lui	a5,0x554d4
    80006800:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ab2baaf>
    80006804:	12f71163          	bne	a4,a5,80006926 <virtio_disk_init+0x180>
  *R(VIRTIO_MMIO_STATUS) = status;
    80006808:	100017b7          	lui	a5,0x10001
    8000680c:	0607a823          	sw	zero,112(a5) # 10001070 <_entry-0x6fffef90>
  *R(VIRTIO_MMIO_STATUS) = status;
    80006810:	4705                	li	a4,1
    80006812:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80006814:	470d                	li	a4,3
    80006816:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    80006818:	10001737          	lui	a4,0x10001
    8000681c:	4b18                	lw	a4,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    8000681e:	c7ffe6b7          	lui	a3,0xc7ffe
    80006822:	75f68693          	addi	a3,a3,1887 # ffffffffc7ffe75f <__bss_end+0xffffffff47fe7747>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    80006826:	8f75                	and	a4,a4,a3
    80006828:	100016b7          	lui	a3,0x10001
    8000682c:	d298                	sw	a4,32(a3)
  *R(VIRTIO_MMIO_STATUS) = status;
    8000682e:	472d                	li	a4,11
    80006830:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80006832:	07078793          	addi	a5,a5,112
  status = *R(VIRTIO_MMIO_STATUS);
    80006836:	439c                	lw	a5,0(a5)
    80006838:	0007891b          	sext.w	s2,a5
  if(!(status & VIRTIO_CONFIG_S_FEATURES_OK))
    8000683c:	8ba1                	andi	a5,a5,8
    8000683e:	0e078a63          	beqz	a5,80006932 <virtio_disk_init+0x18c>
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    80006842:	100017b7          	lui	a5,0x10001
    80006846:	0207a823          	sw	zero,48(a5) # 10001030 <_entry-0x6fffefd0>
  if(*R(VIRTIO_MMIO_QUEUE_READY))
    8000684a:	43fc                	lw	a5,68(a5)
    8000684c:	2781                	sext.w	a5,a5
    8000684e:	0e079863          	bnez	a5,8000693e <virtio_disk_init+0x198>
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    80006852:	100017b7          	lui	a5,0x10001
    80006856:	5bdc                	lw	a5,52(a5)
    80006858:	2781                	sext.w	a5,a5
  if(max == 0)
    8000685a:	0e078863          	beqz	a5,8000694a <virtio_disk_init+0x1a4>
  if(max < NUM)
    8000685e:	471d                	li	a4,7
    80006860:	0ef77b63          	bgeu	a4,a5,80006956 <virtio_disk_init+0x1b0>
  disk.desc = kalloc();
    80006864:	8f1fa0ef          	jal	80001154 <kalloc>
    80006868:	00010497          	auipc	s1,0x10
    8000686c:	67048493          	addi	s1,s1,1648 # 80016ed8 <disk>
    80006870:	e088                	sd	a0,0(s1)
  disk.avail = kalloc();
    80006872:	8e3fa0ef          	jal	80001154 <kalloc>
    80006876:	e488                	sd	a0,8(s1)
  disk.used = kalloc();
    80006878:	8ddfa0ef          	jal	80001154 <kalloc>
    8000687c:	87aa                	mv	a5,a0
    8000687e:	e888                	sd	a0,16(s1)
  if(!disk.desc || !disk.avail || !disk.used)
    80006880:	6088                	ld	a0,0(s1)
    80006882:	0e050063          	beqz	a0,80006962 <virtio_disk_init+0x1bc>
    80006886:	00010717          	auipc	a4,0x10
    8000688a:	65a73703          	ld	a4,1626(a4) # 80016ee0 <disk+0x8>
    8000688e:	cb71                	beqz	a4,80006962 <virtio_disk_init+0x1bc>
    80006890:	cbe9                	beqz	a5,80006962 <virtio_disk_init+0x1bc>
  memset(disk.desc, 0, PGSIZE);
    80006892:	6605                	lui	a2,0x1
    80006894:	4581                	li	a1,0
    80006896:	a4dfa0ef          	jal	800012e2 <memset>
  memset(disk.avail, 0, PGSIZE);
    8000689a:	00010497          	auipc	s1,0x10
    8000689e:	63e48493          	addi	s1,s1,1598 # 80016ed8 <disk>
    800068a2:	6605                	lui	a2,0x1
    800068a4:	4581                	li	a1,0
    800068a6:	6488                	ld	a0,8(s1)
    800068a8:	a3bfa0ef          	jal	800012e2 <memset>
  memset(disk.used, 0, PGSIZE);
    800068ac:	6605                	lui	a2,0x1
    800068ae:	4581                	li	a1,0
    800068b0:	6888                	ld	a0,16(s1)
    800068b2:	a31fa0ef          	jal	800012e2 <memset>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    800068b6:	100017b7          	lui	a5,0x10001
    800068ba:	4721                	li	a4,8
    800068bc:	df98                	sw	a4,56(a5)
  *R(VIRTIO_MMIO_QUEUE_DESC_LOW) = (uint64)disk.desc;
    800068be:	4098                	lw	a4,0(s1)
    800068c0:	08e7a023          	sw	a4,128(a5) # 10001080 <_entry-0x6fffef80>
  *R(VIRTIO_MMIO_QUEUE_DESC_HIGH) = (uint64)disk.desc >> 32;
    800068c4:	40d8                	lw	a4,4(s1)
    800068c6:	08e7a223          	sw	a4,132(a5)
  *R(VIRTIO_MMIO_DRIVER_DESC_LOW) = (uint64)disk.avail;
    800068ca:	649c                	ld	a5,8(s1)
    800068cc:	0007869b          	sext.w	a3,a5
    800068d0:	10001737          	lui	a4,0x10001
    800068d4:	08d72823          	sw	a3,144(a4) # 10001090 <_entry-0x6fffef70>
  *R(VIRTIO_MMIO_DRIVER_DESC_HIGH) = (uint64)disk.avail >> 32;
    800068d8:	9781                	srai	a5,a5,0x20
    800068da:	08f72a23          	sw	a5,148(a4)
  *R(VIRTIO_MMIO_DEVICE_DESC_LOW) = (uint64)disk.used;
    800068de:	689c                	ld	a5,16(s1)
    800068e0:	0007869b          	sext.w	a3,a5
    800068e4:	0ad72023          	sw	a3,160(a4)
  *R(VIRTIO_MMIO_DEVICE_DESC_HIGH) = (uint64)disk.used >> 32;
    800068e8:	9781                	srai	a5,a5,0x20
    800068ea:	0af72223          	sw	a5,164(a4)
  *R(VIRTIO_MMIO_QUEUE_READY) = 0x1;
    800068ee:	4785                	li	a5,1
    800068f0:	c37c                	sw	a5,68(a4)
    disk.free[i] = 1;
    800068f2:	00f48c23          	sb	a5,24(s1)
    800068f6:	00f48ca3          	sb	a5,25(s1)
    800068fa:	00f48d23          	sb	a5,26(s1)
    800068fe:	00f48da3          	sb	a5,27(s1)
    80006902:	00f48e23          	sb	a5,28(s1)
    80006906:	00f48ea3          	sb	a5,29(s1)
    8000690a:	00f48f23          	sb	a5,30(s1)
    8000690e:	00f48fa3          	sb	a5,31(s1)
  status |= VIRTIO_CONFIG_S_DRIVER_OK;
    80006912:	00496913          	ori	s2,s2,4
  *R(VIRTIO_MMIO_STATUS) = status;
    80006916:	07272823          	sw	s2,112(a4)
}
    8000691a:	60e2                	ld	ra,24(sp)
    8000691c:	6442                	ld	s0,16(sp)
    8000691e:	64a2                	ld	s1,8(sp)
    80006920:	6902                	ld	s2,0(sp)
    80006922:	6105                	addi	sp,sp,32
    80006924:	8082                	ret
    panic("could not find virtio disk");
    80006926:	00003517          	auipc	a0,0x3
    8000692a:	f9250513          	addi	a0,a0,-110 # 800098b8 <etext+0x18b8>
    8000692e:	918fa0ef          	jal	80000a46 <panic>
    panic("virtio disk FEATURES_OK unset");
    80006932:	00003517          	auipc	a0,0x3
    80006936:	fa650513          	addi	a0,a0,-90 # 800098d8 <etext+0x18d8>
    8000693a:	90cfa0ef          	jal	80000a46 <panic>
    panic("virtio disk should not be ready");
    8000693e:	00003517          	auipc	a0,0x3
    80006942:	fba50513          	addi	a0,a0,-70 # 800098f8 <etext+0x18f8>
    80006946:	900fa0ef          	jal	80000a46 <panic>
    panic("virtio disk has no queue 0");
    8000694a:	00003517          	auipc	a0,0x3
    8000694e:	fce50513          	addi	a0,a0,-50 # 80009918 <etext+0x1918>
    80006952:	8f4fa0ef          	jal	80000a46 <panic>
    panic("virtio disk max queue too short");
    80006956:	00003517          	auipc	a0,0x3
    8000695a:	fe250513          	addi	a0,a0,-30 # 80009938 <etext+0x1938>
    8000695e:	8e8fa0ef          	jal	80000a46 <panic>
    panic("virtio disk kalloc");
    80006962:	00003517          	auipc	a0,0x3
    80006966:	ff650513          	addi	a0,a0,-10 # 80009958 <etext+0x1958>
    8000696a:	8dcfa0ef          	jal	80000a46 <panic>

000000008000696e <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    8000696e:	711d                	addi	sp,sp,-96
    80006970:	ec86                	sd	ra,88(sp)
    80006972:	e8a2                	sd	s0,80(sp)
    80006974:	e4a6                	sd	s1,72(sp)
    80006976:	e0ca                	sd	s2,64(sp)
    80006978:	fc4e                	sd	s3,56(sp)
    8000697a:	f852                	sd	s4,48(sp)
    8000697c:	f456                	sd	s5,40(sp)
    8000697e:	f05a                	sd	s6,32(sp)
    80006980:	ec5e                	sd	s7,24(sp)
    80006982:	e862                	sd	s8,16(sp)
    80006984:	1080                	addi	s0,sp,96
    80006986:	89aa                	mv	s3,a0
    80006988:	8b2e                	mv	s6,a1
  uint64 sector = b->blockno * (BSIZE / 512);
    8000698a:	00c52b83          	lw	s7,12(a0)
    8000698e:	001b9b9b          	slliw	s7,s7,0x1
    80006992:	1b82                	slli	s7,s7,0x20
    80006994:	020bdb93          	srli	s7,s7,0x20

  acquire(&disk.vdisk_lock);
    80006998:	00010517          	auipc	a0,0x10
    8000699c:	66850513          	addi	a0,a0,1640 # 80017000 <disk+0x128>
    800069a0:	8c3fa0ef          	jal	80001262 <acquire>
  for(int i = 0; i < NUM; i++){
    800069a4:	44a1                	li	s1,8
      disk.free[i] = 0;
    800069a6:	00010a97          	auipc	s5,0x10
    800069aa:	532a8a93          	addi	s5,s5,1330 # 80016ed8 <disk>
  for(int i = 0; i < 3; i++){
    800069ae:	4a0d                	li	s4,3
    idx[i] = alloc_desc();
    800069b0:	5c7d                	li	s8,-1
    800069b2:	a095                	j	80006a16 <virtio_disk_rw+0xa8>
      disk.free[i] = 0;
    800069b4:	00fa8733          	add	a4,s5,a5
    800069b8:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    800069bc:	c19c                	sw	a5,0(a1)
    if(idx[i] < 0){
    800069be:	0207c563          	bltz	a5,800069e8 <virtio_disk_rw+0x7a>
  for(int i = 0; i < 3; i++){
    800069c2:	2905                	addiw	s2,s2,1
    800069c4:	0611                	addi	a2,a2,4 # 1004 <_entry-0x7fffeffc>
    800069c6:	05490c63          	beq	s2,s4,80006a1e <virtio_disk_rw+0xb0>
    idx[i] = alloc_desc();
    800069ca:	85b2                	mv	a1,a2
  for(int i = 0; i < NUM; i++){
    800069cc:	00010717          	auipc	a4,0x10
    800069d0:	50c70713          	addi	a4,a4,1292 # 80016ed8 <disk>
    800069d4:	4781                	li	a5,0
    if(disk.free[i]){
    800069d6:	01874683          	lbu	a3,24(a4)
    800069da:	fee9                	bnez	a3,800069b4 <virtio_disk_rw+0x46>
  for(int i = 0; i < NUM; i++){
    800069dc:	2785                	addiw	a5,a5,1
    800069de:	0705                	addi	a4,a4,1
    800069e0:	fe979be3          	bne	a5,s1,800069d6 <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    800069e4:	0185a023          	sw	s8,0(a1)
      for(int j = 0; j < i; j++)
    800069e8:	01205d63          	blez	s2,80006a02 <virtio_disk_rw+0x94>
        free_desc(idx[j]);
    800069ec:	fa042503          	lw	a0,-96(s0)
    800069f0:	d41ff0ef          	jal	80006730 <free_desc>
      for(int j = 0; j < i; j++)
    800069f4:	4785                	li	a5,1
    800069f6:	0127d663          	bge	a5,s2,80006a02 <virtio_disk_rw+0x94>
        free_desc(idx[j]);
    800069fa:	fa442503          	lw	a0,-92(s0)
    800069fe:	d33ff0ef          	jal	80006730 <free_desc>
  int idx[3];
  while(1){
    if(alloc3_desc(idx) == 0) {
      break;
    }
    sleep(&disk.free[0], &disk.vdisk_lock);
    80006a02:	00010597          	auipc	a1,0x10
    80006a06:	5fe58593          	addi	a1,a1,1534 # 80017000 <disk+0x128>
    80006a0a:	00010517          	auipc	a0,0x10
    80006a0e:	4e650513          	addi	a0,a0,1254 # 80016ef0 <disk+0x18>
    80006a12:	c00fc0ef          	jal	80002e12 <sleep>
  for(int i = 0; i < 3; i++){
    80006a16:	fa040613          	addi	a2,s0,-96
    80006a1a:	4901                	li	s2,0
    80006a1c:	b77d                	j	800069ca <virtio_disk_rw+0x5c>
  }

  // format the three descriptors.
  // qemu's virtio-blk.c reads them.

  struct virtio_blk_req *buf0 = &disk.ops[idx[0]];
    80006a1e:	fa042503          	lw	a0,-96(s0)
    80006a22:	00451693          	slli	a3,a0,0x4

  if(write)
    80006a26:	00010797          	auipc	a5,0x10
    80006a2a:	4b278793          	addi	a5,a5,1202 # 80016ed8 <disk>
    80006a2e:	00451713          	slli	a4,a0,0x4
    80006a32:	0a070713          	addi	a4,a4,160
    80006a36:	973e                	add	a4,a4,a5
    80006a38:	01603633          	snez	a2,s6
    80006a3c:	c710                	sw	a2,8(a4)
    buf0->type = VIRTIO_BLK_T_OUT; // write the disk
  else
    buf0->type = VIRTIO_BLK_T_IN; // read the disk
  buf0->reserved = 0;
    80006a3e:	00072623          	sw	zero,12(a4)
  buf0->sector = sector;
    80006a42:	01773823          	sd	s7,16(a4)

  disk.desc[idx[0]].addr = (uint64) buf0;
    80006a46:	6398                	ld	a4,0(a5)
    80006a48:	9736                	add	a4,a4,a3
  struct virtio_blk_req *buf0 = &disk.ops[idx[0]];
    80006a4a:	0a868613          	addi	a2,a3,168 # 100010a8 <_entry-0x6fffef58>
    80006a4e:	963e                	add	a2,a2,a5
  disk.desc[idx[0]].addr = (uint64) buf0;
    80006a50:	e310                	sd	a2,0(a4)
  disk.desc[idx[0]].len = sizeof(struct virtio_blk_req);
    80006a52:	6390                	ld	a2,0(a5)
    80006a54:	00d60833          	add	a6,a2,a3
    80006a58:	4741                	li	a4,16
    80006a5a:	00e82423          	sw	a4,8(a6)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    80006a5e:	4585                	li	a1,1
    80006a60:	00b81623          	sh	a1,12(a6)
  disk.desc[idx[0]].next = idx[1];
    80006a64:	fa442703          	lw	a4,-92(s0)
    80006a68:	00e81723          	sh	a4,14(a6)

  disk.desc[idx[1]].addr = (uint64) b->data;
    80006a6c:	0712                	slli	a4,a4,0x4
    80006a6e:	963a                	add	a2,a2,a4
    80006a70:	05898813          	addi	a6,s3,88
    80006a74:	01063023          	sd	a6,0(a2)
  disk.desc[idx[1]].len = BSIZE;
    80006a78:	0007b883          	ld	a7,0(a5)
    80006a7c:	9746                	add	a4,a4,a7
    80006a7e:	40000613          	li	a2,1024
    80006a82:	c710                	sw	a2,8(a4)
  if(write)
    80006a84:	001b3613          	seqz	a2,s6
    80006a88:	0016161b          	slliw	a2,a2,0x1
    disk.desc[idx[1]].flags = 0; // device reads b->data
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    80006a8c:	8e4d                	or	a2,a2,a1
    80006a8e:	00c71623          	sh	a2,12(a4)
  disk.desc[idx[1]].next = idx[2];
    80006a92:	fa842603          	lw	a2,-88(s0)
    80006a96:	00c71723          	sh	a2,14(a4)

  disk.info[idx[0]].status = 0xff; // device writes 0 on success
    80006a9a:	00451813          	slli	a6,a0,0x4
    80006a9e:	02080813          	addi	a6,a6,32
    80006aa2:	983e                	add	a6,a6,a5
    80006aa4:	577d                	li	a4,-1
    80006aa6:	00e80823          	sb	a4,16(a6)
  disk.desc[idx[2]].addr = (uint64) &disk.info[idx[0]].status;
    80006aaa:	0612                	slli	a2,a2,0x4
    80006aac:	98b2                	add	a7,a7,a2
    80006aae:	03068713          	addi	a4,a3,48
    80006ab2:	973e                	add	a4,a4,a5
    80006ab4:	00e8b023          	sd	a4,0(a7)
  disk.desc[idx[2]].len = 1;
    80006ab8:	6398                	ld	a4,0(a5)
    80006aba:	9732                	add	a4,a4,a2
    80006abc:	c70c                	sw	a1,8(a4)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80006abe:	4689                	li	a3,2
    80006ac0:	00d71623          	sh	a3,12(a4)
  disk.desc[idx[2]].next = 0;
    80006ac4:	00071723          	sh	zero,14(a4)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    80006ac8:	00b9a223          	sw	a1,4(s3)
  disk.info[idx[0]].b = b;
    80006acc:	01383423          	sd	s3,8(a6)

  // tell the device the first index in our chain of descriptors.
  disk.avail->ring[disk.avail->idx % NUM] = idx[0];
    80006ad0:	6794                	ld	a3,8(a5)
    80006ad2:	0026d703          	lhu	a4,2(a3)
    80006ad6:	8b1d                	andi	a4,a4,7
    80006ad8:	0706                	slli	a4,a4,0x1
    80006ada:	96ba                	add	a3,a3,a4
    80006adc:	00a69223          	sh	a0,4(a3)

  __sync_synchronize();
    80006ae0:	0330000f          	fence	rw,rw

  // tell the device another avail ring entry is available.
  disk.avail->idx += 1; // not % NUM ...
    80006ae4:	6798                	ld	a4,8(a5)
    80006ae6:	00275783          	lhu	a5,2(a4)
    80006aea:	2785                	addiw	a5,a5,1
    80006aec:	00f71123          	sh	a5,2(a4)

  __sync_synchronize();
    80006af0:	0330000f          	fence	rw,rw

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    80006af4:	100017b7          	lui	a5,0x10001
    80006af8:	0407a823          	sw	zero,80(a5) # 10001050 <_entry-0x6fffefb0>

  // Wait for virtio_disk_intr() to say request has finished.
  while(b->disk == 1) {
    80006afc:	0049a783          	lw	a5,4(s3)
    sleep(b, &disk.vdisk_lock);
    80006b00:	00010917          	auipc	s2,0x10
    80006b04:	50090913          	addi	s2,s2,1280 # 80017000 <disk+0x128>
  while(b->disk == 1) {
    80006b08:	84ae                	mv	s1,a1
    80006b0a:	00b79a63          	bne	a5,a1,80006b1e <virtio_disk_rw+0x1b0>
    sleep(b, &disk.vdisk_lock);
    80006b0e:	85ca                	mv	a1,s2
    80006b10:	854e                	mv	a0,s3
    80006b12:	b00fc0ef          	jal	80002e12 <sleep>
  while(b->disk == 1) {
    80006b16:	0049a783          	lw	a5,4(s3)
    80006b1a:	fe978ae3          	beq	a5,s1,80006b0e <virtio_disk_rw+0x1a0>
  }

  disk.info[idx[0]].b = 0;
    80006b1e:	fa042903          	lw	s2,-96(s0)
    80006b22:	00491713          	slli	a4,s2,0x4
    80006b26:	02070713          	addi	a4,a4,32
    80006b2a:	00010797          	auipc	a5,0x10
    80006b2e:	3ae78793          	addi	a5,a5,942 # 80016ed8 <disk>
    80006b32:	97ba                	add	a5,a5,a4
    80006b34:	0007b423          	sd	zero,8(a5)
    int flag = disk.desc[i].flags;
    80006b38:	00010997          	auipc	s3,0x10
    80006b3c:	3a098993          	addi	s3,s3,928 # 80016ed8 <disk>
    80006b40:	00491713          	slli	a4,s2,0x4
    80006b44:	0009b783          	ld	a5,0(s3)
    80006b48:	97ba                	add	a5,a5,a4
    80006b4a:	00c7d483          	lhu	s1,12(a5)
    int nxt = disk.desc[i].next;
    80006b4e:	854a                	mv	a0,s2
    80006b50:	00e7d903          	lhu	s2,14(a5)
    free_desc(i);
    80006b54:	bddff0ef          	jal	80006730 <free_desc>
    if(flag & VRING_DESC_F_NEXT)
    80006b58:	8885                	andi	s1,s1,1
    80006b5a:	f0fd                	bnez	s1,80006b40 <virtio_disk_rw+0x1d2>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    80006b5c:	00010517          	auipc	a0,0x10
    80006b60:	4a450513          	addi	a0,a0,1188 # 80017000 <disk+0x128>
    80006b64:	f42fa0ef          	jal	800012a6 <release>
}
    80006b68:	60e6                	ld	ra,88(sp)
    80006b6a:	6446                	ld	s0,80(sp)
    80006b6c:	64a6                	ld	s1,72(sp)
    80006b6e:	6906                	ld	s2,64(sp)
    80006b70:	79e2                	ld	s3,56(sp)
    80006b72:	7a42                	ld	s4,48(sp)
    80006b74:	7aa2                	ld	s5,40(sp)
    80006b76:	7b02                	ld	s6,32(sp)
    80006b78:	6be2                	ld	s7,24(sp)
    80006b7a:	6c42                	ld	s8,16(sp)
    80006b7c:	6125                	addi	sp,sp,96
    80006b7e:	8082                	ret

0000000080006b80 <virtio_disk_intr>:

void
virtio_disk_intr()
{
    80006b80:	1101                	addi	sp,sp,-32
    80006b82:	ec06                	sd	ra,24(sp)
    80006b84:	e822                	sd	s0,16(sp)
    80006b86:	e426                	sd	s1,8(sp)
    80006b88:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    80006b8a:	00010497          	auipc	s1,0x10
    80006b8e:	34e48493          	addi	s1,s1,846 # 80016ed8 <disk>
    80006b92:	00010517          	auipc	a0,0x10
    80006b96:	46e50513          	addi	a0,a0,1134 # 80017000 <disk+0x128>
    80006b9a:	ec8fa0ef          	jal	80001262 <acquire>
  // we've seen this interrupt, which the following line does.
  // this may race with the device writing new entries to
  // the "used" ring, in which case we may process the new
  // completion entries in this interrupt, and have nothing to do
  // in the next interrupt, which is harmless.
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    80006b9e:	100017b7          	lui	a5,0x10001
    80006ba2:	53bc                	lw	a5,96(a5)
    80006ba4:	8b8d                	andi	a5,a5,3
    80006ba6:	10001737          	lui	a4,0x10001
    80006baa:	d37c                	sw	a5,100(a4)

  __sync_synchronize();
    80006bac:	0330000f          	fence	rw,rw

  // the device increments disk.used->idx when it
  // adds an entry to the used ring.

  while(disk.used_idx != disk.used->idx){
    80006bb0:	689c                	ld	a5,16(s1)
    80006bb2:	0204d703          	lhu	a4,32(s1)
    80006bb6:	0027d783          	lhu	a5,2(a5) # 10001002 <_entry-0x6fffeffe>
    80006bba:	04f70863          	beq	a4,a5,80006c0a <virtio_disk_intr+0x8a>
    __sync_synchronize();
    80006bbe:	0330000f          	fence	rw,rw
    int id = disk.used->ring[disk.used_idx % NUM].id;
    80006bc2:	6898                	ld	a4,16(s1)
    80006bc4:	0204d783          	lhu	a5,32(s1)
    80006bc8:	8b9d                	andi	a5,a5,7
    80006bca:	078e                	slli	a5,a5,0x3
    80006bcc:	97ba                	add	a5,a5,a4
    80006bce:	43dc                	lw	a5,4(a5)

    if(disk.info[id].status != 0)
    80006bd0:	00479713          	slli	a4,a5,0x4
    80006bd4:	02070713          	addi	a4,a4,32 # 10001020 <_entry-0x6fffefe0>
    80006bd8:	9726                	add	a4,a4,s1
    80006bda:	01074703          	lbu	a4,16(a4)
    80006bde:	e329                	bnez	a4,80006c20 <virtio_disk_intr+0xa0>
      panic("virtio_disk_intr status");

    struct buf *b = disk.info[id].b;
    80006be0:	0792                	slli	a5,a5,0x4
    80006be2:	02078793          	addi	a5,a5,32
    80006be6:	97a6                	add	a5,a5,s1
    80006be8:	6788                	ld	a0,8(a5)
    b->disk = 0;   // disk is done with buf
    80006bea:	00052223          	sw	zero,4(a0)
    wakeup(b);
    80006bee:	a70fc0ef          	jal	80002e5e <wakeup>

    disk.used_idx += 1;
    80006bf2:	0204d783          	lhu	a5,32(s1)
    80006bf6:	2785                	addiw	a5,a5,1
    80006bf8:	17c2                	slli	a5,a5,0x30
    80006bfa:	93c1                	srli	a5,a5,0x30
    80006bfc:	02f49023          	sh	a5,32(s1)
  while(disk.used_idx != disk.used->idx){
    80006c00:	6898                	ld	a4,16(s1)
    80006c02:	00275703          	lhu	a4,2(a4)
    80006c06:	faf71ce3          	bne	a4,a5,80006bbe <virtio_disk_intr+0x3e>
  }

  release(&disk.vdisk_lock);
    80006c0a:	00010517          	auipc	a0,0x10
    80006c0e:	3f650513          	addi	a0,a0,1014 # 80017000 <disk+0x128>
    80006c12:	e94fa0ef          	jal	800012a6 <release>
}
    80006c16:	60e2                	ld	ra,24(sp)
    80006c18:	6442                	ld	s0,16(sp)
    80006c1a:	64a2                	ld	s1,8(sp)
    80006c1c:	6105                	addi	sp,sp,32
    80006c1e:	8082                	ret
      panic("virtio_disk_intr status");
    80006c20:	00003517          	auipc	a0,0x3
    80006c24:	d5050513          	addi	a0,a0,-688 # 80009970 <etext+0x1970>
    80006c28:	e1ff90ef          	jal	80000a46 <panic>

0000000080006c2c <__assert_fail>:
#include "def.h"

void __assert_fail(const char *expr, const char *file, int line,
                   const char *func) {
    80006c2c:	1141                	addi	sp,sp,-16
    80006c2e:	e406                	sd	ra,8(sp)
    80006c30:	e022                	sd	s0,0(sp)
    80006c32:	0800                	addi	s0,sp,16
    80006c34:	872e                	mv	a4,a1
    80006c36:	87b2                	mv	a5,a2
  printf_color(BLUE, "Assertion failed: (%s), function %s, file %s, line %d.\n",
    80006c38:	862a                	mv	a2,a0
    80006c3a:	00003597          	auipc	a1,0x3
    80006c3e:	d4e58593          	addi	a1,a1,-690 # 80009988 <etext+0x1988>
    80006c42:	02200513          	li	a0,34
    80006c46:	80cfa0ef          	jal	80000c52 <printf_color>
               expr, func, file, line);
  panic("assertion failed");
    80006c4a:	00003517          	auipc	a0,0x3
    80006c4e:	d7650513          	addi	a0,a0,-650 # 800099c0 <etext+0x19c0>
    80006c52:	df5f90ef          	jal	80000a46 <panic>
	...

0000000080007000 <_trampoline>:
    80007000:	14051073          	csrw	sscratch,a0
    80007004:	02000537          	lui	a0,0x2000
    80007008:	357d                	addiw	a0,a0,-1 # 1ffffff <_entry-0x7e000001>
    8000700a:	0536                	slli	a0,a0,0xd
    8000700c:	02153423          	sd	ra,40(a0)
    80007010:	02253823          	sd	sp,48(a0)
    80007014:	02353c23          	sd	gp,56(a0)
    80007018:	04453023          	sd	tp,64(a0)
    8000701c:	04553423          	sd	t0,72(a0)
    80007020:	04653823          	sd	t1,80(a0)
    80007024:	04753c23          	sd	t2,88(a0)
    80007028:	f120                	sd	s0,96(a0)
    8000702a:	f524                	sd	s1,104(a0)
    8000702c:	fd2c                	sd	a1,120(a0)
    8000702e:	e150                	sd	a2,128(a0)
    80007030:	e554                	sd	a3,136(a0)
    80007032:	e958                	sd	a4,144(a0)
    80007034:	ed5c                	sd	a5,152(a0)
    80007036:	0b053023          	sd	a6,160(a0)
    8000703a:	0b153423          	sd	a7,168(a0)
    8000703e:	0b253823          	sd	s2,176(a0)
    80007042:	0b353c23          	sd	s3,184(a0)
    80007046:	0d453023          	sd	s4,192(a0)
    8000704a:	0d553423          	sd	s5,200(a0)
    8000704e:	0d653823          	sd	s6,208(a0)
    80007052:	0d753c23          	sd	s7,216(a0)
    80007056:	0f853023          	sd	s8,224(a0)
    8000705a:	0f953423          	sd	s9,232(a0)
    8000705e:	0fa53823          	sd	s10,240(a0)
    80007062:	0fb53c23          	sd	s11,248(a0)
    80007066:	11c53023          	sd	t3,256(a0)
    8000706a:	11d53423          	sd	t4,264(a0)
    8000706e:	11e53823          	sd	t5,272(a0)
    80007072:	11f53c23          	sd	t6,280(a0)
    80007076:	140022f3          	csrr	t0,sscratch
    8000707a:	06553823          	sd	t0,112(a0)
    8000707e:	00853103          	ld	sp,8(a0)
    80007082:	02053203          	ld	tp,32(a0)
    80007086:	01053283          	ld	t0,16(a0)
    8000708a:	00053303          	ld	t1,0(a0)
    8000708e:	12000073          	sfence.vma
    80007092:	18031073          	csrw	satp,t1
    80007096:	12000073          	sfence.vma
    8000709a:	9282                	jalr	t0

000000008000709c <userret>:
    8000709c:	12000073          	sfence.vma
    800070a0:	18051073          	csrw	satp,a0
    800070a4:	12000073          	sfence.vma
    800070a8:	02000537          	lui	a0,0x2000
    800070ac:	357d                	addiw	a0,a0,-1 # 1ffffff <_entry-0x7e000001>
    800070ae:	0536                	slli	a0,a0,0xd
    800070b0:	02853083          	ld	ra,40(a0)
    800070b4:	03053103          	ld	sp,48(a0)
    800070b8:	03853183          	ld	gp,56(a0)
    800070bc:	04053203          	ld	tp,64(a0)
    800070c0:	04853283          	ld	t0,72(a0)
    800070c4:	05053303          	ld	t1,80(a0)
    800070c8:	05853383          	ld	t2,88(a0)
    800070cc:	7120                	ld	s0,96(a0)
    800070ce:	7524                	ld	s1,104(a0)
    800070d0:	7d2c                	ld	a1,120(a0)
    800070d2:	6150                	ld	a2,128(a0)
    800070d4:	6554                	ld	a3,136(a0)
    800070d6:	6958                	ld	a4,144(a0)
    800070d8:	6d5c                	ld	a5,152(a0)
    800070da:	0a053803          	ld	a6,160(a0)
    800070de:	0a853883          	ld	a7,168(a0)
    800070e2:	0b053903          	ld	s2,176(a0)
    800070e6:	0b853983          	ld	s3,184(a0)
    800070ea:	0c053a03          	ld	s4,192(a0)
    800070ee:	0c853a83          	ld	s5,200(a0)
    800070f2:	0d053b03          	ld	s6,208(a0)
    800070f6:	0d853b83          	ld	s7,216(a0)
    800070fa:	0e053c03          	ld	s8,224(a0)
    800070fe:	0e853c83          	ld	s9,232(a0)
    80007102:	0f053d03          	ld	s10,240(a0)
    80007106:	0f853d83          	ld	s11,248(a0)
    8000710a:	10053e03          	ld	t3,256(a0)
    8000710e:	10853e83          	ld	t4,264(a0)
    80007112:	11053f03          	ld	t5,272(a0)
    80007116:	11853f83          	ld	t6,280(a0)
    8000711a:	7928                	ld	a0,112(a0)
    8000711c:	10200073          	sret
	...
