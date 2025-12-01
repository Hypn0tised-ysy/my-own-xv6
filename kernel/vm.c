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

void dump_pagetable(pagetable_t pagetable, int level) {
  for (int i = 0; i < 512; i++) {
    pte_t pte = pagetable[i];
    if (pte & PTE_V) {
      for (int j = level; j < 2; j++)
        printf("  ");
      printf("%d: pte %p pa %p\n", i, (void *)pte, (void *)PTE2PA(pte));
      if (level < 2) {
        pagetable_t next = (pagetable_t)PTE2PA(pte);
        dump_pagetable(next, level - 1);
      }
    }
  }
}

void dump_kernel_pagetable() {
  printf("kernel pagetable:\n");
  dump_pagetable(kernel_pagetable, 2);
}

void kvminithart() {
  printf("kvminithart called\n");
  // wait for any previous writes to the page table memory to finish.
  sfence_vma();

  w_satp(MAKE_SATP(kernel_pagetable));

  // flush stale entries from the TLB.
  sfence_vma();
}

pagetable_t uvmcreate() {
  pagetable_t pagetable;
  pagetable = (pagetable_t)kalloc();
  if (pagetable == 0) {
    return 0;
  }
  memset(pagetable, 0, PGSIZE);
  return pagetable;
}

void uvmunmap(pagetable_t pagetable, uint64 va, uint64 npages, int do_free) {
  // 遍历页表，对所有有效的物理地址，进行kfree
  uint64 a;
  pte_t *pte;

  if (va % PGSIZE != 0)
    panic("uvmunmap:va not aligned");

  for (a = va; a < va + npages * PGSIZE; a += PGSIZE) {
    pte = walk(pagetable, a, 0);
    if (pte == 0)
      continue;
    if ((*pte & PTE_V) == 0)
      continue;
    if (do_free) {
      uint64 pa = PTE2PA(*pte);
      kfree((void *)pa);
    }
    *pte = 0;
  }
}

// 逐级释放页表
void freewalk(pagetable_t pagetable) {
  // 释放页表的过程，应该先调用uvmunmap释放所有映射的物理内存，
  // 然后递归地释放下一级页表，最后释放当前页表本身
  // freewalk不负责释放叶节点，只负责释放上层页表
  for (int i = 0; i < 512; i++) {
    pte_t pte = pagetable[i];
    if ((pte & PTE_V) && (pte & (PTE_R | PTE_W | PTE_X)) == 0) {
      // 页表项指向下一级页表
      uint64 child = PTE2PA(pte);
      freewalk((pagetable_t)child);
      pagetable[i] = 0;
    } else if (pte & PTE_V) {
      panic("freewalk: leaf");
    }
    kfree((void *)pagetable);
  }
}

void uvmfree(pagetable_t pagetable, uint64 sz) {
  if (sz > 0)
    uvmunmap(pagetable, 0, PGROUNDUP(sz) / PGSIZE, 1);

  freewalk(pagetable);
}

// 对于当前进程，添加对虚拟地址va的映射
uint64 vmfault(pagetable_t pagetable, uint64 va, int read) {
  uint64 mem;
  struct proc *p = myproc();

  if (va >= p->sz)
    return 0;

  va = PGROUNDDOWN(va);
  if (ismapped(pagetable, va))
    return 0;

  mem = (uint64)kalloc();
  if (mem == 0)
    return 0;

  memset((void *)mem, 0, PGSIZE);
  if (mappages(p->pagetable, va, PGSIZE, mem, PTE_R | PTE_W | PTE_U) < 0) {
    kfree((void *)mem);
    return 0;
  }

  return mem;
}

int ismapped(pagetable_t pagetable, uint64 va) {
  pte_t *pte;

  pte = walk(pagetable, va, 0);
  if (pte == 0)
    return 0;
  if (*pte & PTE_V)
    return 1;
  return 0;
}

// copy content from kernel to user
int copyout(pagetable_t pagetable, uint64 dstva, char *src, uint64 len) {
  //将src的内容复制到用户进程的页表中
  //如果dstva对应的物理内存不存在，那么就给该虚拟地址分配一个物理页

  uint64 n, va0, pa0;
  pte_t *pte;

  while (len > 0) {
    va0 = PGROUNDDOWN(dstva);
    if (va0 >= MAXVA)
      return -1;

    pa0 = walkaddr(pagetable, va0);
    if (pa0 == 0) {
      if ((pa0 = vmfault(pagetable, va0, 0)) == 0) {
        return -1;
      }
    }

    pte = walk(pagetable, va0, 0);

    if ((*pte & PTE_W) == 0)
      return -1;

    n = PGSIZE - (dstva - va0);
    if (n > len)
      n = len;
    memmove((void *)(pa0 + (dstva - va0)), src, n);

    len -= n;
    src += n;
    dstva += n;
  }
  return 0;
}