#include "def.h"

// Prototypes for the functions that handle system calls.
extern uint64 sys_fork(void);
extern uint64 sys_exit(void);
extern uint64 sys_wait(void);
extern uint64 sys_pipe(void);
extern uint64 sys_read(void);
extern uint64 sys_kill(void);
extern uint64 sys_exec(void);
extern uint64 sys_fstat(void);
extern uint64 sys_chdir(void);
extern uint64 sys_dup(void);
extern uint64 sys_getpid(void);
extern uint64 sys_sbrk(void);
uint64 sys_pause(void) {}
uint64 sys_uptime(void) {}
extern uint64 sys_open(void);
extern uint64 sys_write(void);
extern uint64 sys_mknod(void);
extern uint64 sys_unlink(void);
extern uint64 sys_link(void);
extern uint64 sys_mkdir(void);
extern uint64 sys_close(void);

extern uint64 sys_user_printf(void);
extern uint64 sys_crashlog(void);

uint64 sys_get_time(void) { return r_time(); }

// An array mapping syscall numbers from syscall.h
// to the function that handles the system call.
static uint64 (*syscalls[])(void) = {[SYS_fork] sys_fork,
                                     [SYS_exit] sys_exit,
                                     [SYS_wait] sys_wait,
                                     [SYS_pipe] sys_pipe,
                                     [SYS_read] sys_read,
                                     [SYS_kill] sys_kill,
                                     [SYS_exec] sys_exec,
                                     [SYS_fstat] sys_fstat,
                                     [SYS_chdir] sys_chdir,
                                     [SYS_dup] sys_dup,
                                     [SYS_getpid] sys_getpid,
                                     [SYS_sbrk] sys_sbrk,
                                     [SYS_pause] sys_pause,
                                     [SYS_uptime] sys_uptime,
                                     [SYS_open] sys_open,
                                     [SYS_write] sys_write,
                                     [SYS_mknod] sys_mknod,
                                     [SYS_unlink] sys_unlink,
                                     [SYS_link] sys_link,
                                     [SYS_mkdir] sys_mkdir,
                                     [SYS_close] sys_close,
                                     [SYS_user_printf] sys_user_printf,
                                     [SYS_get_time] sys_get_time,
                                     [SYS_crashlog] sys_crashlog
}
;

// 从用户态的目标地址，取出对应的地址
int fetchaddr(uint64 addr, uint64 *ip) {
  struct proc *p = myproc();
  if (addr >= p->sz ||
      addr + sizeof(uint64) > p->sz) // both tests needed, in case of overflow
    return -1;
  if (copyin(p->pagetable, (char *)ip, addr, sizeof(*ip)) != 0)
    return -1;
  return 0;
}

int fetchstr(uint64 addr, char *buf, int max) {
  struct proc *p = myproc();
  if (copyinstr(p->pagetable, buf, addr, max) < 0)
    return -1;
  return strlen(buf);
}

// 从用户进程的trapframe中取出第n个参数
static uint64 argraw(int n) {
  struct proc *p = myproc();
  switch (n) {
  case 0:
    return p->trapframe->a0;
  case 1:
    return p->trapframe->a1;
  case 2:
    return p->trapframe->a2;
  case 3:
    return p->trapframe->a3;
  case 4:
    return p->trapframe->a4;
  case 5:
    return p->trapframe->a5;
  }

  panic("argraw");
  return -1;
}

// 将trapframe的参数以什么样的格式读出来
// int:32bit int addr:pointer, str: string
void argint(int n, int *ip) { *ip = argraw(n); }

void argaddr(int n, uint64 *ip) { *ip = argraw(n); }

int argstr(int n, char *buf, int max) {
  uint64 addr;
  argaddr(n, &addr);
  return fetchstr(addr, buf, max);
}

void syscall(void) {
  int num;
  struct proc *p = myproc();

  // a7放的是系统调用号
  num = p->trapframe->a7;
  if (num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    // Use num to lookup the system call function for num, call it,
    // and store its return value in p->trapframe->a0
    // a0保存系统调用的结果
    p->trapframe->a0 = syscalls[num]();
  } else {
    printf("%d %s: unknown sys call %d\n", p->pid, p->name, num);
    p->trapframe->a0 = -1;
  }
}