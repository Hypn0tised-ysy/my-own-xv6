// init: The initial user-level program
#include "../kernel/types.h"
#include "../kernel/stat.h"
#include "../kernel/spinlock.h"
#include "../kernel/sleeplock.h"
#include "../kernel/fs.h"
#include "../kernel/fcntl.h"
#include "../kernel/file.h"
#include "user.h"

#include "stddef.h"

char *argv[] = {};

void test_filesystem_integrity(void) {
  printf("testing filesystem integrity...\n");

  int fd = open("testfile", O_CREATE | O_RDWR);
  if (fd < 0) {
    printf("fd < 0 \n");
  }

  char buffer[] = "filesystem,!?!?";
  int bytes = write(fd, buffer, strlen(buffer));
  if (bytes != strlen(buffer)) {
    printf("bytes != strlen of buffer\n");
  }
  close(fd);

  fd = open("testfile", O_RDONLY);
  if (fd < 0) {
    printf("fd < 0 \n");
  }

  char read_buffer[64];
  bytes = read(fd, read_buffer, sizeof(read_buffer));
  read_buffer[bytes] = '\0';

  if (strcmp(buffer, read_buffer) != 0) {
    printf("buffer != read buffer\n");
  }

  unlink("testfile");

  printf("filesyetem integrity test passed!\n");
}

void test_concurrent_access(void) {
  printf("testing concurrent file access...\n");

  for (int i = 0; i < 4; i++) {
    if (fork() == 0) {
      char filename[32];
      snprintf(filename, sizeof(filename), "test_%d", i);

      for (int j = 0; j < 100; j++) {
        int fd = open(filename, O_CREATE | O_RDWR);
        if (fd >= 0) {
          write(fd, &j, sizeof(j));
          close(fd);
          unlink(filename);
        }
      }
      exit(0);
    }
  }
  for (int i = 0; i < 4; i++) {
    wait(NULL);
  }

  printf("concurrent access test completed\n");
}

void test_filesystem_performance(void) {
  printf("Testing filesystem performance…\n");
  uint64 start_time = get_time();

  // 大量小文件测试 5
  for (int i = 0; i < 1000; i++) {
    char filename[32];
    snprintf(filename, sizeof(filename), "small_%d", i);
    int fd = open(filename, O_CREATE | O_RDWR);
    write(fd, "test", 4);
    close(fd);
  }
  uint64 small_files_time = get_time() - start_time;

  // 大文件测试
  start_time = get_time();
  int fd = open("large_file", O_CREATE | O_RDWR);
  char large_buffer[4096];
  for (int i = 0; i < 1024; i++) { // 4MB文件
    write(fd, large_buffer, sizeof(large_buffer));
  }
  close(fd);
  uint64 large_file_time = get_time() - start_time;
  printf("Small files (1000x4B): %lu cycles\n", small_files_time);
  printf("Large file (1x4MB): %lu cycles\n", large_file_time);

  // 清理测试文件
  for (int i = 0; i < 1000; i++) {
    char filename[32];
    snprintf(filename, sizeof(filename), "small_%d", i);
    unlink(filename);
  }
  unlink("large_file");
}

void   test_log_recover()
{
printf("fstest: start\n");

  // 选择一个崩溃点
  int point = 3;   // 举例：写完 header 后崩溃
  crashlog(1, point);
  printf("fstest: will crash in commit at point %d\n", point);

  int fd = open("foo", O_CREATE | O_WRONLY);
  if (fd < 0) {
    printf("fstest: open foo failed\n");
    exit(1);
  }

  // 写一点数据，触发 log / commit
  if (write(fd, "hello xv6\n", 10) != 10) {
    printf("fstest: write failed\n");
    exit(1);
  }
  close(fd);

  // 这里某一次 end_op() → commit() → 走到你设置的崩溃点 panic
  printf("fstest: if you see this, commit didn't crash as expected\n");

  exit(0);
}

int main(void) {
  printf("\n!!!start executing file system test!!!\n\n");

  test_log_recover();

  printf("\n!!!end executing file system test!!!\n\n");

  return 0;
}
