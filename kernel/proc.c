#include "def.h"

extern char trampoline[];

struct cpu cpus[NCPU];

struct proc proc[NPROC];

struct proc *initproc;

int nextpid = 1;
struct spinlock pid_lock;

struct spinlock wait_lock;

void procinit(void) {
  struct proc *p;

  initlock(&pid_lock, "nextpid");
  initlock(&wait_lock, "wait_lock");

  for (p = proc; p < &proc[NPROC]; p++) {
    initlock(&p->lock, "proc");
    p->state = UNUSED;
    p->kstack = KSTACK((int)(p - proc));
  }
}

int cpuid() {
  int id = r_tp();
  return id;
}

struct cpu *mycpu(void) {
  int id = cpuid();
  return &cpus[id];
}

struct proc *myproc(void) {
  push_off();
  struct cpu *c = mycpu();
  struct proc *p = c->proc;
  pop_off();
  return p;
}

void proc_freepagetable(pagetable_t pagetable, uint64 sz) {
  uvmunmap(pagetable, TRAMPOLINE, 1, 0);
  uvmunmap(pagetable, TRAPFRAME, 1, 0);
  uvmfree(pagetable, sz);
}

static void freeproc(struct proc *p) {
  if (p->trapframe)
    kfree((void *)p->trapframe);
  p->trapframe = 0;

  if (p->pagetable)
    proc_freepagetable(p->pagetable, p->sz);
  p->pagetable = 0;
  p->sz = 0;
  p->pid = 0;
  p->parent = 0;
  p->name[0] = 0;
  p->killed = 0;
  p->xstate = 0;
  p->chan = 0;
  p->state = UNUSED;
}

int allocpid() {
  int pid;

  acquire(&pid_lock);
  pid = nextpid;
  nextpid++;
  release(&pid_lock);

  return pid;
  ;
}

void forkret(void) {}

static struct proc *allocproc(void) {
  struct proc *p;

  // 查找进程表的空闲进程
  for (p = proc; p < &proc[NPROC]; p++) {
    acquire(&p->lock);
    if (p->state == UNUSED) {
      goto found;
    } else {
      release(&p->lock);
    }
  }
  return 0;

//
found:
  p->pid = allocpid();
  p->state = USED;

  if ((p->trapframe = (struct trapframe *)kalloc()) == 0) {
    freeproc(p);
    release(&p->lock);
    return 0;
  }

  p->pagetable = proc_pagetable(p);
  if (p->pagetable == 0) {
    freeproc(p);
    release(&p->lock);
    return 0;
  }

  memset(&p->context, 0, sizeof(p->context));
  p->context.ra = (uint64)forkret;
  p->context.sp = p->kstack + PGSIZE;

  return p;
}

void userinit(void)
{
  struct proc * p;

  p=allocproc();
  initproc=p;

//  p->cwd=namei("/");

  p->state=RUNNABLE;

  release(&p->lock);
}

int kfork(void) {
  // 创建子进程，将父进程的相关内容复制给子进程
  int i, pid;
  struct proc *np;
  struct proc *p = myproc();

  if ((np = allocproc()) == 0)
  // fail to alloc proc
  {
    return -1;
  }

  // copy parent's memory to child
  if (uvmcopy(p->pagetable, np->pagetable, p->sz) < 0) {
    freeproc(np);
    release(&np->lock);
    return -1;
  }

  np->sz = p->sz;

  *(np->trapframe) = *(p->trapframe);
  np->trapframe->a0 = 0;

  // TODO:copy file descriptor

  // TODO:copy cwd

  safestrcpy(np->name, p->name, sizeof(p->name));

  pid = np->pid;

  release(&np->lock);

  acquire(&wait_lock);
  np->parent = p;
  release(&wait_lock);

  acquire(&np->lock);
  np->state = RUNNABLE;
  release(&np->lock);

  return pid;
}

// 因为涉及到父子关系的修改，调用者需要持有wait_lock
void reparent(struct proc *p) {
  struct proc *pp;

  for (pp = proc; pp < &proc[NPROC]; pp++) {
    if (pp->parent == p) {
      pp->parent = initproc;
      wakeup(initproc);
    }
  }
}

void sched(void) {
  int intena;
  struct proc *p = myproc();

  // 正常调度的前提：持有进程的锁，
  //  其他进程锁未被持有->noff==1，
  //  进程状态不为running（否则不该进行调度），
  //  中断关闭
  if (!holding(&p->lock))
    panic("sched p->lock");
  if (mycpu()->noff != 1)
    panic("sched locks");
  if (p->state == RUNNING)
    panic("sched running");
  if (intr_get())
    panic("sched interruptible");

  intena = mycpu()->intena;
  swtch(&p->context, &mycpu()->context);
  mycpu()->intena = intena;
}

void kexit(int status) {
  struct proc *p = myproc();

  if (p == initproc) {
    panic("init exiting:should not exit first proc\n");
  }

  // TODO: close file descripors

  // TODO: release cwd

  // 将子进程交给init进程
  acquire(&wait_lock);
  reparent(p);

  // 父进程可能处于wait状态
  wakeup(p->parent);

  acquire(&p->lock);

  p->xstate = status;
  p->state = ZOMBIE;

  release(&wait_lock);

  //
  sched();
  panic("zombie exit");
}

int killed(struct proc *p) {
  int k;

  acquire(&p->lock);
  k = p->killed;
  release(&p->lock);
  return k;
}

void sleep(void *chan, struct spinlock *lk) {
  struct proc *p = myproc();

  acquire(&p->lock);
  release(lk);

  p->chan = chan;
  p->state = SLEEPING;

  sched();

  p->chan = 0;

  release(&p->lock);
  acquire(lk);
}

void wakeup(void *chan) {
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    acquire(&p->lock);
    if (p->state == SLEEPING && p->chan == chan) {
      p->state = RUNNABLE;
    }
    release(&p->lock);
  }
}

int kwait(uint64 addr) {
  struct proc *pp;
  int havekids, pid;
  struct proc *p = myproc();

  acquire(&wait_lock);

  for (;;) {
    havekids = 0;
    // 遍历进程表，寻找子进程,只回收状态为zombie的子进程
    for (pp = proc; pp < &proc[NPROC]; pp++) {
      if (pp->parent == p) {
        acquire(&pp->lock);

        havekids = 1;
        if (pp->state == ZOMBIE) {
          // found one zombie child
          pid = pp->pid;
          // 需要将子进程的退出状态复制到用户空间
          if (addr != 0 && (copyout(p->pagetable, addr, (char *)&pp->xstate,
                                    sizeof(pp->xstate)) < 0)) {
            release(&pp->lock);
            release(&wait_lock);
            return -1;
          }
          freeproc(pp);
          release(&pp->lock);
          release(&wait_lock);
          return pid;
        }
        release(&pp->lock);
      }
    }
    if (!havekids || killed(p)) {
      release(&wait_lock);
      return -1;
    }
    sleep(p, &wait_lock);
  }
}

void yield(void) {
  struct proc *p = myproc();

  acquire(&p->lock);
  p->state = RUNNABLE;
  release(&p->lock);

  sched();
}

void scheduler(void) {
  struct proc *p;
  struct cpu *c = mycpu();

  for (;;) {
    //进程可能在yield之前关中断（如时钟中断打断进程执行）
    //需要先开中断，保证os对中断的正常响应
    //否则试想：所有进程都在wait状态，而中断又被禁止，则该cpu陷入死锁，不会执行任何代码
    intr_on();
    //关中断进行进程调度
    intr_off();

    int found = 0;
    //简单的在进程表中找一个可运行的进程运行
    for (p = proc; p < &proc[NPROC]; p++) {
      acquire(&p->lock);
      if (p->state == RUNNABLE) {
        p->state = RUNNING;
        c->proc = p;

        //因为swtch会交换ra寄存器，所以ret返回到的就是对应进程的ra，而不是回到scheduler
        //sched函数会把c->context加载回寄存器，使得ret返回到scheduler中继续执行
        swtch(&c->context, &p->context);

        c->proc = 0;
        found = 1;
      }
      release(&p->lock);
    }

    if (found == 0) {
      asm volatile("wfi");
    }
  }
}

// 进程管理基本接口
struct proc* alloc_process(void) // 分配进程结构
{
  struct proc* p;

  p=allocproc();

  //p->cwd=namei("/");

  p->state=RUNNABLE;

  release(&p->lock);

  return p;
}
void free_process(struct proc *p) // 释放进程资源
{
  acquire(&p->lock);
  freeproc(p);
  release(&p->lock);
}
int create_process(void (*entry)(void)) // 创建新进程
{
  struct proc * p=alloc_process();

}
void exit_process(int status) // 终止当前进程
{

}
int wait_process(int *status) // 等待子进程
{

}