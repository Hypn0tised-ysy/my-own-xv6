#include "def.h"

extern uint ticks;

extern struct proc proc[NPROC];

#define BUF_SIZE 16

uint64 interrupt_start_time = 0;
uint64 interrupt_end_time = 0;
uint64 save_context_start_time = 0;
uint64 save_context_end_time = 0;
uint64 load_context_start_time = 0;
uint64 load_context_end_time = 0;

void test_printf_basic() {
  printf("Testing integer: %d\n", 42);
  printf("Testing negative: %d\n", -123);
  printf("Testing zero: %d\n", 0);
  printf("Testing hex: 0x%x\n", 0xABC);
  printf("Testing string: %s\n", "Hello");
  printf("Testing char: %c\n", 'X');
  printf("Testing percent: %%\n");
}
void test_printf_edge_cases() {
  printf("INT_MAX: %d\n", 2147483647);
  printf("INT_MIN: %d\n", -2147483648);
  printf("NULL string: %s\n", (char *)0);
  printf("Empty string: %s\n", "");
}
void test_clear_line() {
  printf("CLEAR_LINE TESTS START:\n");
  printf("This line will be cleared.");
  clear_line();
  printf("Line cleared!\n");
  printf("CLEAR_LINE TESTS END:\n\n");
}
void test_printf_color() {
  printf("PRINTF_COLOR TESTS START:\n");
  printf_color(RED, "This is red text.\n");
  printf_color(GREEN, "This is green text.\n");
  printf_color(BLUE, "This is blue text.\n");
  printf_color(CYAN, "This is cyan text.\n");
  printf("PRINTF_COLOR TESTS END\n\n");
}
void test_clear_screen() {
  printf("CLEAR_SCREEN TESTS START:\n");
  printf("This screen will be cleared in seconds...\n");
  // Simulate delay
  for (volatile int i = 0; i < 300000000; i++)
    ;
  clear_screen();
  printf("Screen cleared!\n");
  printf("CLEAR_SCREEN TESTS END\n\n");
}

void test_lab1() { uart_puts("Hello OS from Hypnotised\n"); }

void test_lab2() {
  printf("LAB2 TEST STARTS:\n");
  test_printf_basic();
  test_printf_edge_cases();
  test_clear_line();
  test_printf_color();
  test_clear_screen();
  printf("LAB2 TEST over:\n\n");
}

void test_physical_memory(void) {
  printf_color(RED, "test_physical_memory starts:\n");
  void *page1 = kalloc();
  printf("page1 allocated at %p\n", page1);
  void *page2 = kalloc();
  printf("page2 allocated at %p\n", page2);
  assert(page1 != page2);
  printf("page1 != page2\n");
  assert(((uint64)page1 & 0xFFF) == 0);
  printf("page1 is page aligned\n");

  *(int *)page1 = 0x12345678;
  assert(*(int *)page1 == 0x12345678);

  kfree(page1);
  void *page3 = kalloc();
  printf("page3 allocated at %p\n", page3);

  kfree(page2);
  kfree((page3));

  printf_color(RED, "test_physical_memory ends:\n\n");
}

void test_pagetable(void) {
  printf_color(RED, "test_pagetable starts:\n");

  pagetable_t pt = uvmcreate();

  if (!pt) {
    printf("test_pagetable:error to create pagetable\n");
    return;
  }
  uint64 va = 0x1000000;
  uint64 pa = (uint64)kalloc();
  assert(mappages(pt, va, PGSIZE, pa, PTE_R | PTE_W) == 0);

  pte_t *pte = walk(pt, va, 0);
  assert(pte != 0 && (*pte & PTE_V));
  assert(PTE2PA(*pte) == pa);

  assert(*pte & PTE_R);
  assert(*pte & PTE_W);
  assert(!(*pte & PTE_X));

  printf_color(RED, "test_pagetable ends\n\n");
}

void test_lab3() {
  printf("LAB3 TEST STARTS:\n");
  kinit();
  kvminit();
  kvminithart();
  dump_kernel_pagetable();
  test_physical_memory();
  test_pagetable();
  printf("LAB3 TEST over:\n\n");
}

void test_timer_interrupt() {
  printf_color(RED, "test_timer_interrupt starts:\n");

  uint64 start_time = r_time();
  printf("Start time: %d\n", start_time);
  // int interrupt_count = 0;

  // volatile int *test_flag = &interrupt_count;

  while (ticks < 5) {
    printf("Waiting for timer interrupts... Current count: %d\n", ticks);
    printf("Current time: %d\n", r_time());
    printf("stimecmp register: %d\n", r_stimecmp());
    // 延时
    for (volatile int i = 0; i < 10000000; i++)
      ;
  }
  uint64 end_time = r_time();
  printf("End time: %d\n", end_time);

  printf_color(RED, "test_timer_interrupt ends:\n\n");
}

void test_exception_handling() {
  printf_color(RED, "test_exception_handling starts:\n");

  // 非法指令异常
  // asm volatile(".word 0xffffffff"); // 插入无效机器码，CPU 无法识别该指令

  // 内存访问异常
  // volatile uint64 *invalid_addr = (uint64 *)0xFFFFFFFFFFFF; // 一个无效地址
  // uint64 val = *invalid_addr; // 尝试读该地址，触发 load page fault
  // printf("Read value: %p\n", val);

  printf_color(RED, "test_exception_handling ends:\n\n");
}

void test_interrupt_overhead(void) {
  printf_color(RED, "test_interrupt_overhead starts:\n");
  // 测量中断处理的时间开销
  printf("interrupt consumes: %d\n", interrupt_end_time - interrupt_start_time);
  // 测量上下文切换的成本
  printf("save context consumes: %d\n",
         save_context_end_time - save_context_start_time);
  printf("load context consumes: %d\n",
         load_context_end_time - load_context_start_time);
  // 分析中断频率对系统性能的影响
  printf_color(RED, "test_interrupt_overhead ends:\n\n");
}

void test_lab4() {
  printf_color(RED, "LAB4 TEST STARTS:\n");
  test_timer_interrupt();
  test_exception_handling();
  test_interrupt_overhead();
  printf_color(RED, "LAB4 TEST over:\n\n");
}

// void test_process_creation(void) {
//   printf_color(YELLOW, "test_process_creation started\n");

//   int pid = alloc_process()->pid;
//   assert(pid > 0);

//   int pids[NPROC];
//   int count = 0;
//   for (int i = 0; i < NPROC - 2; i++) {
//     int pid = alloc_process()->pid;
//     if (pid > 0) {
//       pids[count++] = pid;
//       printf("create process: pid %d\n", pid);
//     } else {
//       break;
//     }
//   }
//   printf("created %d processes\n", count);

//   for (int i = 2; i < NPROC; i++) {
//     // 清理进程
//     free_process(&proc[i]);
//     printf("freed proc: %d\n", i);
//   }

//   printf_color(YELLOW, "test_process_creation test finish\n");
// }

void cpu_intensive_task() {
  printf("start executing...\n");
  int whatever = 0;
  for (int i = 0; i < 100000; i++) {
    int whatver = 2 * i - i;
  }
  printf("complete task: outcome is %d\n", whatever);
}

struct shared_buffer {
  int buf[BUF_SIZE];
  struct spinlock lk;
};

struct shared_buffer sbuf;

void shared_buffer_init() {
  initlock(&sbuf.lk, "shared_buffer");
  acquire(&sbuf.lk);
  for (int i = 0; i < 16; i++) {
    sbuf.buf[i] = 0;
  }
  release(&sbuf.lk);
}

void shared_buffer_put(int num, int index) {
  acquire(&sbuf.lk);
  sbuf.buf[index] = num;
  release(&sbuf.lk);
}
int shared_buffer_get(int index) {
  int result;
  acquire(&sbuf.lk);
  result = sbuf.buf[index];
  release(&sbuf.lk);
  return result;
}

void producer_task() {
  for (int i = 0; i < 16; i++) {
    shared_buffer_put(i, i);
    printf("put num %d at position %d\n", i, i);
  }
}
void consumer_task() {
  for (int i = 0; i < 16; i++) {
    shared_buffer_get(i);
    printf("get num %d at position %d\n", shared_buffer_get(i), i);
  }
}

void test_synchronization(void) {
  printf_color(YELLOW, "test_synchronization test begin\n");


  // TODO: wait process to finish

  printf_color(YELLOW, "test_synchronization test end\n");
}

void debug_proc_table(void) {
  printf("=== Process Table ===\n");
  for (int i = 0; i < NPROC; i++) {
    struct proc *p = &proc[i];
    if (p->state != UNUSED) {
      printf("PID:%d State:%d Name:%s\n", p->pid, p->state, p->name);
    }
  }
}

void test_lab5() {
  printf_color(RED, "LAB5 TEST STARTS:\n");
//  test_process_creation();
  printf_color(RED, "LAB5 TEST ENDS:\n");
}

//void test_filesystem_integrity(void) {
  //printf_color(RED, "Testing filesystem integrity starts\n");

  //int fd = open("testfile", O_CREAT | O_RDWR);
  //assert(fd >= 0);

  //char buffer[] = "hello, filesystem !!!!!!!!!!!";
  //int bytes = write(fd, buffer, strlen(buffer));
  //assert(bytes == strlen(buffer));
  //close(fd);

  //fd = open("testfile", O_RDONLY);
  //assert(fd >= 0);

  //char read_buffer[64];
  //bytes = read(fd, read_buffer, sizeof(read_buffer));
  //read_buffer[bytes] = '\0';
  //assert(strcmp(buffer, read_buffer) == 0);
  //close(fd);

  //assert(unlink("testfile") == 0);

  //printf_color(RED, "Testing filesystem integrity ends\n");
//}

//void test_concurrent_access(void) {
  //printf("Testing concurrent file access… 2");
  //// 创建多个进程同时访问文件系统 4
  //for (int i = 0; i < 4; i++) {
    //if (fork() == 0) {
      //// 子进程：创建和删除文件 7
      //char filename[32];
      //snprintf(filename, sizeof(filename), "test_%d", i);
      //for (int j = ; j < ; j++) {
        //int fd = open(filename, O_CREATE | O_RDWR);
        //if (fd >=

        //) {
          //write(fd, &j, sizeof(j));
          //close(fd);
          //unlink(filename);
        //}
      //}
      //exit();
    //}
  //}

  //// 等待所有子进程完成 23
  //for (int i = 0; i < 4; i++) {
    //wait(NULL);
  //}

  //printf("Concurrent access test completed");
//}

void test_lab7() {}

void main() {
  printf("\n");
  printf_color(CYAN, "xv6 kernel is booting~~~\n");
  printf("\n");

  consoleinit();
  printfinit();

  // virtual memory
  kinit();
  kvminit();
  kvminithart();

  // proc
  procinit();

  // trap
  trapinithart();

  plicinit();
  plicinithart();

  // file system
  binit();
  iinit();
  fileinit();
  virtio_disk_init();
  userinit();

  // 其实多核才需要这条命令
  __sync_synchronize();

  // test_lab1();
  // test_lab2();
  // test_lab3();
  // test_lab4();


  scheduler();
}