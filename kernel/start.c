#include "def.h"

__attribute__((aligned(16))) char stack0[4096];

void main();

void check_sstc_status()
{
    printf("=== SSTC Status Check ===\n");

    //
    // 1. 检查 CPU 是否支持 SSTC
    //
    uint64 menvcfg = r_menvcfg();
    int support_sstc = (menvcfg >> 63) & 1;
    printf("SSTC supported by hardware? : %s\n",
        support_sstc ? "YES" : "NO");


    //
    // 2. menvcfg.STCE 是否开启（必须由 M-mode 开启）
    //
    printf("menvcfg.STCE enabled?      : %s\n",
        (menvcfg & (1ULL << 63)) ? "YES" : "NO");


    //
    // 3. mcounteren 是否允许 S-mode 访问 time 寄存器
    //    bit1 = 1 → S 模式可读 time CSR
    //
    uint64 mcounteren = r_mcounteren();
    printf("mcounteren.time enabled?   : %s\n",
        (mcounteren & (1 << 1)) ? "YES" : "NO");


    //
    // 4. sie.STIE 是否开启（S-mode Timer Interrupt）
    //    bit 5 = STIE
    //
    uint64 sie = r_sie();
    printf("sie.STIE enabled?          : %s\n",
        (sie & (1 << 5)) ? "YES" : "NO");


    //
    // 5. mideleg 是否把 timer interrupt 委托给 S-mode？
    //    bit 5 = STIP
    //
    uint64 mideleg = r_mideleg();
    printf("mideleg.STIP delegated?    : %s\n",
        (mideleg & (1 << 5)) ? "YES" : "NO");


    //
    // 6. stimecmp 设置是否正确（必须 > time）
    //
    uint64 t = r_time();
    uint64 cmp = r_stimecmp();
    printf("stimecmp > time?           : %s (stimecmp=%lld, time=%lld)\n",
        (cmp > t) ? "YES" : "NO", cmp, t);


    //
    // 7. sip.STIP 是否置位（是否已经产生 pending timer interrupt）
    //
    uint64 sip = r_sip();
    printf("sip.STIP pending?          : %s\n",
        (sip & (1 << 5)) ? "YES" : "NO");

    printf("==========================\n\n");
}

void dump_timer_reg()
{
  printf("stvec: %p\n", r_stvec());
  printf("mie: %p\n", r_mie());
  printf("menvcfg: %p\n", r_menvcfg());
  printf("mcounteren: %p\n", r_mcounteren());
  printf("stimecmp: %p\n", r_stimecmp());
  printf("medeleg: %p\n", r_medeleg());
  printf("mideleg: %p\n", r_mideleg());
  printf("sie: %p\n", r_sie());
}

void timerinit() {
  printf("timerinit called\n");
  // enable supervisor-mode timer interrupts.
  w_mie(r_mie() | MIE_STIE);

  // enable the sstc extension (i.e. stimecmp).
  w_menvcfg(r_menvcfg() | (1L << 63));

  // allow supervisor to use stimecmp and time.
  w_mcounteren(r_mcounteren() | 2);

  // ask for the very first timer interrupt.
  w_stimecmp(r_time() + 1000000);
  printf("now time is %d\n", r_time());
  printf("set stimecmp to %d\n", r_stimecmp());

}

void start() {
  // set M Previous Privilege mode to Supervisor, for mret.
  unsigned long x = r_mstatus();
  x &= ~MSTATUS_MPP_MASK;
  x |= MSTATUS_MPP_S;
  w_mstatus(x);

  // set M Exception Program Counter to main, for mret.
  // requires gcc -mcmodel=medan 
  w_mepc((uint64)main);

  w_satp(0);

  // delegate all interrupts and exceptions to supervisor mode.
  w_medeleg(0xffff);
  w_mideleg(0xffff);
  w_sie(r_sie() | SIE_SEIE | SIE_STIE);

  // configure Physical Memory Protection to give supervisor mode
  // access to all of physical memory.
  w_pmpaddr0(0x3fffffffffffffull);
  w_pmpcfg0(0xf);

  // clock interrupts
  timerinit();

    // keep each CPU's hartid in its tp register, for cpuid().
  int id = r_mhartid();
  w_tp(id);

  // switch to supervisor mode and jump to main().
  asm volatile("mret");
}


