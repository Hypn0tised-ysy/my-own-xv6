// init: The initial user-level program
#include "../kernel/types.h"
#include "../kernel/stat.h"
#include "../kernel/spinlock.h"
#include "../kernel/sleeplock.h"
#include "../kernel/fs.h"
#include "../kernel/file.h"
#include "user.h"
#include "../kernel/fcntl.h"

#include "stddef.h"

char *argv[] = {};

void test_basic_syscalls(void) {
  printf("\nTesting basic system calls...\n");

  int pid = getpid();
  printf("curretn pid: %d\n", pid);

  int child_pid = fork();
  if (child_pid == 0) {
    printf("child process: PID=%d\n", getpid());
    exit(42);
  } else if (child_pid > 0) {
    int status;
    wait(&status);
    printf("child exited with status: %d\n", status);
  } else {
    printf("fork failed!\n");
  }
}

void test_parameter_passing(void) {
  printf("\nTesting parameter passing...\n");
  // 测试不同类型参数的传递 2
  char buffer[] = "Hello, World!";
  int fd = open("/dev/console", O_RDWR);

  if (fd >= 0) {
    int bytes_written = write(fd, buffer, strlen(buffer));
    printf("Wrote %d bytes\n", bytes_written);
    close(fd);
  }

  // 测试边界情况
  write(-1, buffer, 10); // 无效文件描述符
  write(fd, NULL, 10);   // 空指针
  write(fd, buffer, -1); // 负数长度
}

void test_syscall_performance(void) { 
uint64 start_time = get_time(); 

// 大量系统调用测试 
for (int i = 0; i < 10000; i++) { 
getpid(); // 简单的系统调用 
} 

uint64 end_time = get_time(); 
printf("10000 getpid() calls took %lu cycles\n", 
end_time - start_time); 
}

int main(void) {
  printf("\n!!!start executing syscalltest!!!\n\n");

  test_basic_syscalls();

  test_syscall_performance();

  test_parameter_passing();

  printf("\n!!!end executing syscalltest!!!\n\n");

  return 0;

}
