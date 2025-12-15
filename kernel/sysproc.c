#include "def.h"  

uint64
sys_exit(void)
{
  int n;
  argint(0, &n);
  kexit(n);
  return 0;  // not reached
}

uint64
sys_getpid(void)
{
  return myproc()->pid;
}

uint64
sys_fork(void)
{
  return kfork();
}

uint64
sys_wait(void)
{
  uint64 p;
  argaddr(0, &p);
  return kwait(p);
}

uint64
sys_kill(void)
{
  int pid;

  argint(0, &pid);
  return kkill(pid);
}

//只打印字符串，不支持可变参数，因为系统调用的机制，感觉支持可变参数会很麻烦
uint64 sys_user_printf(void)
{
    char* str;
    //max not important
    if(argstr(0,str ,100)<0)
    return -1;;

    printf(str);
    return 0;    
}

uint64
sys_sbrk(void)
{
  uint64 addr;
  int t;
  int n;

  argint(0, &n);
  argint(1, &t);
  addr = myproc()->sz;

  if(t == SBRK_EAGER || n < 0) {
    if(growproc(n) < 0) {
      return -1;
    }
  } else {
    // Lazily allocate memory for this process: increase its memory
    // size but don't allocate memory. If the processes uses the
    // memory, vmfault() will allocate it.
    if(addr + n < addr)
      return -1;
    myproc()->sz += n;
  }
  return addr;
}

uint64
sys_crashlog(void)
{
  int enable, point;
  argint(0, &enable);
  argint(1, &point);
  crash_in_commit = enable;
  crash_point = point;
  return 0;
}