#include "color.h"
#include "memlayout.h"
#include "param.h"
#include "riscv.h"
#include "types.h"
#include "assert.h"
#include "spinlock.h"
#include "proc.h"
#include "virtio.h"

// console.c
void consoleinit(void);
void consoleintr(int);
void consputc(int);
void consputs(char *s);

// printf.c
int printf(char *, ...) __attribute__((format(printf, 1, 2)));
void panic(char *) __attribute__((noreturn));
void printfinit(void);
void printf_color(int color, char *fmt, ...);
void panic(char *s);

void clear_line(void);
void clear_screen(void);

void cursor_goto_xy(int x, int y);

// uart.c
void uartinit(void);
void uartintr(void);
void uartwrite(char[], int);
void uartputc_sync(int);
int uartgetc(void);

void uart_putc(char c);
void uart_puts(const char *s);

// string.c
int             memcmp(const void*, const void*, uint);
void*           memmove(void*, const void*, uint);
void*           memset(void*, int, uint);
char*           safestrcpy(char*, const char*, int);
int             strlen(const char*);
int             strncmp(const char*, const char*, uint);
char*           strncpy(char*, const char*, int);

// kalloc.c
void *kalloc(void);
void kfree(void *pa);
void kinit();
void kvminit(void);
void kvminithart();
void dump_kernel_pagetable();

// vm.c

pte_t *walk(pagetable_t pagetable, uint64 va, int alloc);

void            kvminit(void);
void            kvminithart(void);
void            kvmmap(pagetable_t, uint64, uint64, uint64, int);
int             mappages(pagetable_t, uint64, uint64, uint64, int);
pagetable_t     uvmcreate(void);
uint64          uvmalloc(pagetable_t, uint64, uint64, int);
uint64          uvmdealloc(pagetable_t, uint64, uint64);
int             uvmcopy(pagetable_t, pagetable_t, uint64);
void            uvmfree(pagetable_t, uint64);
void            uvmunmap(pagetable_t, uint64, uint64, int);
void            uvmclear(pagetable_t, uint64);
pte_t *         walk(pagetable_t, uint64, int);
uint64          walkaddr(pagetable_t, uint64);
int             copyout(pagetable_t, uint64, char *, uint64);
int             copyin(pagetable_t, char *, uint64, uint64);
int             copyinstr(pagetable_t, char *, uint64, uint64);
int             ismapped(pagetable_t, uint64);
uint64          vmfault(pagetable_t, uint64, int);

//trap.c
void trapinithart(void);

// plic.c
void            plicinit(void);
void            plicinithart(void);
int             plic_claim(void);
void            plic_complete(int);

// virtio_disk.c
void            virtio_disk_init(void);
//void            virtio_disk_rw(struct buf *, int);
void            virtio_disk_intr(void);

// proc.c
int             cpuid(void);
void            kexit(int);
int             kfork(void);
int             growproc(int);
void            proc_mapstacks(pagetable_t);
pagetable_t     proc_pagetable(struct proc *);
void            proc_freepagetable(pagetable_t, uint64);
int             kkill(int);
int             killed(struct proc*);
void            setkilled(struct proc*);
struct cpu*     mycpu(void);
struct proc*    myproc();
void            procinit(void);
void            scheduler(void) __attribute__((noreturn));
void            sched(void);
void            sleep(void*, struct spinlock*);
void            userinit(void);
int             kwait(uint64);
void            wakeup(void*);
void            yield(void);
int             either_copyout(int user_dst, uint64 dst, void *src, uint64 len);
int             either_copyin(void *dst, int user_src, uint64 src, uint64 len);
void            procdump(void);

// 进程管理基本接口
struct proc* alloc_process(void); // 分配进程结构
void free_process(struct proc *p); // 释放进程资源
int create_process(void (*entry)(void)); // 创建新进程
void exit_process(int status); // 终止当前进程
int wait_process(int *status); // 等待子进程

// spinlock.c
void            acquire(struct spinlock*);
int             holding(struct spinlock*);
void            initlock(struct spinlock*, char*);
void            release(struct spinlock*);
void            push_off(void);
void            pop_off(void);

//swtch.S
void swtch(struct context*,struct context*);