#include "def.h"

__attribute__((aligned(16))) char stack0[4096];

void kernel_main();

void test_printf_basic() {
  printf("Testing integer: %d\n", 42);
  printf("Testing negative: %d\n", -123);
  printf("Testing zero: %d\n", 0);
  printf("Testing hex: 0x%x\n", 0xABC);
  printf("Testing string: %s\n", "Hello");
  printf("Testing char: %c\n", 'X');
  printf("Testing percent: %%\n");
}
void test_printf_edge_cases() {
  printf("INT_MAX: %d\n", 2147483647);
  printf("INT_MIN: %d\n", -2147483648);
  printf("NULL string: %s\n", (char *)0);
  printf("Empty string: %s\n", "");
}
void test_clear_line() {
  printf("CLEAR_LINE TESTS START:\n");
  printf("This line will be cleared.");
  clear_line();
  printf("Line cleared!\n");
  printf("CLEAR_LINE TESTS END:\n\n");
}
void test_printf_color() {
  printf("PRINTF_COLOR TESTS START:\n");
  printf_color(RED, "This is red text.\n");
  printf_color(GREEN, "This is green text.\n");
  printf_color(BLUE, "This is blue text.\n");
  printf_color(CYAN, "This is cyan text.\n");
  printf("PRINTF_COLOR TESTS END\n\n");
}
void test_clear_screen() {
  printf("CLEAR_SCREEN TESTS START:\n");
  printf("This screen will be cleared in seconds...\n");
  // Simulate delay
  for (volatile int i = 0; i < 300000000; i++)
    ;
  clear_screen();
  printf("Screen cleared!\n");
  printf("CLEAR_SCREEN TESTS END\n\n");
}

void test_lab1() { uart_puts("Hello OS from Hypnotised\n"); }

void test_lab2() {
  printf("LAB2 TEST STARTS:\n");
  test_printf_basic();
  test_printf_edge_cases();
  test_clear_line();
  test_printf_color();
  test_clear_screen();
  printf("LAB2 TEST over:\n\n");
}

void test_physical_memory(void) {
  printf_color(RED, "test_physical_memory starts:\n");
  void *page1 = kalloc();
  printf("page1 allocated at %p\n", page1);
  void *page2 = kalloc();
  printf("page2 allocated at %p\n", page2);
  assert(page1 != page2);
  printf("page1 != page2\n");
  assert(((uint64)page1 & 0xFFF) == 0);
  printf("page1 is page aligned\n");

  *(int *)page1 = 0x12345678;
  assert(*(int *)page1 == 0x12345678);

  kfree(page1);
  void *page3 = kalloc();
  printf("page3 allocated at %p\n", page3);

  kfree(page2);
  kfree((page3));

  printf_color(RED, "test_physical_memory ends:\n\n");
}

void test_pagetable(void) {
  printf_color(RED, "test_pagetable starts:\n");

  pagetable_t pt = uvmcreate();

  if (!pt) {
    printf("test_pagetable:error to create pagetable\n");
    return;
  }
  uint64 va = 0x1000000;
  uint64 pa = (uint64)kalloc();
  assert(mappages(pt, va, PGSIZE, pa, PTE_R | PTE_W) == 0);

  pte_t *pte = walk(pt, va, 0);
  assert(pte != 0 && (*pte & PTE_V));
  assert(PTE2PA(*pte) == pa);

  assert(*pte & PTE_R);
  assert(*pte & PTE_W);
  assert(!(*pte & PTE_X));

  printf_color(RED, "test_pagetable ends\n\n");
}

void test_lab3() {
  printf("LAB3 TEST STARTS:\n");
  kinit();
  kvminit();
  kvminithart();
  dump_kernel_pagetable();
  test_physical_memory();
  test_pagetable();
  printf("LAB3 TEST over:\n\n");
}

void start() {
  // set M Previous Privilege mode to Supervisor, for mret.
  unsigned long x = r_mstatus();
  x &= ~MSTATUS_MPP_MASK;
  x |= MSTATUS_MPP_S;
  w_mstatus(x);

  // set M Exception Program Counter to main, for mret.
  // requires gcc -mcmodel=medany
  w_mepc((uint64)kernel_main);

  w_satp(0);

  // configure Physical Memory Protection to give supervisor mode
  // access to all of physical memory.
  w_pmpaddr0(0x3fffffffffffffull);
  w_pmpcfg0(0xf);

  // switch to supervisor mode and jump to main().
  asm volatile("mret");
}

void kernel_main() { test_lab3(); }