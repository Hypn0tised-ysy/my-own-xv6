#include "def.h"

// 每获取一次aquire，调用push_off，关闭中断，防止中断时获取一个已经被占据的锁（死锁）
void push_off(void) {
  int old = intr_get();

  intr_off();

  if (mycpu()->noff == 0) {
    mycpu()->intena = old;
  }
  mycpu()->noff += 1;
}

// 释放锁时调用
void pop_off(void) {
  struct cpu *c = mycpu();

  if (intr_get()) 
    panic("pop_off - interruptible");
  
  if (c->noff < 1) 
    panic("pop_off");

    c->noff -= 1;
  
  if (c->noff == 0 && c->intena) 
    intr_on();
  
}

void initlock(struct spinlock *lk, char *name) {
  lk->name = name;
  lk->locked = 0;
  lk->cpu = 0;
}

// 当前cpu是否持有锁
int holding(struct spinlock *lk) {
  int r;
  r = (lk->locked && lk->cpu == mycpu());
  return r;
}

void acquire(struct spinlock *lk) {
  push_off(); // 关闭中断
  if (holding(lk)) {
    panic("acquire");
  }
  // 自旋等待锁
  while (__sync_lock_test_and_set(&lk->locked, 1) != 0)
    ;

  __sync_synchronize(); // 内存屏障，防止编译器重排序

  // 获得锁后，记录当前cpu
  lk->cpu = mycpu();
  // if(strncmp(lk->name, "proc", 4))
  // printf("acquired spinlock: %s\n",lk->name);
}

void release(struct spinlock *lk) {
  if (!holding(lk)) {
    panic("release");
  }

  lk->cpu = 0;

  __sync_synchronize(); // 内存屏障，防止编译器重排序

  // 释放锁
  __sync_lock_release(&lk->locked);

  // if(strncmp(lk->name, "proc", 4))
  // printf("released spinlock: %s\n",lk->name);
  pop_off(); // 恢复中断状态
}
