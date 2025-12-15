#include "def.h"

static int loadseg(pde_t *, uint64, struct inode *, uint, uint);

// map ELF permissions to PTE permission bits.
int flags2perm(int flags)
{
    int perm = 0;
    if(flags & 0x1)
      perm = PTE_X;
    if(flags & 0x2)
      perm |= PTE_W;
    return perm;
}

//
// the implementation of the exec() system call
// 加载exe文件,分配用户进程使用的页表和栈
int
kexec(char *path, char **argv)
{
  printf("kexec called to execute %s\n",path);
  //
  char *s, *last;
  int i, off;
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
  struct elfhdr elf;
  struct inode *ip;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  struct proc *p = myproc();

  begin_op();

  // Open the executable file.
  if((ip = namei(path)) == 0){
   printf("debug: exec: namei failed for %s\n", path);
    end_op();
    return -1;
  }
  ilock(ip);
//  printf("debug: exec: namei succeeded, reading ELF header...\n");

  // Read the ELF header.
  if(readi(ip, 0, (uint64)&elf, 0, sizeof(elf)) != sizeof(elf))
  {
   printf("debug: exec: read elf header failed\n");
    goto bad;
  }

  // Is this really an ELF file?
  if(elf.magic != ELF_MAGIC)
  {
   printf("debug: exec: not an elf file\n");
    goto bad;
  }
//  printf("debug: exec: ELF file validated, phoff=%d, phnum=%d\n", elf.phoff, elf.phnum);

  if((pagetable = proc_pagetable(p)) == 0)
  {
   printf("debug: exec: failed to get pagetable\n");
    goto bad;
  }

  // Load program into memory.
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
    if(readi(ip, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    {
      printf("debug: exec: failed to read program header %d\n", i);
      goto bad;
    }
    if(ph.type != ELF_PROG_LOAD)
      continue;
    if(ph.memsz < ph.filesz)
    {
      printf("debug: exec: program segment size mismatch\n");
      goto bad;
    }
    if(ph.vaddr + ph.memsz < ph.vaddr)
    {
      printf("debug: exec: address overflow in segment %d\n", i);
      goto bad;
    }
    if(ph.vaddr % PGSIZE != 0)
    {
      printf("debug: exec: unaligned segment address %p\n", ph.vaddr);
      goto bad;
    }
    
    uint64 sz1;
    if((sz1 = uvmalloc(pagetable, sz, ph.vaddr + ph.memsz, flags2perm(ph.flags))) == 0)
    {
      printf("debug: exec: failed to allocate memory for segment %d\n", i);
      goto bad;
    }
    sz = sz1;

    if(loadseg(pagetable, ph.vaddr, ip, ph.off, ph.filesz) < 0)
    {
      printf("debug: exec: failed to load segment %d\n", i);
      goto bad;
    }
    // printf("debug: exec: loaded segment %d at %p\n", i, ph.vaddr);
  }

  iunlockput(ip);
  end_op();
  ip = 0;

  p = myproc();
  uint64 oldsz = p->sz;

  // Allocate some pages at the next page boundary.
  // Make the first inaccessible as a stack guard.
  // Use the rest as the user stack.
  sz = PGROUNDUP(sz);
  // printf("debug: exec: stack size before allocation: %p\n", sz);

  uint64 sz1;
  if((sz1 = uvmalloc(pagetable, sz, sz + (USERSTACK+1)*PGSIZE, PTE_W)) == 0)
  {
    printf("debug: exec: failed to allocate user stack\n");
    goto bad;
  }
  sz = sz1;
  uvmclear(pagetable, sz - (USERSTACK+1)*PGSIZE);
  sp = sz;
  stackbase = sp - USERSTACK*PGSIZE;
  // printf("debug: exec: stack allocated at %p\n", stackbase);

  // Copy argument strings into new stack, remember their
  // addresses in ustack[].
  for(argc = 0; argv[argc]; argc++) {
    if(argc >= MAXARG)
    {
      printf("debug: exec: too many arguments\n");
      goto bad;
    }
    sp -= strlen(argv[argc]) + 1;
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    if(sp < stackbase)
    {
      printf("debug: exec: stack overflow\n");
      goto bad;
    }
    if(copyout(pagetable, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    {
      printf("debug: exec: failed to copy argument %d\n", argc);
      goto bad;
    }
    ustack[argc] = sp;
    // printf("debug: exec: copied argument %d to stack at %p\n", argc, sp);
  }
  ustack[argc] = 0;

  // push a copy of ustack[], the array of argv[] pointers.
  sp -= (argc+1) * sizeof(uint64);
  sp -= sp % 16;
  if(sp < stackbase)
  {
    printf("debug: exec: stack pointer overflow while pushing ustack\n");
    goto bad;
  }
  if(copyout(pagetable, sp, (char *)ustack, (argc+1)*sizeof(uint64)) < 0)
  {
    printf("debug: exec: failed to copy ustack\n");
    goto bad;
  }

  // a0 and a1 contain arguments to user main(argc, argv)
  // argc is returned via the system call return
  // value, which goes in a0.
  p->trapframe->a1 = sp;

  // Save program name for debugging.
  for(last=s=path; *s; s++)
    if(*s == '/')
      last = s+1;
  safestrcpy(p->name, last, sizeof(p->name));
  // printf("debug: exec: program name saved: %s\n", p->name);

  // Commit to the user image.
  oldpagetable = p->pagetable;
  p->pagetable = pagetable;
  p->sz = sz;
  p->trapframe->epc = elf.entry;  // initial program counter = ulib.c:start()
  p->trapframe->sp = sp; // initial stack pointer
  proc_freepagetable(oldpagetable, oldsz);

  return argc; // this ends up in a0, the first argument to main(argc, argv)

bad:
  if(pagetable)
    proc_freepagetable(pagetable, sz);
  if(ip){
    iunlockput(ip);
    end_op();
  }
  return -1;
}


// Load an ELF program segment into pagetable at virtual address va.
// va must be page-aligned
// and the pages from va to va+sz must already be mapped.
// Returns 0 on success, -1 on failure.
static int
loadseg(pagetable_t pagetable, uint64 va, struct inode *ip, uint offset, uint sz)
{
  uint i, n;
  uint64 pa;

  for(i = 0; i < sz; i += PGSIZE){
    pa = walkaddr(pagetable, va + i);
    if(pa == 0)
      panic("loadseg: address should exist");
    if(sz - i < PGSIZE)
      n = sz - i;
    else
      n = PGSIZE;
    if(readi(ip, 0, (uint64)pa, offset+i, n) != n)
      return -1;
  }
  
  return 0;
}
