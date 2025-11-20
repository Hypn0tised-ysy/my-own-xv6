#include "def.h"

uint ticks = 0;

void kernelvec();

void trapinithart(void) {
  printf("trapinithart called\n");
  w_stvec((uint64)kernelvec);
}

void clockintr() {
//  printf("clockintr:ticks %d\n", ticks + 1);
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

    if (irq == UART0_IRQ) {
      printf_color(PURPLE, "to implement: uartintr()\n");
    } else if (irq == VIRTIO0_IRQ) {
      printf_color(PURPLE, "to implement: virtiointr()\n");
    } else if (irq) {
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

  handle_exception();

  if ((which_dev = devintr()) == 0) {
    // interrupt or trap from an unknown source
    printf("scause=0x%lx sepc=0x%lx stval=0x%lx\n", scause, r_sepc(),
           r_stval());
    panic("kerneltrap: unexpected scause ");
  }

  if (which_dev == 2) {
    //clock tick
  }

  w_sepc(sepc);
  w_sstatus(sstatus);
}