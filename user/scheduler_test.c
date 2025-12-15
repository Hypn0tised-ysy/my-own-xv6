// user/testsched.c
#include "../kernel/def.h"
#include "user.h"

void
cpu_intensive_task(int id)
{
  printf("child %d: start executing...\n", id);
  volatile int whatever = 0;
  for (int i = 0; i < 100000000; i++) {
    whatever += 2 * i - i;
  }
  printf("child %d: complete task, outcome = %d\n", id, whatever);
}

int
main(int argc, char *argv[])
{
  printf("testsched: begin\n");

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

  printf("testsched: end\n");
  exit(0);
}
