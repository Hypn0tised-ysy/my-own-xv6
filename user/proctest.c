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

// 用管道模拟信号量操作
// P操作：从管道读1字节，若空则阻塞
void sem_p(int p[]) {
    char c;
    if (read(p[0], &c, 1) != 1) {
        printf("sem_p: read error\n");
        exit(1);
    }
}

// V操作：向管道写1字节，唤醒读取者
void sem_v(int p[]) {
    char c = 'x';
    if (write(p[1], &c, 1) != 1) {
        printf("sem_v: write error\n");
        exit(1);
    }
}

// --------------------------------------------------------
// 生产者-消费者测试
// --------------------------------------------------------
void test_producer_consumer(void) {
    printf("\n=== Test Producer-Consumer (Pipe Sync) ===\n");

    int p_empty[2]; // 信号量：空槽位数 (初始 N)
    int p_full[2];  // 信号量：满槽位数 (初始 0)
    int data_pipe[2]; // 用于传输实际数据

    if (pipe(p_empty) < 0 || pipe(p_full) < 0 || pipe(data_pipe) < 0) {
        printf("pipe failed\n");
        exit(1);
    }

    // 初始化 p_empty：假设缓冲区大小为 3
    // 向 p_empty 管道写入 3 个字节，代表有 3 个空位
    int BUFFER_SIZE = 3;
    for (int i = 0; i < BUFFER_SIZE; i++) {
        sem_v(p_empty);
    }
    // p_full 初始为空，代表当前有 0 个数据，不需要初始化写入

    int pid = fork();
    if (pid < 0) {
        printf("fork failed\n");
        exit(1);
    }

    if (pid == 0) {
        // ============= 消费者 (Child) =============
        // 消费者循环消费 5 个数据
        for (int i = 0; i < 5; i++) {
            printf("  [Consumer] Waiting for data...\n");
            
            // 1. 等待 full (P操作)
            sem_p(p_full);

            // 2. 读取数据 (临界区)
            int val;
            if (read(data_pipe[0], &val, sizeof(val)) != sizeof(val)) {
                printf("read data failed\n");
                exit(1);
            }
            printf("  [Consumer] Consumed: %d\n", val);

            for(int i=0;i<10000000;i++);

            // 3. 释放 empty (V操作)
            sem_v(p_empty);
        }
        printf("  [Consumer] Done.\n");
        exit(0);

    } else {
        // ============= 生产者 (Parent) =============
        // 生产者生产 5 个数据
        for (int i = 0; i < 5; i++) {
            printf("[Producer] Waiting for empty slot...\n");
            
            // 1. 等待 empty (P操作)
            sem_p(p_empty);

            // 2. 生产数据 (临界区)
            int val = i * 100 + 99;
            printf("[Producer] Producing: %d\n", val);
            if (write(data_pipe[1], &val, sizeof(val)) != sizeof(val)) {
                printf("write data failed\n");
                exit(1);
            }

            // 3. 增加 full (V操作)
            sem_v(p_full);
        }

        // 等待子进程结束
        wait(0);
        printf("=== Producer-Consumer Test Passed ===\n\n");

        // 关闭管道
        close(p_empty[0]); close(p_empty[1]);
        close(p_full[0]);  close(p_full[1]);
        close(data_pipe[0]); close(data_pipe[1]);
    }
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
        //test_producer_consumer();
        exit(0);
      }
    }
  }

  wait(0);
  wait(0);

}
