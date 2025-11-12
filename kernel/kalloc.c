#pragma once
#include "def.h"

extern char end[]; // first address after kernel loaded from ELF file
// defined by the linker script in kernel.ld
void freerange(void *pa_start, void *pa_end);

struct run {
  struct run *next;
};

struct {
  struct run *freelist;
} kmem;

void kinit() {
  printf("end is %p\n", end);
  printf("PHYSTOP is %p\n", (void *)PHYSTOP);
  printf("kinit called\n");
  extern pagetable_t kernel_pagetable;
  printf("satp = 0x%lx\n", r_satp());
  printf("kernel_pagetable = %p\n", kernel_pagetable);
  printf("PHYSTOP = %p\n", (void *)PHYSTOP);
  freerange(end, (void *)PHYSTOP);
  printf("kinit completed\n");
}

void kfree(void *pa) {
  struct run *r;

  if (((uint64)pa % PGSIZE) != 0 || (char *)pa < end || (uint64)pa >= PHYSTOP)
    panic("kfree:wrong address to free\n");

  // Fill with junk to catch dangling refs.
  memset(pa, 1, PGSIZE);

  r = (struct run *)pa;

  r->next = kmem.freelist;
  kmem.freelist = r;
}

void freerange(void *pa_start, void *pa_end) {
  printf("freerange:pa_start: %p \n", pa_start);
  printf("freerange:pa_end: %p \n", pa_end);
  char *p;
  p = (char *)PGROUNDUP((uint64)pa_start);
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    kfree(p);
  }
  printf("freerange completed\n");
}

// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
void *kalloc(void) {
  struct run *r;

  r = kmem.freelist;
  if (r)
    kmem.freelist = r->next;

  if (r)
    memset((char *)r, 5, PGSIZE); // fill with junk
  return (void *)r;
}
