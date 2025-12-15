#include "def.h"

extern char trampoline[], uservec[];

uint ticks = 0;

void kernelvec();

extern int devintr();

void prepare_return();

void trapinithart(void) {
  printf("trapinithart called\n");
  w_stvec((uint64)kernelvec);
}

void clockintr() {
    //printf("clockintr:ticks %d\n", ticks + 1);
  ticks++;
  w_stimecmp(r_time() + 1000000);
}

void handle_exception() {
  uint64 cause = r_scause();

  switch (cause) {
  case 8:
    // system call
    printf_color(PURPLE, "to implement: system call handling\n");
    break;
  case 12:
    // instruction page fault
    printf_color(PURPLE, "to implement: instruction page fault handling\n");
    break;
  case 13:
    // load page fault
    printf_color(PURPLE, "to implement: load page fault handling\n");
    panic(("load page fault handling not implemented yet\n"));
    break;
  case 15:
    // store/AMO page fault
    printf_color(PURPLE, "to implement: store/AMO page fault handling\n");
  default:
    break;
  }
}

// check if it's an external interrupt or software interrupt,
// and handle it.
// returns 2 if timer interrupt,
// 1 if other device,
// 0 if not recognized.
int devintr() {
  uint64 scause = r_scause();

  if (scause == 0x8000000000000009L) {
    // this is a supervisor external interrupt, via PLIC.

    // irq indicates which device interrupted.
    int irq = plic_claim();

    if(irq == UART0_IRQ){
      uartintr();
    } else if(irq == VIRTIO0_IRQ){
      virtio_disk_intr();
    } else if(irq){
      printf("unexpected interrupt irq=%d\n", irq);
    }

    // the PLIC allows each device to raise at most one
    // interrupt at a time; tell the PLIC the device is
    // now allowed to interrupt again.
    if (irq)
      plic_complete(irq);

    return 1;
  } else if (scause == 0x8000000000000005L) {
    // timer interrupt.
    clockintr();
    return 2;
  } else {
    return 0;
  }
}

void kerneltrap(void) {
  // printf("kerneltrap called\n");
  // printf("scause:%lx\n", r_scause());

  int which_dev = 0;

  uint64 sepc = r_sepc();
  uint64 sstatus = r_sstatus();
  uint64 scause = r_scause();

  if ((sstatus & SSTATUS_SPP) == 0) {
    panic("kerneltrap: not from supervisor mode\n");
  }

  if (intr_get() != 0) {
    panic("kerneltrap: interrupts enabled\n");
  }

  if ((which_dev = devintr()) == 0) {
    // interrupt or trap from an unknown source
    printf("scause=0x%lx sepc=0x%lx stval=0x%lx\n", scause, r_sepc(),
           r_stval());
    panic("kerneltrap: unexpected scause ");
  }

  if (which_dev == 2 && myproc() != 0) {
    // clock tick
    //printf("time to yield\n");
    yield();
  }


    w_sepc(sepc);
    w_sstatus(sstatus);
  }

  uint64 usertrap(void) {
    //printf("usertrap called\n");
    int which_dev = 0;

    if ((r_sstatus() & SSTATUS_SPP) != 0)
      panic("usertrap: not from user mode");

    // send interrupts and exceptions to kerneltrap(),
    // since we're now in the kernel.
    w_stvec((uint64)kernelvec); // DOC: kernelvec

    struct proc *p = myproc();

    // save user program counter.
    p->trapframe->epc = r_sepc();

    if (r_scause() == 8) {
      // system call

      if (killed(p))
        kexit(-1);

      // sepc points to the ecall instruction,
      // but we want to return to the next instruction.
      // 如果不+4 就会回到ecall指令 我们想要回到的是ecall的下一条
      p->trapframe->epc += 4;

      // an interrupt will change sepc, scause, and sstatus,
      // so enable only now that we're done with those registers.
      intr_on();

      syscall();
    } else if ((which_dev = devintr()) != 0) {
      // ok
      // which_dev非0说明是硬件中断，已经在devintr中处理好了
    } else if ((r_scause() == 15 || r_scause() == 13) &&
               vmfault(p->pagetable, r_stval(), (r_scause() == 13) ? 1 : 0) !=
                   0) {
      // page fault on lazily-allocated page
    } else {
      printf("usertrap(): unexpected scause 0x%lx pid=%d\n", r_scause(),
             p->pid);
      printf("            sepc=0x%lx stval=0x%lx\n", r_sepc(), r_stval());
      setkilled(p);
    }

    if (killed(p))
      kexit(-1);

    // give up the CPU if this is a timer interrupt.
    if (which_dev == 2) {
      // printf("time to yield\n");
      yield();
    }

    prepare_return();

    // the user page table to switch to, for trampoline.S
    uint64 satp = MAKE_SATP(p->pagetable);

    // return to trampoline.S; satp value in a0.
    return satp;
  }

  void prepare_return() {
    struct proc *p = myproc();

    intr_off();

    uint64 trampoline_uservec = TRAMPOLINE + (uservec - trampoline);
    // 这样的话用户态就会通过uservec进行跳转到内核态
    w_stvec(trampoline_uservec);

    // 设置trapframe的内核有关字段
    p->trapframe->kernel_satp = r_satp();
    p->trapframe->kernel_sp = p->kstack + PGSIZE;
    p->trapframe->kernel_trap = (uint64)usertrap;
    p->trapframe->kernel_hartid = r_tp();

    // 将状态切换到用户态
    unsigned long x = r_sstatus();
    x &= ~SSTATUS_SPP;
    x |= SSTATUS_SPIE;
    w_sstatus(x);

    w_sepc(p->trapframe->epc);
  }
