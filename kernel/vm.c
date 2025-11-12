#pragma once  
#include "def.h"

extern char etext[];

pagetable_t kernel_pagetable;

int mappages(pagetable_t pagetable, uint64 va, uint64 size, uint64 pa,
              int perm);

void kvmmap(pagetable_t kpgtbl, uint64 va, uint64 pa, uint64 sz, int perm);

pagetable_t kvmake(void) {
  printf("kvmake called\n");
  pagetable_t kpgtbl;

  kpgtbl = (pagetable_t)kalloc();
  memset(kpgtbl, 0, PGSIZE);

  // uart registers
  kvmmap(kpgtbl, UART0, UART0, PGSIZE, PTE_R | PTE_W);

  // virtio mmio disk interface
  kvmmap(kpgtbl, VIRTIO0, VIRTIO0, PGSIZE, PTE_R | PTE_W);

  // PLIC
  kvmmap(kpgtbl, PLIC, PLIC, 0x4000000, PTE_R | PTE_W);

  // map kernel text executable and read-only.
  kvmmap(kpgtbl, KERNBASE, KERNBASE, (uint64)etext - KERNBASE, PTE_R | PTE_X);

  // map kernel data and the physical RAM we'll make use of.
  kvmmap(kpgtbl, (uint64)etext, (uint64)etext, PHYSTOP - (uint64)etext,
         PTE_R | PTE_W);

           printf("kvmake return\n");
  return kpgtbl;
}

void kvmmap(pagetable_t kpgtbl, uint64 va, uint64 pa, uint64 sz, int perm) {
  if (mappages(kpgtbl, va, sz, pa, perm) != 0)
    panic("kvmmap");
}

pte_t *walk(pagetable_t pagetable, uint64 va, int alloc) {
  if (va >= MAXVA)
    panic("walk");

  for (int level = 2; level > 0; level--) {
    pte_t *pte = &pagetable[PX(level, va)];
    if (*pte & PTE_V) {
      pagetable = (pagetable_t)PTE2PA(*pte);
    } else {
      if (!alloc || (pagetable = (pde_t *)kalloc()) == 0)
        return 0;
      memset(pagetable, 0, PGSIZE);
      *pte = PA2PTE(pagetable) | PTE_V;
    }
  }
  return &pagetable[PX(0, va)];
}

int mappages(pagetable_t pagetable, uint64 va, uint64 size, uint64 pa,
             int perm) {
  uint64 a, last;
  pte_t *pte;

  if ((va % PGSIZE) != 0)
    panic("mappages: va not aligned");

  if ((size % PGSIZE) != 0)
    panic("mappages: size not aligned");

  if (size == 0)
    panic("mappages: size shouldn't be zero");

  a = va;
  last = va + size - PGSIZE;
  for (;;) {
    if ((pte = walk(pagetable, a, 1)) == 0)
      return -1;
    if (*pte & PTE_V)
      panic("mappages: remap");
    *pte = PA2PTE(pa) | perm | PTE_V;
    if (a == last)
      break;
    a += PGSIZE;
    pa += PGSIZE;
  }
  return 0;
}

void kvminit(void) {
    printf("kvminit called\n");
  kernel_pagetable = kvmake();
}

void dump_pagetable(pagetable_t pagetable,int level)
{
    for(int i=0;i<512;i++)
    {
        pte_t pte=pagetable[i];
        if(pte & PTE_V)
        {
        for(int j=level;j<2;j++)
            printf("  ");
        printf("%d: pte %p pa %p\n",i,(void*)pte,(void*)PTE2PA(pte));
        if(level<2)
        {
            pagetable_t next=(pagetable_t)PTE2PA(pte);
            dump_pagetable(next,level-1);
        }
        }
    }
}

void dump_kernel_pagetable()
{
    printf("kernel pagetable:\n");
    dump_pagetable(kernel_pagetable,2);
}

void
kvminithart()
{
  printf("kvminithart called\n");
  // wait for any previous writes to the page table memory to finish.
  sfence_vma();

  w_satp(MAKE_SATP(kernel_pagetable));

  // flush stale entries from the TLB.
  sfence_vma();
}

pagetable_t uvmcreate()
{
  pagetable_t pagetable;
  pagetable=(pagetable_t)kalloc();
  if(pagetable==0)
  {
    return 0;
  }
  memset(pagetable,0,PGSIZE);
  return pagetable;
}