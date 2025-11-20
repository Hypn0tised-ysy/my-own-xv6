#include "color.h"
#include "memlayout.h"
#include "param.h"
#include "riscv.h"
#include "types.h"
#include "assert.h"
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
void *memset(void *dst, int c, uint n);

// kalloc.c
void *kalloc(void);
void kfree(void *pa);
void kinit();
void kvminit(void);
void kvminithart();
void dump_kernel_pagetable();

// vm.c
pagetable_t uvmcreate(void);
int mappages(pagetable_t pagetable, uint64 va, uint64 size, uint64 pa,
             int perm);

pte_t *walk(pagetable_t pagetable, uint64 va, int alloc);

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

