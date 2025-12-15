#include "user.h"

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

void printf_pid(int pid) {
  char *pid_str;
  int_to_str(pid, pid_str);
  user_printf("current PID: ");
  user_printf(pid_str);
  user_printf("\n");
}

void printf_child_status(int status) {
  char *status_str;
  int_to_str(status, status_str);
  user_printf("child exit with status: ");
  user_printf(status_str);
  user_printf("\n");
}

void printf_time_cost(int time) {
  char *time_str;
  int_to_str(time, time_str);
  user_printf("consumes time: ");
  user_printf(time_str);
  user_printf("\n");
}

void test_basic_syscalls(void) {
  user_printf("Testing basic system calls...\n");

  int pid = getpid();
  printf_pid(pid);

  // fork test
  int child_pid = fork();
  // child
  if (child_pid == 0) {
    user_printf("child:\n");
    printf_pid(getpid());
  }
  // parent
  else if (child_pid > 0) {
    int status;
    wait(&status);
    printf_child_status(status);
  } else {
    user_printf("fork failed! \n");
  }
}

uint64 get_time() {
  uint64 x;
  asm volatile("csrr %0, time" : "=r"(x));
  return x;
}

void test_syscall_performance(void) {
  uint64 start_time = get_time();

  for (int i = 0; i < 1000 : i++) {
    getpid();
  }

  uint64 end_time = get_time();
}

int usertest() {
  test_basic_syscalls();
  test_syscall_performance();
  exit(0);
}