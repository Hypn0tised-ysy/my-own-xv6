// init: The initial user-level program
#include "../kernel/types.h"
#include "../kernel/stat.h"
#include "../kernel/spinlock.h"
#include "../kernel/sleeplock.h"
#include "../kernel/fs.h"
#include "../kernel/file.h"
#include "../user/user.h"
#include "../kernel/fcntl.h"

void int_to_str(int x, char *buf) {
  int neg = 0;
  if (x < 0) {
    neg = 1;
    x = -x;
  }

  // 先把每一位倒序写入
  int i = 0;
  if (x == 0) {
    buf[i++] = '0';
  } else {
    while (x > 0) {
      buf[i++] = (x % 10) + '0';
      x /= 10;
    }
  }

  // 如果是负数，补 '-'
  if (neg) {
    buf[i++] = '-';
  }

  buf[i] = '\0';

  // 翻转字符串
  int left = 0, right = i - 1;
  while (left < right) {
    char t = buf[left];
    buf[left] = buf[right];
    buf[right] = t;
    left++;
    right--;
  }
}

void cpu_intensive_task(int id) {
  printf("\nchild : start executing...\n\n");
  volatile int whatever = 0;
  for (int i = 0; i < 100000000; i++) {
    whatever += 2 * i - i;
  }
  printf("\nchild : complete task, outcome = %d from pid:%d\n\n",whatever,getpid());
}



int testsched() {
  printf("\ntestsched: begin\n\n");

  int nchild = 3;
  for (int i = 0; i < nchild; i++) {
    int pid = fork();
    if (pid < 0) {
      printf("testsched: fork failed\n");
      exit(1);
    }
    if (pid == 0) {
      // child
      cpu_intensive_task(i);
      exit(0);
    }
    // parent: fall through,去创建下一个子进程
  }

  // parent: wait all children
  int status;
  while (wait(&status) > 0) {
    // 可根据 status 做点检查
  }

  printf("\ntestsched: end\n\n");
  exit(0);
}

struct semaphore {
  int fd[2];  // fd[0] = read end, fd[1] = write end
};

/* ---------------------------
   semaphore_init: 初始化信号量
   value = 初始计数值
   --------------------------- */
void
sem_init(struct semaphore *s, int value)
{
  if (pipe(s->fd) < 0) {
    printf("sem_init: pipe failed\n");
    exit(1);
  }

  // 向 pipe 写入 value 个字节 → 表示信号量的计数初始值
  for (int i = 0; i < value; i++) {
    if (write(s->fd[1], "x", 1) != 1) {
      printf("sem_init: initial write failed\n");
      exit(1);
    }
  }
  printf("sem_init finished\n");
}

/* ---------------------------
   sem_wait (P 操作)
   若计数 > 0：立刻 read 成功
   若计数 == 0：pipe 空 → read 阻塞等待
   --------------------------- */
void
sem_wait(struct semaphore *s)
{
  char ch;
  // 当 pipe 为空时，read 会阻塞，直到 post 写入一个字节
  if (read(s->fd[0], &ch, 1) != 1) {
    printf("sem_wait: read failed\n");
    exit(1);
  }
}

/* ---------------------------
   sem_post (V 操作)
   直接写 1 个字节到 pipe → 相当于计数 +1
   如果有进程在等待，会被唤醒
   --------------------------- */
void
sem_post(struct semaphore *s)
{
  char ch = 'x';
  if (write(s->fd[1], &ch, 1) != 1) {
    printf("sem_post: write failed\n");
    exit(1);
  }
}

/* ---------------------------
   sem_close
   释放信号量相关的 pipe
   --------------------------- */
void
sem_close(struct semaphore *s)
{
  close(s->fd[0]);
  close(s->fd[1]);
}

// 子进程 A：先执行的一方
void
childA(struct semaphore *sa, struct semaphore *sb, int rounds)
{
  for (int i = 0; i < rounds; i++) {
    sem_wait(sa);  // 等待“轮到我 A 了”
    printf("[child A] round %d (pid=%d)\n", i, getpid());
    sem_post(sb);  // 通知 B 可以执行了
  }
  exit(0);
}

// 子进程 B：后执行的一方
void
childB(struct semaphore *sa, struct semaphore *sb, int rounds)
{
  for (int i = 0; i < rounds; i++) {
    sem_wait(sb);  // 等待“轮到我 B 了”
    printf("[child B] round %d (pid=%d)\n", i, getpid());
    sem_post(sa);  // 通知 A 可以执行下一轮
  }
  exit(0);
}

// 一个完整的同步测试：两个子进程严格交替打印
void
test_sync_between_children(void)
{
  printf("== sync test: two children alternating with user-level semaphores ==\n");

  struct semaphore sa, sb;
  sem_init(&sa, 1);  // A 先执行
  sem_init(&sb, 0);  // B 需要等待 A

  int rounds = 10;

  int pidA = fork();
  if (pidA < 0) {
    printf("fork A failed\n");
    exit(1);
  }
  if (pidA == 0) {
    // 在子进程中调用 childA，注意 sa/sb 在 fork 后仍然可用，
    // 因为只是复制的 fd 整数，它们指向同一组 pipe。
    childA(&sa, &sb, rounds);
  }

  int pidB = fork();
  if (pidB < 0) {
    printf("fork B failed\n");
    exit(1);
  }
  if (pidB == 0) {
    childB(&sa, &sb, rounds);
  }

  // 父进程：等两个子进程结束
  wait(0);
  wait(0);

  // 父进程关闭自己的 pipe 端（不是必须，但比较干净）
  sem_close(&sa);
  sem_close(&sb);

  printf("== sync test finished ==\n");
}
char *argv[] = {};

int main(void) {
  printf("\n!!!start executing proctest!!!\n\n");

  int child = 2;
  for (int i = 0; i < child; i++) {
    int pid = fork();
    if (pid < 0) {
      printf("testsched: fork failed\n");
      exit(1);
    }
    if (pid == 0) {
      // child
      if (i == 0) {
        testsched();
        exit(0);
      }
      if (i == 1) {
        // test_sync_between_children();
        exit(0);
      }
    }
  }

  wait(0);
  wait(0);

}
