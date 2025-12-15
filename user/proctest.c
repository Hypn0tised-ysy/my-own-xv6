// init: The initial user-level program
#include "../kernel/types.h"
#include "../kernel/stat.h"
#include "../kernel/spinlock.h"
#include "../kernel/sleeplock.h"
#include "../kernel/fs.h"
#include "../kernel/file.h"
#include "user.h"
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
