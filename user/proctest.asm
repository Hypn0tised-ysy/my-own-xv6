
user/_proctest:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <int_to_str>:
#include "../kernel/fs.h"
#include "../kernel/file.h"
#include "user.h"
#include "../kernel/fcntl.h"

void int_to_str(int x, char *buf) {
       0:	1141                	addi	sp,sp,-16
       2:	e406                	sd	ra,8(sp)
       4:	e022                	sd	s0,0(sp)
       6:	0800                	addi	s0,sp,16
  int neg = 0;
  if (x < 0) {
       8:	00054a63          	bltz	a0,1c <int_to_str+0x1c>
    x = -x;
  }

  // 先把每一位倒序写入
  int i = 0;
  if (x == 0) {
       c:	e55d                	bnez	a0,ba <int_to_str+0xba>
    buf[i++] = '0';
       e:	03000793          	li	a5,48
      12:	00f58023          	sb	a5,0(a1)
  // 如果是负数，补 '-'
  if (neg) {
    buf[i++] = '-';
  }

  buf[i] = '\0';
      16:	000580a3          	sb	zero,1(a1)

  // 翻转字符串
  int left = 0, right = i - 1;
  while (left < right) {
      1a:	a861                	j	b2 <int_to_str+0xb2>
    x = -x;
      1c:	40a0053b          	negw	a0,a0
    neg = 1;
      20:	4f05                	li	t5,1
    while (x > 0) {
      22:	86ae                	mv	a3,a1
    neg = 1;
      24:	882e                	mv	a6,a1
  int i = 0;
      26:	4601                	li	a2,0
      buf[i++] = (x % 10) + '0';
      28:	66666337          	lui	t1,0x66666
      2c:	66730313          	addi	t1,t1,1639 # 66666667 <argv+0x66664657>
    while (x > 0) {
      30:	4ea5                	li	t4,9
      buf[i++] = (x % 10) + '0';
      32:	8e32                	mv	t3,a2
      34:	0016089b          	addiw	a7,a2,1
      38:	8646                	mv	a2,a7
      3a:	02650733          	mul	a4,a0,t1
      3e:	9709                	srai	a4,a4,0x22
      40:	41f5579b          	sraiw	a5,a0,0x1f
      44:	9f1d                	subw	a4,a4,a5
      46:	0027179b          	slliw	a5,a4,0x2
      4a:	9fb9                	addw	a5,a5,a4
      4c:	0017979b          	slliw	a5,a5,0x1
      50:	40f507bb          	subw	a5,a0,a5
      54:	0307879b          	addiw	a5,a5,48
      58:	00f80023          	sb	a5,0(a6)
      x /= 10;
      5c:	87aa                	mv	a5,a0
      5e:	853a                	mv	a0,a4
    while (x > 0) {
      60:	0805                	addi	a6,a6,1
      62:	fcfec8e3          	blt	t4,a5,32 <int_to_str+0x32>
  if (neg) {
      66:	000f0963          	beqz	t5,78 <int_to_str+0x78>
    buf[i++] = '-';
      6a:	98ae                	add	a7,a7,a1
      6c:	02d00793          	li	a5,45
      70:	00f88023          	sb	a5,0(a7)
      74:	002e061b          	addiw	a2,t3,2
  buf[i] = '\0';
      78:	00c587b3          	add	a5,a1,a2
      7c:	00078023          	sb	zero,0(a5)
  while (left < right) {
      80:	4785                	li	a5,1
      82:	02c7d863          	bge	a5,a2,b2 <int_to_str+0xb2>
      86:	15fd                	addi	a1,a1,-1
      88:	00c587b3          	add	a5,a1,a2
  int left = 0, right = i - 1;
      8c:	4581                	li	a1,0
  while (left < right) {
      8e:	367d                	addiw	a2,a2,-1
    char t = buf[left];
      90:	0006c703          	lbu	a4,0(a3)
    buf[left] = buf[right];
      94:	0007c503          	lbu	a0,0(a5)
      98:	00a68023          	sb	a0,0(a3)
    buf[right] = t;
      9c:	00e78023          	sb	a4,0(a5)
    left++;
      a0:	0015871b          	addiw	a4,a1,1
      a4:	85ba                	mv	a1,a4
  while (left < right) {
      a6:	0685                	addi	a3,a3,1
      a8:	17fd                	addi	a5,a5,-1
      aa:	40e6073b          	subw	a4,a2,a4
      ae:	fee5c1e3          	blt	a1,a4,90 <int_to_str+0x90>
    right--;
  }
}
      b2:	60a2                	ld	ra,8(sp)
      b4:	6402                	ld	s0,0(sp)
      b6:	0141                	addi	sp,sp,16
      b8:	8082                	ret
      ba:	4f01                	li	t5,0
      bc:	b79d                	j	22 <int_to_str+0x22>

00000000000000be <cpu_intensive_task>:

void cpu_intensive_task(int id) {
      be:	7179                	addi	sp,sp,-48
      c0:	f406                	sd	ra,40(sp)
      c2:	f022                	sd	s0,32(sp)
      c4:	ec26                	sd	s1,24(sp)
      c6:	1800                	addi	s0,sp,48
  printf("\nchild : start executing...\n\n");
      c8:	00001517          	auipc	a0,0x1
      cc:	fc850513          	addi	a0,a0,-56 # 1090 <malloc+0xfc>
      d0:	28d000ef          	jal	b5c <printf>
  volatile int whatever = 0;
      d4:	fc042e23          	sw	zero,-36(s0)
  for (int i = 0; i < 100000000; i++) {
      d8:	4781                	li	a5,0
      da:	05f5e6b7          	lui	a3,0x5f5e
      de:	10068693          	addi	a3,a3,256 # 5f5e100 <argv+0x5f5c0f0>
    whatever += 2 * i - i;
      e2:	fdc42703          	lw	a4,-36(s0)
      e6:	9f3d                	addw	a4,a4,a5
      e8:	fce42e23          	sw	a4,-36(s0)
  for (int i = 0; i < 100000000; i++) {
      ec:	2785                	addiw	a5,a5,1
      ee:	fed79ae3          	bne	a5,a3,e2 <cpu_intensive_task+0x24>
  }
  printf("\nchild : complete task, outcome = %d from pid:%d\n\n",whatever,getpid());
      f2:	fdc42783          	lw	a5,-36(s0)
      f6:	2781                	sext.w	a5,a5
      f8:	84be                	mv	s1,a5
      fa:	65c000ef          	jal	756 <getpid>
      fe:	862a                	mv	a2,a0
     100:	85a6                	mv	a1,s1
     102:	00001517          	auipc	a0,0x1
     106:	fb650513          	addi	a0,a0,-74 # 10b8 <malloc+0x124>
     10a:	253000ef          	jal	b5c <printf>
}
     10e:	70a2                	ld	ra,40(sp)
     110:	7402                	ld	s0,32(sp)
     112:	64e2                	ld	s1,24(sp)
     114:	6145                	addi	sp,sp,48
     116:	8082                	ret

0000000000000118 <testsched>:



int testsched() {
     118:	7179                	addi	sp,sp,-48
     11a:	f406                	sd	ra,40(sp)
     11c:	f022                	sd	s0,32(sp)
     11e:	ec26                	sd	s1,24(sp)
     120:	e84a                	sd	s2,16(sp)
     122:	1800                	addi	s0,sp,48
  printf("\ntestsched: begin\n\n");
     124:	00001517          	auipc	a0,0x1
     128:	fcc50513          	addi	a0,a0,-52 # 10f0 <malloc+0x15c>
     12c:	231000ef          	jal	b5c <printf>

  int nchild = 3;
  for (int i = 0; i < nchild; i++) {
     130:	4481                	li	s1,0
     132:	490d                	li	s2,3
    int pid = fork();
     134:	59a000ef          	jal	6ce <fork>
    if (pid < 0) {
     138:	02054663          	bltz	a0,164 <testsched+0x4c>
      printf("testsched: fork failed\n");
      exit(1);
    }
    if (pid == 0) {
     13c:	cd0d                	beqz	a0,176 <testsched+0x5e>
  for (int i = 0; i < nchild; i++) {
     13e:	2485                	addiw	s1,s1,1
     140:	ff249ae3          	bne	s1,s2,134 <testsched+0x1c>
    // parent: fall through,去创建下一个子进程
  }

  // parent: wait all children
  int status;
  while (wait(&status) > 0) {
     144:	fdc40493          	addi	s1,s0,-36
     148:	8526                	mv	a0,s1
     14a:	594000ef          	jal	6de <wait>
     14e:	fea04de3          	bgtz	a0,148 <testsched+0x30>
    // 可根据 status 做点检查
  }

  printf("\ntestsched: end\n\n");
     152:	00001517          	auipc	a0,0x1
     156:	fce50513          	addi	a0,a0,-50 # 1120 <malloc+0x18c>
     15a:	203000ef          	jal	b5c <printf>
  exit(0);
     15e:	4501                	li	a0,0
     160:	576000ef          	jal	6d6 <exit>
      printf("testsched: fork failed\n");
     164:	00001517          	auipc	a0,0x1
     168:	fa450513          	addi	a0,a0,-92 # 1108 <malloc+0x174>
     16c:	1f1000ef          	jal	b5c <printf>
      exit(1);
     170:	4505                	li	a0,1
     172:	564000ef          	jal	6d6 <exit>
      cpu_intensive_task(i);
     176:	8526                	mv	a0,s1
     178:	f47ff0ef          	jal	be <cpu_intensive_task>
      exit(0);
     17c:	4501                	li	a0,0
     17e:	558000ef          	jal	6d6 <exit>

0000000000000182 <sem_p>:
}

// 用管道模拟信号量操作
// P操作：从管道读1字节，若空则阻塞
void sem_p(int p[]) {
     182:	1101                	addi	sp,sp,-32
     184:	ec06                	sd	ra,24(sp)
     186:	e822                	sd	s0,16(sp)
     188:	1000                	addi	s0,sp,32
    char c;
    if (read(p[0], &c, 1) != 1) {
     18a:	4605                	li	a2,1
     18c:	fef40593          	addi	a1,s0,-17
     190:	4108                	lw	a0,0(a0)
     192:	55c000ef          	jal	6ee <read>
     196:	4785                	li	a5,1
     198:	00f51663          	bne	a0,a5,1a4 <sem_p+0x22>
        printf("sem_p: read error\n");
        exit(1);
    }
}
     19c:	60e2                	ld	ra,24(sp)
     19e:	6442                	ld	s0,16(sp)
     1a0:	6105                	addi	sp,sp,32
     1a2:	8082                	ret
        printf("sem_p: read error\n");
     1a4:	00001517          	auipc	a0,0x1
     1a8:	f9450513          	addi	a0,a0,-108 # 1138 <malloc+0x1a4>
     1ac:	1b1000ef          	jal	b5c <printf>
        exit(1);
     1b0:	4505                	li	a0,1
     1b2:	524000ef          	jal	6d6 <exit>

00000000000001b6 <sem_v>:

// V操作：向管道写1字节，唤醒读取者
void sem_v(int p[]) {
     1b6:	1101                	addi	sp,sp,-32
     1b8:	ec06                	sd	ra,24(sp)
     1ba:	e822                	sd	s0,16(sp)
     1bc:	1000                	addi	s0,sp,32
    char c = 'x';
     1be:	07800793          	li	a5,120
     1c2:	fef407a3          	sb	a5,-17(s0)
    if (write(p[1], &c, 1) != 1) {
     1c6:	4605                	li	a2,1
     1c8:	fef40593          	addi	a1,s0,-17
     1cc:	4148                	lw	a0,4(a0)
     1ce:	528000ef          	jal	6f6 <write>
     1d2:	4785                	li	a5,1
     1d4:	00f51663          	bne	a0,a5,1e0 <sem_v+0x2a>
        printf("sem_v: write error\n");
        exit(1);
    }
}
     1d8:	60e2                	ld	ra,24(sp)
     1da:	6442                	ld	s0,16(sp)
     1dc:	6105                	addi	sp,sp,32
     1de:	8082                	ret
        printf("sem_v: write error\n");
     1e0:	00001517          	auipc	a0,0x1
     1e4:	f7050513          	addi	a0,a0,-144 # 1150 <malloc+0x1bc>
     1e8:	175000ef          	jal	b5c <printf>
        exit(1);
     1ec:	4505                	li	a0,1
     1ee:	4e8000ef          	jal	6d6 <exit>

00000000000001f2 <test_producer_consumer>:

// --------------------------------------------------------
// 生产者-消费者测试
// --------------------------------------------------------
void test_producer_consumer(void) {
     1f2:	7159                	addi	sp,sp,-112
     1f4:	f486                	sd	ra,104(sp)
     1f6:	f0a2                	sd	s0,96(sp)
     1f8:	eca6                	sd	s1,88(sp)
     1fa:	e8ca                	sd	s2,80(sp)
     1fc:	e4ce                	sd	s3,72(sp)
     1fe:	e0d2                	sd	s4,64(sp)
     200:	fc56                	sd	s5,56(sp)
     202:	f85a                	sd	s6,48(sp)
     204:	f45e                	sd	s7,40(sp)
     206:	f062                	sd	s8,32(sp)
     208:	1880                	addi	s0,sp,112
    printf("\n=== Test Producer-Consumer (Pipe Sync) ===\n");
     20a:	00001517          	auipc	a0,0x1
     20e:	f5e50513          	addi	a0,a0,-162 # 1168 <malloc+0x1d4>
     212:	14b000ef          	jal	b5c <printf>

    int p_empty[2]; // 信号量：空槽位数 (初始 N)
    int p_full[2];  // 信号量：满槽位数 (初始 0)
    int data_pipe[2]; // 用于传输实际数据

    if (pipe(p_empty) < 0 || pipe(p_full) < 0 || pipe(data_pipe) < 0) {
     216:	fa840513          	addi	a0,s0,-88
     21a:	4cc000ef          	jal	6e6 <pipe>
     21e:	0a054663          	bltz	a0,2ca <test_producer_consumer+0xd8>
     222:	fa040513          	addi	a0,s0,-96
     226:	4c0000ef          	jal	6e6 <pipe>
     22a:	0a054063          	bltz	a0,2ca <test_producer_consumer+0xd8>
     22e:	f9840513          	addi	a0,s0,-104
     232:	4b4000ef          	jal	6e6 <pipe>
     236:	08054a63          	bltz	a0,2ca <test_producer_consumer+0xd8>

    // 初始化 p_empty：假设缓冲区大小为 3
    // 向 p_empty 管道写入 3 个字节，代表有 3 个空位
    int BUFFER_SIZE = 3;
    for (int i = 0; i < BUFFER_SIZE; i++) {
        sem_v(p_empty);
     23a:	fa840493          	addi	s1,s0,-88
     23e:	8526                	mv	a0,s1
     240:	f77ff0ef          	jal	1b6 <sem_v>
     244:	8526                	mv	a0,s1
     246:	f71ff0ef          	jal	1b6 <sem_v>
     24a:	8526                	mv	a0,s1
     24c:	f6bff0ef          	jal	1b6 <sem_v>
    }
    // p_full 初始为空，代表当前有 0 个数据，不需要初始化写入

    int pid = fork();
     250:	47e000ef          	jal	6ce <fork>
    if (pid < 0) {
     254:	08054463          	bltz	a0,2dc <test_producer_consumer+0xea>
        printf("fork failed\n");
        exit(1);
    }

    if (pid == 0) {
     258:	e545                	bnez	a0,300 <test_producer_consumer+0x10e>
     25a:	4495                	li	s1,5
        // ============= 消费者 (Child) =============
        // 消费者循环消费 5 个数据
        for (int i = 0; i < 5; i++) {
            printf("  [Consumer] Waiting for data...\n");
     25c:	00001b97          	auipc	s7,0x1
     260:	f5cb8b93          	addi	s7,s7,-164 # 11b8 <malloc+0x224>
            
            // 1. 等待 full (P操作)
            sem_p(p_full);
     264:	fa040b13          	addi	s6,s0,-96

            // 2. 读取数据 (临界区)
            int val;
            if (read(data_pipe[0], &val, sizeof(val)) != sizeof(val)) {
     268:	f9440a93          	addi	s5,s0,-108
     26c:	4911                	li	s2,4
                printf("read data failed\n");
                exit(1);
            }
            printf("  [Consumer] Consumed: %d\n", val);
     26e:	00001a17          	auipc	s4,0x1
     272:	f8aa0a13          	addi	s4,s4,-118 # 11f8 <malloc+0x264>
     276:	009897b7          	lui	a5,0x989
     27a:	68078c13          	addi	s8,a5,1664 # 989680 <argv+0x987670>

            for(int i=0;i<10000000;i++);

            // 3. 释放 empty (V操作)
            sem_v(p_empty);
     27e:	fa840993          	addi	s3,s0,-88
            printf("  [Consumer] Waiting for data...\n");
     282:	855e                	mv	a0,s7
     284:	0d9000ef          	jal	b5c <printf>
            sem_p(p_full);
     288:	855a                	mv	a0,s6
     28a:	ef9ff0ef          	jal	182 <sem_p>
            if (read(data_pipe[0], &val, sizeof(val)) != sizeof(val)) {
     28e:	864a                	mv	a2,s2
     290:	85d6                	mv	a1,s5
     292:	f9842503          	lw	a0,-104(s0)
     296:	458000ef          	jal	6ee <read>
     29a:	05251a63          	bne	a0,s2,2ee <test_producer_consumer+0xfc>
            printf("  [Consumer] Consumed: %d\n", val);
     29e:	f9442583          	lw	a1,-108(s0)
     2a2:	8552                	mv	a0,s4
     2a4:	0b9000ef          	jal	b5c <printf>
     2a8:	87e2                	mv	a5,s8
            for(int i=0;i<10000000;i++);
     2aa:	37fd                	addiw	a5,a5,-1
     2ac:	fffd                	bnez	a5,2aa <test_producer_consumer+0xb8>
            sem_v(p_empty);
     2ae:	854e                	mv	a0,s3
     2b0:	f07ff0ef          	jal	1b6 <sem_v>
        for (int i = 0; i < 5; i++) {
     2b4:	34fd                	addiw	s1,s1,-1
     2b6:	f4f1                	bnez	s1,282 <test_producer_consumer+0x90>
        }
        printf("  [Consumer] Done.\n");
     2b8:	00001517          	auipc	a0,0x1
     2bc:	f6050513          	addi	a0,a0,-160 # 1218 <malloc+0x284>
     2c0:	09d000ef          	jal	b5c <printf>
        exit(0);
     2c4:	4501                	li	a0,0
     2c6:	410000ef          	jal	6d6 <exit>
        printf("pipe failed\n");
     2ca:	00001517          	auipc	a0,0x1
     2ce:	ece50513          	addi	a0,a0,-306 # 1198 <malloc+0x204>
     2d2:	08b000ef          	jal	b5c <printf>
        exit(1);
     2d6:	4505                	li	a0,1
     2d8:	3fe000ef          	jal	6d6 <exit>
        printf("fork failed\n");
     2dc:	00001517          	auipc	a0,0x1
     2e0:	ecc50513          	addi	a0,a0,-308 # 11a8 <malloc+0x214>
     2e4:	079000ef          	jal	b5c <printf>
        exit(1);
     2e8:	4505                	li	a0,1
     2ea:	3ec000ef          	jal	6d6 <exit>
                printf("read data failed\n");
     2ee:	00001517          	auipc	a0,0x1
     2f2:	ef250513          	addi	a0,a0,-270 # 11e0 <malloc+0x24c>
     2f6:	067000ef          	jal	b5c <printf>
                exit(1);
     2fa:	4505                	li	a0,1
     2fc:	3da000ef          	jal	6d6 <exit>
     300:	06300493          	li	s1,99

    } else {
        // ============= 生产者 (Parent) =============
        // 生产者生产 5 个数据
        for (int i = 0; i < 5; i++) {
            printf("[Producer] Waiting for empty slot...\n");
     304:	00001c17          	auipc	s8,0x1
     308:	f2cc0c13          	addi	s8,s8,-212 # 1230 <malloc+0x29c>
            
            // 1. 等待 empty (P操作)
            sem_p(p_empty);
     30c:	fa840b93          	addi	s7,s0,-88

            // 2. 生产数据 (临界区)
            int val = i * 100 + 99;
            printf("[Producer] Producing: %d\n", val);
     310:	00001b17          	auipc	s6,0x1
     314:	f48b0b13          	addi	s6,s6,-184 # 1258 <malloc+0x2c4>
            if (write(data_pipe[1], &val, sizeof(val)) != sizeof(val)) {
     318:	f9440a93          	addi	s5,s0,-108
     31c:	4911                	li	s2,4
                printf("write data failed\n");
                exit(1);
            }

            // 3. 增加 full (V操作)
            sem_v(p_full);
     31e:	fa040a13          	addi	s4,s0,-96
        for (int i = 0; i < 5; i++) {
     322:	25700993          	li	s3,599
            printf("[Producer] Waiting for empty slot...\n");
     326:	8562                	mv	a0,s8
     328:	035000ef          	jal	b5c <printf>
            sem_p(p_empty);
     32c:	855e                	mv	a0,s7
     32e:	e55ff0ef          	jal	182 <sem_p>
            int val = i * 100 + 99;
     332:	f8942a23          	sw	s1,-108(s0)
            printf("[Producer] Producing: %d\n", val);
     336:	85a6                	mv	a1,s1
     338:	855a                	mv	a0,s6
     33a:	023000ef          	jal	b5c <printf>
            if (write(data_pipe[1], &val, sizeof(val)) != sizeof(val)) {
     33e:	864a                	mv	a2,s2
     340:	85d6                	mv	a1,s5
     342:	f9c42503          	lw	a0,-100(s0)
     346:	3b0000ef          	jal	6f6 <write>
     34a:	07251663          	bne	a0,s2,3b6 <test_producer_consumer+0x1c4>
            sem_v(p_full);
     34e:	8552                	mv	a0,s4
     350:	e67ff0ef          	jal	1b6 <sem_v>
        for (int i = 0; i < 5; i++) {
     354:	0644849b          	addiw	s1,s1,100
     358:	fd3497e3          	bne	s1,s3,326 <test_producer_consumer+0x134>
        }

        // 等待子进程结束
        wait(0);
     35c:	4501                	li	a0,0
     35e:	380000ef          	jal	6de <wait>
        printf("=== Producer-Consumer Test Passed ===\n\n");
     362:	00001517          	auipc	a0,0x1
     366:	f2e50513          	addi	a0,a0,-210 # 1290 <malloc+0x2fc>
     36a:	7f2000ef          	jal	b5c <printf>

        // 关闭管道
        close(p_empty[0]); close(p_empty[1]);
     36e:	fa842503          	lw	a0,-88(s0)
     372:	38c000ef          	jal	6fe <close>
     376:	fac42503          	lw	a0,-84(s0)
     37a:	384000ef          	jal	6fe <close>
        close(p_full[0]);  close(p_full[1]);
     37e:	fa042503          	lw	a0,-96(s0)
     382:	37c000ef          	jal	6fe <close>
     386:	fa442503          	lw	a0,-92(s0)
     38a:	374000ef          	jal	6fe <close>
        close(data_pipe[0]); close(data_pipe[1]);
     38e:	f9842503          	lw	a0,-104(s0)
     392:	36c000ef          	jal	6fe <close>
     396:	f9c42503          	lw	a0,-100(s0)
     39a:	364000ef          	jal	6fe <close>
    }
}
     39e:	70a6                	ld	ra,104(sp)
     3a0:	7406                	ld	s0,96(sp)
     3a2:	64e6                	ld	s1,88(sp)
     3a4:	6946                	ld	s2,80(sp)
     3a6:	69a6                	ld	s3,72(sp)
     3a8:	6a06                	ld	s4,64(sp)
     3aa:	7ae2                	ld	s5,56(sp)
     3ac:	7b42                	ld	s6,48(sp)
     3ae:	7ba2                	ld	s7,40(sp)
     3b0:	7c02                	ld	s8,32(sp)
     3b2:	6165                	addi	sp,sp,112
     3b4:	8082                	ret
                printf("write data failed\n");
     3b6:	00001517          	auipc	a0,0x1
     3ba:	ec250513          	addi	a0,a0,-318 # 1278 <malloc+0x2e4>
     3be:	79e000ef          	jal	b5c <printf>
                exit(1);
     3c2:	4505                	li	a0,1
     3c4:	312000ef          	jal	6d6 <exit>

00000000000003c8 <main>:


char *argv[] = {};

int main(void) {
     3c8:	1141                	addi	sp,sp,-16
     3ca:	e406                	sd	ra,8(sp)
     3cc:	e022                	sd	s0,0(sp)
     3ce:	0800                	addi	s0,sp,16
  printf("\n!!!start executing proctest!!!\n\n");
     3d0:	00001517          	auipc	a0,0x1
     3d4:	ee850513          	addi	a0,a0,-280 # 12b8 <malloc+0x324>
     3d8:	784000ef          	jal	b5c <printf>

  int child = 2;
  for (int i = 0; i < child; i++) {
    int pid = fork();
     3dc:	2f2000ef          	jal	6ce <fork>
    if (pid < 0) {
     3e0:	02054363          	bltz	a0,406 <main+0x3e>
      printf("testsched: fork failed\n");
      exit(1);
    }
    if (pid == 0) {
     3e4:	c915                	beqz	a0,418 <main+0x50>
    int pid = fork();
     3e6:	2e8000ef          	jal	6ce <fork>
    if (pid < 0) {
     3ea:	00054e63          	bltz	a0,406 <main+0x3e>
    if (pid == 0) {
     3ee:	c51d                	beqz	a0,41c <main+0x54>
        exit(0);
      }
    }
  }

  wait(0);
     3f0:	4501                	li	a0,0
     3f2:	2ec000ef          	jal	6de <wait>
  wait(0);
     3f6:	4501                	li	a0,0
     3f8:	2e6000ef          	jal	6de <wait>

}
     3fc:	4501                	li	a0,0
     3fe:	60a2                	ld	ra,8(sp)
     400:	6402                	ld	s0,0(sp)
     402:	0141                	addi	sp,sp,16
     404:	8082                	ret
      printf("testsched: fork failed\n");
     406:	00001517          	auipc	a0,0x1
     40a:	d0250513          	addi	a0,a0,-766 # 1108 <malloc+0x174>
     40e:	74e000ef          	jal	b5c <printf>
      exit(1);
     412:	4505                	li	a0,1
     414:	2c2000ef          	jal	6d6 <exit>
        testsched();
     418:	d01ff0ef          	jal	118 <testsched>
        exit(0);
     41c:	2ba000ef          	jal	6d6 <exit>

0000000000000420 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
     420:	1141                	addi	sp,sp,-16
     422:	e406                	sd	ra,8(sp)
     424:	e022                	sd	s0,0(sp)
     426:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
     428:	fa1ff0ef          	jal	3c8 <main>
  exit(r);
     42c:	2aa000ef          	jal	6d6 <exit>

0000000000000430 <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
     430:	1141                	addi	sp,sp,-16
     432:	e406                	sd	ra,8(sp)
     434:	e022                	sd	s0,0(sp)
     436:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
     438:	87aa                	mv	a5,a0
     43a:	0585                	addi	a1,a1,1
     43c:	0785                	addi	a5,a5,1
     43e:	fff5c703          	lbu	a4,-1(a1)
     442:	fee78fa3          	sb	a4,-1(a5)
     446:	fb75                	bnez	a4,43a <strcpy+0xa>
    ;
  return os;
}
     448:	60a2                	ld	ra,8(sp)
     44a:	6402                	ld	s0,0(sp)
     44c:	0141                	addi	sp,sp,16
     44e:	8082                	ret

0000000000000450 <strcmp>:

int
strcmp(const char *p, const char *q)
{
     450:	1141                	addi	sp,sp,-16
     452:	e406                	sd	ra,8(sp)
     454:	e022                	sd	s0,0(sp)
     456:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
     458:	00054783          	lbu	a5,0(a0)
     45c:	cb91                	beqz	a5,470 <strcmp+0x20>
     45e:	0005c703          	lbu	a4,0(a1)
     462:	00f71763          	bne	a4,a5,470 <strcmp+0x20>
    p++, q++;
     466:	0505                	addi	a0,a0,1
     468:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
     46a:	00054783          	lbu	a5,0(a0)
     46e:	fbe5                	bnez	a5,45e <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
     470:	0005c503          	lbu	a0,0(a1)
}
     474:	40a7853b          	subw	a0,a5,a0
     478:	60a2                	ld	ra,8(sp)
     47a:	6402                	ld	s0,0(sp)
     47c:	0141                	addi	sp,sp,16
     47e:	8082                	ret

0000000000000480 <strlen>:

uint
strlen(const char *s)
{
     480:	1141                	addi	sp,sp,-16
     482:	e406                	sd	ra,8(sp)
     484:	e022                	sd	s0,0(sp)
     486:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
     488:	00054783          	lbu	a5,0(a0)
     48c:	cf91                	beqz	a5,4a8 <strlen+0x28>
     48e:	00150793          	addi	a5,a0,1
     492:	86be                	mv	a3,a5
     494:	0785                	addi	a5,a5,1
     496:	fff7c703          	lbu	a4,-1(a5)
     49a:	ff65                	bnez	a4,492 <strlen+0x12>
     49c:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
     4a0:	60a2                	ld	ra,8(sp)
     4a2:	6402                	ld	s0,0(sp)
     4a4:	0141                	addi	sp,sp,16
     4a6:	8082                	ret
  for(n = 0; s[n]; n++)
     4a8:	4501                	li	a0,0
     4aa:	bfdd                	j	4a0 <strlen+0x20>

00000000000004ac <memset>:

void*
memset(void *dst, int c, uint n)
{
     4ac:	1141                	addi	sp,sp,-16
     4ae:	e406                	sd	ra,8(sp)
     4b0:	e022                	sd	s0,0(sp)
     4b2:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
     4b4:	ca19                	beqz	a2,4ca <memset+0x1e>
     4b6:	87aa                	mv	a5,a0
     4b8:	1602                	slli	a2,a2,0x20
     4ba:	9201                	srli	a2,a2,0x20
     4bc:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
     4c0:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
     4c4:	0785                	addi	a5,a5,1
     4c6:	fee79de3          	bne	a5,a4,4c0 <memset+0x14>
  }
  return dst;
}
     4ca:	60a2                	ld	ra,8(sp)
     4cc:	6402                	ld	s0,0(sp)
     4ce:	0141                	addi	sp,sp,16
     4d0:	8082                	ret

00000000000004d2 <strchr>:

char*
strchr(const char *s, char c)
{
     4d2:	1141                	addi	sp,sp,-16
     4d4:	e406                	sd	ra,8(sp)
     4d6:	e022                	sd	s0,0(sp)
     4d8:	0800                	addi	s0,sp,16
  for(; *s; s++)
     4da:	00054783          	lbu	a5,0(a0)
     4de:	cf81                	beqz	a5,4f6 <strchr+0x24>
    if(*s == c)
     4e0:	00f58763          	beq	a1,a5,4ee <strchr+0x1c>
  for(; *s; s++)
     4e4:	0505                	addi	a0,a0,1
     4e6:	00054783          	lbu	a5,0(a0)
     4ea:	fbfd                	bnez	a5,4e0 <strchr+0xe>
      return (char*)s;
  return 0;
     4ec:	4501                	li	a0,0
}
     4ee:	60a2                	ld	ra,8(sp)
     4f0:	6402                	ld	s0,0(sp)
     4f2:	0141                	addi	sp,sp,16
     4f4:	8082                	ret
  return 0;
     4f6:	4501                	li	a0,0
     4f8:	bfdd                	j	4ee <strchr+0x1c>

00000000000004fa <gets>:

char*
gets(char *buf, int max)
{
     4fa:	711d                	addi	sp,sp,-96
     4fc:	ec86                	sd	ra,88(sp)
     4fe:	e8a2                	sd	s0,80(sp)
     500:	e4a6                	sd	s1,72(sp)
     502:	e0ca                	sd	s2,64(sp)
     504:	fc4e                	sd	s3,56(sp)
     506:	f852                	sd	s4,48(sp)
     508:	f456                	sd	s5,40(sp)
     50a:	f05a                	sd	s6,32(sp)
     50c:	ec5e                	sd	s7,24(sp)
     50e:	e862                	sd	s8,16(sp)
     510:	1080                	addi	s0,sp,96
     512:	8baa                	mv	s7,a0
     514:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
     516:	892a                	mv	s2,a0
     518:	4481                	li	s1,0
    cc = read(0, &c, 1);
     51a:	faf40b13          	addi	s6,s0,-81
     51e:	4a85                	li	s5,1
  for(i=0; i+1 < max; ){
     520:	8c26                	mv	s8,s1
     522:	0014899b          	addiw	s3,s1,1
     526:	84ce                	mv	s1,s3
     528:	0349d463          	bge	s3,s4,550 <gets+0x56>
    cc = read(0, &c, 1);
     52c:	8656                	mv	a2,s5
     52e:	85da                	mv	a1,s6
     530:	4501                	li	a0,0
     532:	1bc000ef          	jal	6ee <read>
    if(cc < 1)
     536:	00a05d63          	blez	a0,550 <gets+0x56>
      break;
    buf[i++] = c;
     53a:	faf44783          	lbu	a5,-81(s0)
     53e:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
     542:	0905                	addi	s2,s2,1
     544:	ff678713          	addi	a4,a5,-10
     548:	c319                	beqz	a4,54e <gets+0x54>
     54a:	17cd                	addi	a5,a5,-13
     54c:	fbf1                	bnez	a5,520 <gets+0x26>
    buf[i++] = c;
     54e:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
     550:	9c5e                	add	s8,s8,s7
     552:	000c0023          	sb	zero,0(s8)
  return buf;
}
     556:	855e                	mv	a0,s7
     558:	60e6                	ld	ra,88(sp)
     55a:	6446                	ld	s0,80(sp)
     55c:	64a6                	ld	s1,72(sp)
     55e:	6906                	ld	s2,64(sp)
     560:	79e2                	ld	s3,56(sp)
     562:	7a42                	ld	s4,48(sp)
     564:	7aa2                	ld	s5,40(sp)
     566:	7b02                	ld	s6,32(sp)
     568:	6be2                	ld	s7,24(sp)
     56a:	6c42                	ld	s8,16(sp)
     56c:	6125                	addi	sp,sp,96
     56e:	8082                	ret

0000000000000570 <stat>:

int
stat(const char *n, struct stat *st)
{
     570:	1101                	addi	sp,sp,-32
     572:	ec06                	sd	ra,24(sp)
     574:	e822                	sd	s0,16(sp)
     576:	e04a                	sd	s2,0(sp)
     578:	1000                	addi	s0,sp,32
     57a:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
     57c:	4581                	li	a1,0
     57e:	198000ef          	jal	716 <open>
  if(fd < 0)
     582:	02054263          	bltz	a0,5a6 <stat+0x36>
     586:	e426                	sd	s1,8(sp)
     588:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
     58a:	85ca                	mv	a1,s2
     58c:	1a2000ef          	jal	72e <fstat>
     590:	892a                	mv	s2,a0
  close(fd);
     592:	8526                	mv	a0,s1
     594:	16a000ef          	jal	6fe <close>
  return r;
     598:	64a2                	ld	s1,8(sp)
}
     59a:	854a                	mv	a0,s2
     59c:	60e2                	ld	ra,24(sp)
     59e:	6442                	ld	s0,16(sp)
     5a0:	6902                	ld	s2,0(sp)
     5a2:	6105                	addi	sp,sp,32
     5a4:	8082                	ret
    return -1;
     5a6:	57fd                	li	a5,-1
     5a8:	893e                	mv	s2,a5
     5aa:	bfc5                	j	59a <stat+0x2a>

00000000000005ac <atoi>:

int
atoi(const char *s)
{
     5ac:	1141                	addi	sp,sp,-16
     5ae:	e406                	sd	ra,8(sp)
     5b0:	e022                	sd	s0,0(sp)
     5b2:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
     5b4:	00054683          	lbu	a3,0(a0)
     5b8:	fd06879b          	addiw	a5,a3,-48
     5bc:	0ff7f793          	zext.b	a5,a5
     5c0:	4625                	li	a2,9
     5c2:	02f66963          	bltu	a2,a5,5f4 <atoi+0x48>
     5c6:	872a                	mv	a4,a0
  n = 0;
     5c8:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
     5ca:	0705                	addi	a4,a4,1
     5cc:	0025179b          	slliw	a5,a0,0x2
     5d0:	9fa9                	addw	a5,a5,a0
     5d2:	0017979b          	slliw	a5,a5,0x1
     5d6:	9fb5                	addw	a5,a5,a3
     5d8:	fd07851b          	addiw	a0,a5,-48
  while('0' <= *s && *s <= '9')
     5dc:	00074683          	lbu	a3,0(a4)
     5e0:	fd06879b          	addiw	a5,a3,-48
     5e4:	0ff7f793          	zext.b	a5,a5
     5e8:	fef671e3          	bgeu	a2,a5,5ca <atoi+0x1e>
  return n;
}
     5ec:	60a2                	ld	ra,8(sp)
     5ee:	6402                	ld	s0,0(sp)
     5f0:	0141                	addi	sp,sp,16
     5f2:	8082                	ret
  n = 0;
     5f4:	4501                	li	a0,0
     5f6:	bfdd                	j	5ec <atoi+0x40>

00000000000005f8 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
     5f8:	1141                	addi	sp,sp,-16
     5fa:	e406                	sd	ra,8(sp)
     5fc:	e022                	sd	s0,0(sp)
     5fe:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
     600:	02b57563          	bgeu	a0,a1,62a <memmove+0x32>
    while(n-- > 0)
     604:	00c05f63          	blez	a2,622 <memmove+0x2a>
     608:	1602                	slli	a2,a2,0x20
     60a:	9201                	srli	a2,a2,0x20
     60c:	00c507b3          	add	a5,a0,a2
  dst = vdst;
     610:	872a                	mv	a4,a0
      *dst++ = *src++;
     612:	0585                	addi	a1,a1,1
     614:	0705                	addi	a4,a4,1
     616:	fff5c683          	lbu	a3,-1(a1)
     61a:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
     61e:	fee79ae3          	bne	a5,a4,612 <memmove+0x1a>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
     622:	60a2                	ld	ra,8(sp)
     624:	6402                	ld	s0,0(sp)
     626:	0141                	addi	sp,sp,16
     628:	8082                	ret
    while(n-- > 0)
     62a:	fec05ce3          	blez	a2,622 <memmove+0x2a>
    dst += n;
     62e:	00c50733          	add	a4,a0,a2
    src += n;
     632:	95b2                	add	a1,a1,a2
     634:	fff6079b          	addiw	a5,a2,-1
     638:	1782                	slli	a5,a5,0x20
     63a:	9381                	srli	a5,a5,0x20
     63c:	fff7c793          	not	a5,a5
     640:	97ba                	add	a5,a5,a4
      *--dst = *--src;
     642:	15fd                	addi	a1,a1,-1
     644:	177d                	addi	a4,a4,-1
     646:	0005c683          	lbu	a3,0(a1)
     64a:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
     64e:	fef71ae3          	bne	a4,a5,642 <memmove+0x4a>
     652:	bfc1                	j	622 <memmove+0x2a>

0000000000000654 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
     654:	1141                	addi	sp,sp,-16
     656:	e406                	sd	ra,8(sp)
     658:	e022                	sd	s0,0(sp)
     65a:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
     65c:	c61d                	beqz	a2,68a <memcmp+0x36>
     65e:	1602                	slli	a2,a2,0x20
     660:	9201                	srli	a2,a2,0x20
     662:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
     666:	00054783          	lbu	a5,0(a0)
     66a:	0005c703          	lbu	a4,0(a1)
     66e:	00e79863          	bne	a5,a4,67e <memcmp+0x2a>
      return *p1 - *p2;
    }
    p1++;
     672:	0505                	addi	a0,a0,1
    p2++;
     674:	0585                	addi	a1,a1,1
  while (n-- > 0) {
     676:	fed518e3          	bne	a0,a3,666 <memcmp+0x12>
  }
  return 0;
     67a:	4501                	li	a0,0
     67c:	a019                	j	682 <memcmp+0x2e>
      return *p1 - *p2;
     67e:	40e7853b          	subw	a0,a5,a4
}
     682:	60a2                	ld	ra,8(sp)
     684:	6402                	ld	s0,0(sp)
     686:	0141                	addi	sp,sp,16
     688:	8082                	ret
  return 0;
     68a:	4501                	li	a0,0
     68c:	bfdd                	j	682 <memcmp+0x2e>

000000000000068e <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
     68e:	1141                	addi	sp,sp,-16
     690:	e406                	sd	ra,8(sp)
     692:	e022                	sd	s0,0(sp)
     694:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
     696:	f63ff0ef          	jal	5f8 <memmove>
}
     69a:	60a2                	ld	ra,8(sp)
     69c:	6402                	ld	s0,0(sp)
     69e:	0141                	addi	sp,sp,16
     6a0:	8082                	ret

00000000000006a2 <sbrk>:

char *
sbrk(int n) {
     6a2:	1141                	addi	sp,sp,-16
     6a4:	e406                	sd	ra,8(sp)
     6a6:	e022                	sd	s0,0(sp)
     6a8:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
     6aa:	4585                	li	a1,1
     6ac:	0b2000ef          	jal	75e <sys_sbrk>
}
     6b0:	60a2                	ld	ra,8(sp)
     6b2:	6402                	ld	s0,0(sp)
     6b4:	0141                	addi	sp,sp,16
     6b6:	8082                	ret

00000000000006b8 <sbrklazy>:

char *
sbrklazy(int n) {
     6b8:	1141                	addi	sp,sp,-16
     6ba:	e406                	sd	ra,8(sp)
     6bc:	e022                	sd	s0,0(sp)
     6be:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
     6c0:	4589                	li	a1,2
     6c2:	09c000ef          	jal	75e <sys_sbrk>
}
     6c6:	60a2                	ld	ra,8(sp)
     6c8:	6402                	ld	s0,0(sp)
     6ca:	0141                	addi	sp,sp,16
     6cc:	8082                	ret

00000000000006ce <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
     6ce:	4885                	li	a7,1
 ecall
     6d0:	00000073          	ecall
 ret
     6d4:	8082                	ret

00000000000006d6 <exit>:
.global exit
exit:
 li a7, SYS_exit
     6d6:	4889                	li	a7,2
 ecall
     6d8:	00000073          	ecall
 ret
     6dc:	8082                	ret

00000000000006de <wait>:
.global wait
wait:
 li a7, SYS_wait
     6de:	488d                	li	a7,3
 ecall
     6e0:	00000073          	ecall
 ret
     6e4:	8082                	ret

00000000000006e6 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
     6e6:	4891                	li	a7,4
 ecall
     6e8:	00000073          	ecall
 ret
     6ec:	8082                	ret

00000000000006ee <read>:
.global read
read:
 li a7, SYS_read
     6ee:	4895                	li	a7,5
 ecall
     6f0:	00000073          	ecall
 ret
     6f4:	8082                	ret

00000000000006f6 <write>:
.global write
write:
 li a7, SYS_write
     6f6:	48c1                	li	a7,16
 ecall
     6f8:	00000073          	ecall
 ret
     6fc:	8082                	ret

00000000000006fe <close>:
.global close
close:
 li a7, SYS_close
     6fe:	48d5                	li	a7,21
 ecall
     700:	00000073          	ecall
 ret
     704:	8082                	ret

0000000000000706 <kill>:
.global kill
kill:
 li a7, SYS_kill
     706:	4899                	li	a7,6
 ecall
     708:	00000073          	ecall
 ret
     70c:	8082                	ret

000000000000070e <exec>:
.global exec
exec:
 li a7, SYS_exec
     70e:	489d                	li	a7,7
 ecall
     710:	00000073          	ecall
 ret
     714:	8082                	ret

0000000000000716 <open>:
.global open
open:
 li a7, SYS_open
     716:	48bd                	li	a7,15
 ecall
     718:	00000073          	ecall
 ret
     71c:	8082                	ret

000000000000071e <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
     71e:	48c5                	li	a7,17
 ecall
     720:	00000073          	ecall
 ret
     724:	8082                	ret

0000000000000726 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
     726:	48c9                	li	a7,18
 ecall
     728:	00000073          	ecall
 ret
     72c:	8082                	ret

000000000000072e <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
     72e:	48a1                	li	a7,8
 ecall
     730:	00000073          	ecall
 ret
     734:	8082                	ret

0000000000000736 <link>:
.global link
link:
 li a7, SYS_link
     736:	48cd                	li	a7,19
 ecall
     738:	00000073          	ecall
 ret
     73c:	8082                	ret

000000000000073e <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
     73e:	48d1                	li	a7,20
 ecall
     740:	00000073          	ecall
 ret
     744:	8082                	ret

0000000000000746 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
     746:	48a5                	li	a7,9
 ecall
     748:	00000073          	ecall
 ret
     74c:	8082                	ret

000000000000074e <dup>:
.global dup
dup:
 li a7, SYS_dup
     74e:	48a9                	li	a7,10
 ecall
     750:	00000073          	ecall
 ret
     754:	8082                	ret

0000000000000756 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
     756:	48ad                	li	a7,11
 ecall
     758:	00000073          	ecall
 ret
     75c:	8082                	ret

000000000000075e <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
     75e:	48b1                	li	a7,12
 ecall
     760:	00000073          	ecall
 ret
     764:	8082                	ret

0000000000000766 <pause>:
.global pause
pause:
 li a7, SYS_pause
     766:	48b5                	li	a7,13
 ecall
     768:	00000073          	ecall
 ret
     76c:	8082                	ret

000000000000076e <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
     76e:	48b9                	li	a7,14
 ecall
     770:	00000073          	ecall
 ret
     774:	8082                	ret

0000000000000776 <user_printf>:
.global user_printf
user_printf:
 li a7, SYS_user_printf
     776:	48d9                	li	a7,22
 ecall
     778:	00000073          	ecall
 ret
     77c:	8082                	ret

000000000000077e <get_time>:
.global get_time
get_time:
 li a7, SYS_get_time
     77e:	48dd                	li	a7,23
 ecall
     780:	00000073          	ecall
 ret
     784:	8082                	ret

0000000000000786 <crashlog>:
.global crashlog
crashlog:
 li a7, SYS_crashlog
     786:	48e1                	li	a7,24
 ecall
     788:	00000073          	ecall
 ret
     78c:	8082                	ret

000000000000078e <sprint_putc>:

// 专用 putc，用于替换原本写入 fd 的 putc。
// 注意：不会写超过 n-1 的部分（留出 '\0'）。
static void
sprint_putc(struct sprintbuf *b, char c)
{
     78e:	1141                	addi	sp,sp,-16
     790:	e406                	sd	ra,8(sp)
     792:	e022                	sd	s0,0(sp)
     794:	0800                	addi	s0,sp,16
  if(b->i < b->n - 1){
     796:	4558                	lw	a4,12(a0)
     798:	451c                	lw	a5,8(a0)
     79a:	37fd                	addiw	a5,a5,-1
     79c:	00f75663          	bge	a4,a5,7a8 <sprint_putc+0x1a>
    b->buf[b->i] = c;
     7a0:	611c                	ld	a5,0(a0)
     7a2:	97ba                	add	a5,a5,a4
     7a4:	00b78023          	sb	a1,0(a5)
  }
  b->i += 1; // 逻辑长度永远会递增（用于返回值）
     7a8:	455c                	lw	a5,12(a0)
     7aa:	2785                	addiw	a5,a5,1
     7ac:	c55c                	sw	a5,12(a0)
}
     7ae:	60a2                	ld	ra,8(sp)
     7b0:	6402                	ld	s0,0(sp)
     7b2:	0141                	addi	sp,sp,16
     7b4:	8082                	ret

00000000000007b6 <putc>:
{
     7b6:	1101                	addi	sp,sp,-32
     7b8:	ec06                	sd	ra,24(sp)
     7ba:	e822                	sd	s0,16(sp)
     7bc:	1000                	addi	s0,sp,32
     7be:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
     7c2:	4605                	li	a2,1
     7c4:	fef40593          	addi	a1,s0,-17
     7c8:	f2fff0ef          	jal	6f6 <write>
}
     7cc:	60e2                	ld	ra,24(sp)
     7ce:	6442                	ld	s0,16(sp)
     7d0:	6105                	addi	sp,sp,32
     7d2:	8082                	ret

00000000000007d4 <printint>:
{
     7d4:	715d                	addi	sp,sp,-80
     7d6:	e486                	sd	ra,72(sp)
     7d8:	e0a2                	sd	s0,64(sp)
     7da:	f84a                	sd	s2,48(sp)
     7dc:	f44e                	sd	s3,40(sp)
     7de:	0880                	addi	s0,sp,80
     7e0:	892a                	mv	s2,a0
  if(sgn && xx < 0){
     7e2:	c6d1                	beqz	a3,86e <printint+0x9a>
     7e4:	0805d563          	bgez	a1,86e <printint+0x9a>
    x = -xx;
     7e8:	40b005b3          	neg	a1,a1
    neg = 1;
     7ec:	4305                	li	t1,1
  i = 0;
     7ee:	fb840993          	addi	s3,s0,-72
  neg = 0;
     7f2:	86ce                	mv	a3,s3
  i = 0;
     7f4:	4701                	li	a4,0
    buf[i++] = digits[x % base];
     7f6:	00001817          	auipc	a6,0x1
     7fa:	af280813          	addi	a6,a6,-1294 # 12e8 <digits>
     7fe:	88ba                	mv	a7,a4
     800:	0017051b          	addiw	a0,a4,1
     804:	872a                	mv	a4,a0
     806:	02c5f7b3          	remu	a5,a1,a2
     80a:	97c2                	add	a5,a5,a6
     80c:	0007c783          	lbu	a5,0(a5)
     810:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
     814:	87ae                	mv	a5,a1
     816:	02c5d5b3          	divu	a1,a1,a2
     81a:	0685                	addi	a3,a3,1
     81c:	fec7f1e3          	bgeu	a5,a2,7fe <printint+0x2a>
  if(neg)
     820:	00030c63          	beqz	t1,838 <printint+0x64>
    buf[i++] = '-';
     824:	fd050793          	addi	a5,a0,-48
     828:	00878533          	add	a0,a5,s0
     82c:	02d00793          	li	a5,45
     830:	fef50423          	sb	a5,-24(a0)
     834:	0028871b          	addiw	a4,a7,2
  while(--i >= 0)
     838:	02e05563          	blez	a4,862 <printint+0x8e>
     83c:	fc26                	sd	s1,56(sp)
     83e:	377d                	addiw	a4,a4,-1
     840:	00e984b3          	add	s1,s3,a4
     844:	19fd                	addi	s3,s3,-1
     846:	99ba                	add	s3,s3,a4
     848:	1702                	slli	a4,a4,0x20
     84a:	9301                	srli	a4,a4,0x20
     84c:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
     850:	0004c583          	lbu	a1,0(s1)
     854:	854a                	mv	a0,s2
     856:	f61ff0ef          	jal	7b6 <putc>
  while(--i >= 0)
     85a:	14fd                	addi	s1,s1,-1
     85c:	ff349ae3          	bne	s1,s3,850 <printint+0x7c>
     860:	74e2                	ld	s1,56(sp)
}
     862:	60a6                	ld	ra,72(sp)
     864:	6406                	ld	s0,64(sp)
     866:	7942                	ld	s2,48(sp)
     868:	79a2                	ld	s3,40(sp)
     86a:	6161                	addi	sp,sp,80
     86c:	8082                	ret
  neg = 0;
     86e:	4301                	li	t1,0
     870:	bfbd                	j	7ee <printint+0x1a>

0000000000000872 <vprintf>:
{
     872:	711d                	addi	sp,sp,-96
     874:	ec86                	sd	ra,88(sp)
     876:	e8a2                	sd	s0,80(sp)
     878:	e4a6                	sd	s1,72(sp)
     87a:	1080                	addi	s0,sp,96
  for(i = 0; fmt[i]; i++){
     87c:	0005c483          	lbu	s1,0(a1)
     880:	22048363          	beqz	s1,aa6 <vprintf+0x234>
     884:	e0ca                	sd	s2,64(sp)
     886:	fc4e                	sd	s3,56(sp)
     888:	f852                	sd	s4,48(sp)
     88a:	f456                	sd	s5,40(sp)
     88c:	f05a                	sd	s6,32(sp)
     88e:	ec5e                	sd	s7,24(sp)
     890:	e862                	sd	s8,16(sp)
     892:	8b2a                	mv	s6,a0
     894:	8a2e                	mv	s4,a1
     896:	8bb2                	mv	s7,a2
  state = 0;
     898:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
     89a:	4901                	li	s2,0
     89c:	4701                	li	a4,0
    } else if(state == '%'){
     89e:	02500a93          	li	s5,37
      if(c0 == 'd'){
     8a2:	06400c13          	li	s8,100
     8a6:	a00d                	j	8c8 <vprintf+0x56>
        putc(fd, c0);
     8a8:	85a6                	mv	a1,s1
     8aa:	855a                	mv	a0,s6
     8ac:	f0bff0ef          	jal	7b6 <putc>
     8b0:	a019                	j	8b6 <vprintf+0x44>
    } else if(state == '%'){
     8b2:	03598363          	beq	s3,s5,8d8 <vprintf+0x66>
  for(i = 0; fmt[i]; i++){
     8b6:	0019079b          	addiw	a5,s2,1
     8ba:	893e                	mv	s2,a5
     8bc:	873e                	mv	a4,a5
     8be:	97d2                	add	a5,a5,s4
     8c0:	0007c483          	lbu	s1,0(a5)
     8c4:	1c048a63          	beqz	s1,a98 <vprintf+0x226>
    c0 = fmt[i] & 0xff;
     8c8:	0004879b          	sext.w	a5,s1
    if(state == 0){
     8cc:	fe0993e3          	bnez	s3,8b2 <vprintf+0x40>
      if(c0 == '%'){
     8d0:	fd579ce3          	bne	a5,s5,8a8 <vprintf+0x36>
        state = '%';
     8d4:	89be                	mv	s3,a5
     8d6:	b7c5                	j	8b6 <vprintf+0x44>
      if(c0) c1 = fmt[i+1] & 0xff;
     8d8:	00ea06b3          	add	a3,s4,a4
     8dc:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
     8e0:	1c060863          	beqz	a2,ab0 <vprintf+0x23e>
      if(c0 == 'd'){
     8e4:	03878763          	beq	a5,s8,912 <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
     8e8:	f9478693          	addi	a3,a5,-108
     8ec:	0016b693          	seqz	a3,a3
     8f0:	f9c60593          	addi	a1,a2,-100
     8f4:	e99d                	bnez	a1,92a <vprintf+0xb8>
     8f6:	ca95                	beqz	a3,92a <vprintf+0xb8>
        printint(fd, va_arg(ap, uint64), 10, 1);
     8f8:	008b8493          	addi	s1,s7,8
     8fc:	4685                	li	a3,1
     8fe:	4629                	li	a2,10
     900:	000bb583          	ld	a1,0(s7)
     904:	855a                	mv	a0,s6
     906:	ecfff0ef          	jal	7d4 <printint>
        i += 1;
     90a:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
     90c:	8ba6                	mv	s7,s1
      state = 0;
     90e:	4981                	li	s3,0
     910:	b75d                	j	8b6 <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
     912:	008b8493          	addi	s1,s7,8
     916:	4685                	li	a3,1
     918:	4629                	li	a2,10
     91a:	000ba583          	lw	a1,0(s7)
     91e:	855a                	mv	a0,s6
     920:	eb5ff0ef          	jal	7d4 <printint>
     924:	8ba6                	mv	s7,s1
      state = 0;
     926:	4981                	li	s3,0
     928:	b779                	j	8b6 <vprintf+0x44>
      if(c1) c2 = fmt[i+2] & 0xff;
     92a:	9752                	add	a4,a4,s4
     92c:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     930:	f9460713          	addi	a4,a2,-108
     934:	00173713          	seqz	a4,a4
     938:	8f75                	and	a4,a4,a3
     93a:	f9c58513          	addi	a0,a1,-100
     93e:	18051363          	bnez	a0,ac4 <vprintf+0x252>
     942:	18070163          	beqz	a4,ac4 <vprintf+0x252>
        printint(fd, va_arg(ap, uint64), 10, 1);
     946:	008b8493          	addi	s1,s7,8
     94a:	4685                	li	a3,1
     94c:	4629                	li	a2,10
     94e:	000bb583          	ld	a1,0(s7)
     952:	855a                	mv	a0,s6
     954:	e81ff0ef          	jal	7d4 <printint>
        i += 2;
     958:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
     95a:	8ba6                	mv	s7,s1
      state = 0;
     95c:	4981                	li	s3,0
        i += 2;
     95e:	bfa1                	j	8b6 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
     960:	008b8493          	addi	s1,s7,8
     964:	4681                	li	a3,0
     966:	4629                	li	a2,10
     968:	000be583          	lwu	a1,0(s7)
     96c:	855a                	mv	a0,s6
     96e:	e67ff0ef          	jal	7d4 <printint>
     972:	8ba6                	mv	s7,s1
      state = 0;
     974:	4981                	li	s3,0
     976:	b781                	j	8b6 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
     978:	008b8493          	addi	s1,s7,8
     97c:	4681                	li	a3,0
     97e:	4629                	li	a2,10
     980:	000bb583          	ld	a1,0(s7)
     984:	855a                	mv	a0,s6
     986:	e4fff0ef          	jal	7d4 <printint>
        i += 1;
     98a:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
     98c:	8ba6                	mv	s7,s1
      state = 0;
     98e:	4981                	li	s3,0
     990:	b71d                	j	8b6 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
     992:	008b8493          	addi	s1,s7,8
     996:	4681                	li	a3,0
     998:	4629                	li	a2,10
     99a:	000bb583          	ld	a1,0(s7)
     99e:	855a                	mv	a0,s6
     9a0:	e35ff0ef          	jal	7d4 <printint>
        i += 2;
     9a4:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
     9a6:	8ba6                	mv	s7,s1
      state = 0;
     9a8:	4981                	li	s3,0
        i += 2;
     9aa:	b731                	j	8b6 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
     9ac:	008b8493          	addi	s1,s7,8
     9b0:	4681                	li	a3,0
     9b2:	4641                	li	a2,16
     9b4:	000be583          	lwu	a1,0(s7)
     9b8:	855a                	mv	a0,s6
     9ba:	e1bff0ef          	jal	7d4 <printint>
     9be:	8ba6                	mv	s7,s1
      state = 0;
     9c0:	4981                	li	s3,0
     9c2:	bdd5                	j	8b6 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
     9c4:	008b8493          	addi	s1,s7,8
     9c8:	4681                	li	a3,0
     9ca:	4641                	li	a2,16
     9cc:	000bb583          	ld	a1,0(s7)
     9d0:	855a                	mv	a0,s6
     9d2:	e03ff0ef          	jal	7d4 <printint>
        i += 1;
     9d6:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
     9d8:	8ba6                	mv	s7,s1
      state = 0;
     9da:	4981                	li	s3,0
     9dc:	bde9                	j	8b6 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
     9de:	008b8493          	addi	s1,s7,8
     9e2:	4681                	li	a3,0
     9e4:	4641                	li	a2,16
     9e6:	000bb583          	ld	a1,0(s7)
     9ea:	855a                	mv	a0,s6
     9ec:	de9ff0ef          	jal	7d4 <printint>
        i += 2;
     9f0:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
     9f2:	8ba6                	mv	s7,s1
      state = 0;
     9f4:	4981                	li	s3,0
        i += 2;
     9f6:	b5c1                	j	8b6 <vprintf+0x44>
     9f8:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
     9fa:	008b8793          	addi	a5,s7,8
     9fe:	8cbe                	mv	s9,a5
     a00:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
     a04:	03000593          	li	a1,48
     a08:	855a                	mv	a0,s6
     a0a:	dadff0ef          	jal	7b6 <putc>
  putc(fd, 'x');
     a0e:	07800593          	li	a1,120
     a12:	855a                	mv	a0,s6
     a14:	da3ff0ef          	jal	7b6 <putc>
     a18:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
     a1a:	00001b97          	auipc	s7,0x1
     a1e:	8ceb8b93          	addi	s7,s7,-1842 # 12e8 <digits>
     a22:	03c9d793          	srli	a5,s3,0x3c
     a26:	97de                	add	a5,a5,s7
     a28:	0007c583          	lbu	a1,0(a5)
     a2c:	855a                	mv	a0,s6
     a2e:	d89ff0ef          	jal	7b6 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
     a32:	0992                	slli	s3,s3,0x4
     a34:	34fd                	addiw	s1,s1,-1
     a36:	f4f5                	bnez	s1,a22 <vprintf+0x1b0>
        printptr(fd, va_arg(ap, uint64));
     a38:	8be6                	mv	s7,s9
      state = 0;
     a3a:	4981                	li	s3,0
     a3c:	6ca2                	ld	s9,8(sp)
     a3e:	bda5                	j	8b6 <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
     a40:	008b8493          	addi	s1,s7,8
     a44:	000bc583          	lbu	a1,0(s7)
     a48:	855a                	mv	a0,s6
     a4a:	d6dff0ef          	jal	7b6 <putc>
     a4e:	8ba6                	mv	s7,s1
      state = 0;
     a50:	4981                	li	s3,0
     a52:	b595                	j	8b6 <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
     a54:	008b8993          	addi	s3,s7,8
     a58:	000bb483          	ld	s1,0(s7)
     a5c:	cc91                	beqz	s1,a78 <vprintf+0x206>
        for(; *s; s++)
     a5e:	0004c583          	lbu	a1,0(s1)
     a62:	c985                	beqz	a1,a92 <vprintf+0x220>
          putc(fd, *s);
     a64:	855a                	mv	a0,s6
     a66:	d51ff0ef          	jal	7b6 <putc>
        for(; *s; s++)
     a6a:	0485                	addi	s1,s1,1
     a6c:	0004c583          	lbu	a1,0(s1)
     a70:	f9f5                	bnez	a1,a64 <vprintf+0x1f2>
        if((s = va_arg(ap, char*)) == 0)
     a72:	8bce                	mv	s7,s3
      state = 0;
     a74:	4981                	li	s3,0
     a76:	b581                	j	8b6 <vprintf+0x44>
          s = "(null)";
     a78:	00001497          	auipc	s1,0x1
     a7c:	86848493          	addi	s1,s1,-1944 # 12e0 <malloc+0x34c>
        for(; *s; s++)
     a80:	02800593          	li	a1,40
     a84:	b7c5                	j	a64 <vprintf+0x1f2>
        putc(fd, '%');
     a86:	85be                	mv	a1,a5
     a88:	855a                	mv	a0,s6
     a8a:	d2dff0ef          	jal	7b6 <putc>
      state = 0;
     a8e:	4981                	li	s3,0
     a90:	b51d                	j	8b6 <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
     a92:	8bce                	mv	s7,s3
      state = 0;
     a94:	4981                	li	s3,0
     a96:	b505                	j	8b6 <vprintf+0x44>
     a98:	6906                	ld	s2,64(sp)
     a9a:	79e2                	ld	s3,56(sp)
     a9c:	7a42                	ld	s4,48(sp)
     a9e:	7aa2                	ld	s5,40(sp)
     aa0:	7b02                	ld	s6,32(sp)
     aa2:	6be2                	ld	s7,24(sp)
     aa4:	6c42                	ld	s8,16(sp)
}
     aa6:	60e6                	ld	ra,88(sp)
     aa8:	6446                	ld	s0,80(sp)
     aaa:	64a6                	ld	s1,72(sp)
     aac:	6125                	addi	sp,sp,96
     aae:	8082                	ret
      if(c0 == 'd'){
     ab0:	06400713          	li	a4,100
     ab4:	e4e78fe3          	beq	a5,a4,912 <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
     ab8:	f9478693          	addi	a3,a5,-108
     abc:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
     ac0:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     ac2:	4701                	li	a4,0
      } else if(c0 == 'u'){
     ac4:	07500513          	li	a0,117
     ac8:	e8a78ce3          	beq	a5,a0,960 <vprintf+0xee>
      } else if(c0 == 'l' && c1 == 'u'){
     acc:	f8b60513          	addi	a0,a2,-117
     ad0:	e119                	bnez	a0,ad6 <vprintf+0x264>
     ad2:	ea0693e3          	bnez	a3,978 <vprintf+0x106>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
     ad6:	f8b58513          	addi	a0,a1,-117
     ada:	e119                	bnez	a0,ae0 <vprintf+0x26e>
     adc:	ea071be3          	bnez	a4,992 <vprintf+0x120>
      } else if(c0 == 'x'){
     ae0:	07800513          	li	a0,120
     ae4:	eca784e3          	beq	a5,a0,9ac <vprintf+0x13a>
      } else if(c0 == 'l' && c1 == 'x'){
     ae8:	f8860613          	addi	a2,a2,-120
     aec:	e219                	bnez	a2,af2 <vprintf+0x280>
     aee:	ec069be3          	bnez	a3,9c4 <vprintf+0x152>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
     af2:	f8858593          	addi	a1,a1,-120
     af6:	e199                	bnez	a1,afc <vprintf+0x28a>
     af8:	ee0713e3          	bnez	a4,9de <vprintf+0x16c>
      } else if(c0 == 'p'){
     afc:	07000713          	li	a4,112
     b00:	eee78ce3          	beq	a5,a4,9f8 <vprintf+0x186>
      } else if(c0 == 'c'){
     b04:	06300713          	li	a4,99
     b08:	f2e78ce3          	beq	a5,a4,a40 <vprintf+0x1ce>
      } else if(c0 == 's'){
     b0c:	07300713          	li	a4,115
     b10:	f4e782e3          	beq	a5,a4,a54 <vprintf+0x1e2>
      } else if(c0 == '%'){
     b14:	02500713          	li	a4,37
     b18:	f6e787e3          	beq	a5,a4,a86 <vprintf+0x214>
        putc(fd, '%');
     b1c:	02500593          	li	a1,37
     b20:	855a                	mv	a0,s6
     b22:	c95ff0ef          	jal	7b6 <putc>
        putc(fd, c0);
     b26:	85a6                	mv	a1,s1
     b28:	855a                	mv	a0,s6
     b2a:	c8dff0ef          	jal	7b6 <putc>
      state = 0;
     b2e:	4981                	li	s3,0
     b30:	b359                	j	8b6 <vprintf+0x44>

0000000000000b32 <fprintf>:
{
     b32:	715d                	addi	sp,sp,-80
     b34:	ec06                	sd	ra,24(sp)
     b36:	e822                	sd	s0,16(sp)
     b38:	1000                	addi	s0,sp,32
     b3a:	e010                	sd	a2,0(s0)
     b3c:	e414                	sd	a3,8(s0)
     b3e:	e818                	sd	a4,16(s0)
     b40:	ec1c                	sd	a5,24(s0)
     b42:	03043023          	sd	a6,32(s0)
     b46:	03143423          	sd	a7,40(s0)
  va_start(ap, fmt);
     b4a:	8622                	mv	a2,s0
     b4c:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
     b50:	d23ff0ef          	jal	872 <vprintf>
}
     b54:	60e2                	ld	ra,24(sp)
     b56:	6442                	ld	s0,16(sp)
     b58:	6161                	addi	sp,sp,80
     b5a:	8082                	ret

0000000000000b5c <printf>:
{
     b5c:	711d                	addi	sp,sp,-96
     b5e:	ec06                	sd	ra,24(sp)
     b60:	e822                	sd	s0,16(sp)
     b62:	1000                	addi	s0,sp,32
     b64:	e40c                	sd	a1,8(s0)
     b66:	e810                	sd	a2,16(s0)
     b68:	ec14                	sd	a3,24(s0)
     b6a:	f018                	sd	a4,32(s0)
     b6c:	f41c                	sd	a5,40(s0)
     b6e:	03043823          	sd	a6,48(s0)
     b72:	03143c23          	sd	a7,56(s0)
  va_start(ap, fmt);
     b76:	00840613          	addi	a2,s0,8
     b7a:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
     b7e:	85aa                	mv	a1,a0
     b80:	4505                	li	a0,1
     b82:	cf1ff0ef          	jal	872 <vprintf>
}
     b86:	60e2                	ld	ra,24(sp)
     b88:	6442                	ld	s0,16(sp)
     b8a:	6125                	addi	sp,sp,96
     b8c:	8082                	ret

0000000000000b8e <vsnprintf>:
    }
  }
}
int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
     b8e:	7159                	addi	sp,sp,-112
     b90:	f486                	sd	ra,104(sp)
     b92:	f0a2                	sd	s0,96(sp)
     b94:	e0d2                	sd	s4,64(sp)
     b96:	1880                	addi	s0,sp,112
  struct sprintbuf b;
  b.buf = buf;
     b98:	f8a43823          	sd	a0,-112(s0)
  b.n   = n;
     b9c:	f8b42c23          	sw	a1,-104(s0)
  b.i   = 0;

  if(n <= 0)
    return 0;
     ba0:	4a01                	li	s4,0
  if(n <= 0)
     ba2:	2ab05263          	blez	a1,e46 <vsnprintf+0x2b8>
     ba6:	e8ca                	sd	s2,80(sp)
     ba8:	e4ce                	sd	s3,72(sp)
     baa:	f062                	sd	s8,32(sp)
     bac:	ec66                	sd	s9,24(sp)
     bae:	e86a                	sd	s10,16(sp)
     bb0:	8d2a                	mv	s10,a0
     bb2:	89ae                	mv	s3,a1
     bb4:	8932                	mv	s2,a2
     bb6:	8cb6                	mv	s9,a3
  for(i = 0; fmt[i]; i++){
     bb8:	00064c03          	lbu	s8,0(a2)
     bbc:	280c0b63          	beqz	s8,e52 <vsnprintf+0x2c4>
     bc0:	eca6                	sd	s1,88(sp)
     bc2:	fc56                	sd	s5,56(sp)
     bc4:	f85a                	sd	s6,48(sp)
     bc6:	f45e                	sd	s7,40(sp)
  b.i   = 0;
     bc8:	4a01                	li	s4,0
  for(i = 0; fmt[i]; i++){
     bca:	4481                	li	s1,0
     bcc:	4701                	li	a4,0
  state = 0;
     bce:	4b81                	li	s7,0
    } else if(state == '%'){
     bd0:	02500a93          	li	s5,37
        sprint_putc(b, c0);
     bd4:	f9040b13          	addi	s6,s0,-112
     bd8:	a02d                	j	c02 <vsnprintf+0x74>
     bda:	f9442e23          	sw	s4,-100(s0)
     bde:	85e2                	mv	a1,s8
     be0:	855a                	mv	a0,s6
     be2:	badff0ef          	jal	78e <sprint_putc>
     be6:	f9c42a03          	lw	s4,-100(s0)
     bea:	a019                	j	bf0 <vsnprintf+0x62>
    } else if(state == '%'){
     bec:	035b8363          	beq	s7,s5,c12 <vsnprintf+0x84>
  for(i = 0; fmt[i]; i++){
     bf0:	0014879b          	addiw	a5,s1,1
     bf4:	84be                	mv	s1,a5
     bf6:	873e                	mv	a4,a5
     bf8:	97ca                	add	a5,a5,s2
     bfa:	0007cc03          	lbu	s8,0(a5)
     bfe:	200c0763          	beqz	s8,e0c <vsnprintf+0x27e>
    c0 = fmt[i] & 0xff;
     c02:	000c079b          	sext.w	a5,s8
    if(state == 0){
     c06:	fe0b93e3          	bnez	s7,bec <vsnprintf+0x5e>
      if(c0 == '%'){
     c0a:	fd5798e3          	bne	a5,s5,bda <vsnprintf+0x4c>
        state = '%';
     c0e:	8bbe                	mv	s7,a5
     c10:	b7c5                	j	bf0 <vsnprintf+0x62>
      if(c0) c1 = fmt[i+1] & 0xff;
     c12:	00e906b3          	add	a3,s2,a4
     c16:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
     c1a:	22060e63          	beqz	a2,e56 <vsnprintf+0x2c8>
      if(c0 == 'd'){
     c1e:	06400693          	li	a3,100
     c22:	02d78763          	beq	a5,a3,c50 <vsnprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
     c26:	f9478693          	addi	a3,a5,-108
     c2a:	0016b693          	seqz	a3,a3
     c2e:	f9c60593          	addi	a1,a2,-100
     c32:	e99d                	bnez	a1,c68 <vsnprintf+0xda>
     c34:	ca95                	beqz	a3,c68 <vsnprintf+0xda>
        printint(-1, va_arg(ap, uint64), 10, 1); i+=1;
     c36:	008c8b93          	addi	s7,s9,8
     c3a:	4685                	li	a3,1
     c3c:	4629                	li	a2,10
     c3e:	000cb583          	ld	a1,0(s9)
     c42:	557d                	li	a0,-1
     c44:	b91ff0ef          	jal	7d4 <printint>
     c48:	2485                	addiw	s1,s1,1
     c4a:	8cde                	mv	s9,s7
      state = 0;
     c4c:	4b81                	li	s7,0
     c4e:	b74d                	j	bf0 <vsnprintf+0x62>
        printint(-1, va_arg(ap, int), 10, 1);
     c50:	008c8b93          	addi	s7,s9,8
     c54:	4685                	li	a3,1
     c56:	4629                	li	a2,10
     c58:	000ca583          	lw	a1,0(s9)
     c5c:	557d                	li	a0,-1
     c5e:	b77ff0ef          	jal	7d4 <printint>
     c62:	8cde                	mv	s9,s7
      state = 0;
     c64:	4b81                	li	s7,0
     c66:	b769                	j	bf0 <vsnprintf+0x62>
      if(c1) c2 = fmt[i+2] & 0xff;
     c68:	974a                	add	a4,a4,s2
     c6a:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     c6e:	f9460713          	addi	a4,a2,-108
     c72:	00173713          	seqz	a4,a4
     c76:	8f75                	and	a4,a4,a3
     c78:	f9c58513          	addi	a0,a1,-100
     c7c:	1e051763          	bnez	a0,e6a <vsnprintf+0x2dc>
     c80:	1e070563          	beqz	a4,e6a <vsnprintf+0x2dc>
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
     c84:	008c8b93          	addi	s7,s9,8
     c88:	4685                	li	a3,1
     c8a:	4629                	li	a2,10
     c8c:	000cb583          	ld	a1,0(s9)
     c90:	557d                	li	a0,-1
     c92:	b43ff0ef          	jal	7d4 <printint>
     c96:	2489                	addiw	s1,s1,2
     c98:	8cde                	mv	s9,s7
      state = 0;
     c9a:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
     c9c:	bf91                	j	bf0 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint32), 10, 0);
     c9e:	008c8b93          	addi	s7,s9,8
     ca2:	4681                	li	a3,0
     ca4:	4629                	li	a2,10
     ca6:	000ce583          	lwu	a1,0(s9)
     caa:	557d                	li	a0,-1
     cac:	b29ff0ef          	jal	7d4 <printint>
     cb0:	8cde                	mv	s9,s7
      state = 0;
     cb2:	4b81                	li	s7,0
     cb4:	bf35                	j	bf0 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 10, 0); i+=1;
     cb6:	008c8b93          	addi	s7,s9,8
     cba:	4681                	li	a3,0
     cbc:	4629                	li	a2,10
     cbe:	000cb583          	ld	a1,0(s9)
     cc2:	557d                	li	a0,-1
     cc4:	b11ff0ef          	jal	7d4 <printint>
     cc8:	2485                	addiw	s1,s1,1
     cca:	8cde                	mv	s9,s7
      state = 0;
     ccc:	4b81                	li	s7,0
     cce:	b70d                	j	bf0 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
     cd0:	008c8b93          	addi	s7,s9,8
     cd4:	4681                	li	a3,0
     cd6:	4629                	li	a2,10
     cd8:	000cb583          	ld	a1,0(s9)
     cdc:	557d                	li	a0,-1
     cde:	af7ff0ef          	jal	7d4 <printint>
     ce2:	2489                	addiw	s1,s1,2
     ce4:	8cde                	mv	s9,s7
      state = 0;
     ce6:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
     ce8:	b721                	j	bf0 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint32), 16, 0);
     cea:	008c8b93          	addi	s7,s9,8
     cee:	4681                	li	a3,0
     cf0:	4641                	li	a2,16
     cf2:	000ce583          	lwu	a1,0(s9)
     cf6:	557d                	li	a0,-1
     cf8:	addff0ef          	jal	7d4 <printint>
     cfc:	8cde                	mv	s9,s7
      state = 0;
     cfe:	4b81                	li	s7,0
     d00:	bdc5                	j	bf0 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 16, 0); i+=1;
     d02:	008c8b93          	addi	s7,s9,8
     d06:	4681                	li	a3,0
     d08:	4641                	li	a2,16
     d0a:	000cb583          	ld	a1,0(s9)
     d0e:	557d                	li	a0,-1
     d10:	ac5ff0ef          	jal	7d4 <printint>
     d14:	2485                	addiw	s1,s1,1
     d16:	8cde                	mv	s9,s7
      state = 0;
     d18:	4b81                	li	s7,0
     d1a:	bdd9                	j	bf0 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
     d1c:	008c8b93          	addi	s7,s9,8
     d20:	4681                	li	a3,0
     d22:	4641                	li	a2,16
     d24:	000cb583          	ld	a1,0(s9)
     d28:	557d                	li	a0,-1
     d2a:	aabff0ef          	jal	7d4 <printint>
     d2e:	2489                	addiw	s1,s1,2
     d30:	8cde                	mv	s9,s7
      state = 0;
     d32:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
     d34:	bd75                	j	bf0 <vsnprintf+0x62>
        uint64 x = va_arg(ap, uint64);
     d36:	87e6                	mv	a5,s9
     d38:	008c8713          	addi	a4,s9,8
     d3c:	8cba                	mv	s9,a4
     d3e:	0007bb83          	ld	s7,0(a5)
        sprint_putc(b, '0');
     d42:	f9442e23          	sw	s4,-100(s0)
     d46:	f9040a13          	addi	s4,s0,-112
     d4a:	03000593          	li	a1,48
     d4e:	8552                	mv	a0,s4
     d50:	a3fff0ef          	jal	78e <sprint_putc>
        sprint_putc(b, 'x');
     d54:	07800593          	li	a1,120
     d58:	8552                	mv	a0,s4
     d5a:	a35ff0ef          	jal	78e <sprint_putc>
     d5e:	f9c42a03          	lw	s4,-100(s0)
     d62:	4c41                	li	s8,16
          sprint_putc(b, digits[x >> (sizeof(uint64)*8 - 4)]);
     d64:	03cbd793          	srli	a5,s7,0x3c
     d68:	00000717          	auipc	a4,0x0
     d6c:	58070713          	addi	a4,a4,1408 # 12e8 <digits>
     d70:	97ba                	add	a5,a5,a4
     d72:	f9442e23          	sw	s4,-100(s0)
     d76:	0007c583          	lbu	a1,0(a5)
     d7a:	f9040513          	addi	a0,s0,-112
     d7e:	a11ff0ef          	jal	78e <sprint_putc>
     d82:	f9c42a03          	lw	s4,-100(s0)
        for(int j = 0; j < (sizeof(uint64)*2); j++, x <<= 4)
     d86:	0b92                	slli	s7,s7,0x4
     d88:	3c7d                	addiw	s8,s8,-1
     d8a:	fc0c1de3          	bnez	s8,d64 <vsnprintf+0x1d6>
      state = 0;
     d8e:	4b81                	li	s7,0
     d90:	b585                	j	bf0 <vsnprintf+0x62>
        sprint_putc(b, va_arg(ap, uint32));
     d92:	008c8b93          	addi	s7,s9,8
     d96:	000cc583          	lbu	a1,0(s9)
     d9a:	f9442e23          	sw	s4,-100(s0)
     d9e:	f9040513          	addi	a0,s0,-112
     da2:	9edff0ef          	jal	78e <sprint_putc>
     da6:	f9c42a03          	lw	s4,-100(s0)
     daa:	8cde                	mv	s9,s7
      state = 0;
     dac:	4b81                	li	s7,0
     dae:	b589                	j	bf0 <vsnprintf+0x62>
        if((s = va_arg(ap, char*)) == 0)
     db0:	87e6                	mv	a5,s9
     db2:	008c8713          	addi	a4,s9,8
     db6:	8cba                	mv	s9,a4
     db8:	0007bb83          	ld	s7,0(a5)
     dbc:	020b8463          	beqz	s7,de4 <vsnprintf+0x256>
        for(; *s; s++)
     dc0:	000bc583          	lbu	a1,0(s7)
     dc4:	c1b1                	beqz	a1,e08 <vsnprintf+0x27a>
          sprint_putc(b, *s);
     dc6:	f9040c13          	addi	s8,s0,-112
     dca:	f9442e23          	sw	s4,-100(s0)
     dce:	8562                	mv	a0,s8
     dd0:	9bfff0ef          	jal	78e <sprint_putc>
     dd4:	f9c42a03          	lw	s4,-100(s0)
        for(; *s; s++)
     dd8:	0b85                	addi	s7,s7,1
     dda:	000bc583          	lbu	a1,0(s7)
     dde:	f5f5                	bnez	a1,dca <vsnprintf+0x23c>
      state = 0;
     de0:	4b81                	li	s7,0
     de2:	b539                	j	bf0 <vsnprintf+0x62>
          s = "(null)";
     de4:	00000b97          	auipc	s7,0x0
     de8:	4fcb8b93          	addi	s7,s7,1276 # 12e0 <malloc+0x34c>
        for(; *s; s++)
     dec:	02800593          	li	a1,40
     df0:	bfd9                	j	dc6 <vsnprintf+0x238>
        sprint_putc(b, '%');
     df2:	f9442e23          	sw	s4,-100(s0)
     df6:	85be                	mv	a1,a5
     df8:	f9040513          	addi	a0,s0,-112
     dfc:	993ff0ef          	jal	78e <sprint_putc>
     e00:	f9c42a03          	lw	s4,-100(s0)
      state = 0;
     e04:	4b81                	li	s7,0
     e06:	b3ed                	j	bf0 <vsnprintf+0x62>
     e08:	4b81                	li	s7,0
     e0a:	b3dd                	j	bf0 <vsnprintf+0x62>

  bvprintf(&b, fmt, ap);

  // 末尾补 '\0'
  if(b.i < n)
     e0c:	033a4063          	blt	s4,s3,e2c <vsnprintf+0x29e>
    buf[b.i] = '\0';
  else
    buf[n-1] = '\0';
     e10:	013d07b3          	add	a5,s10,s3
     e14:	fe078fa3          	sb	zero,-1(a5)
     e18:	64e6                	ld	s1,88(sp)
     e1a:	6946                	ld	s2,80(sp)
     e1c:	69a6                	ld	s3,72(sp)
     e1e:	7ae2                	ld	s5,56(sp)
     e20:	7b42                	ld	s6,48(sp)
     e22:	7ba2                	ld	s7,40(sp)
     e24:	7c02                	ld	s8,32(sp)
     e26:	6ce2                	ld	s9,24(sp)
     e28:	6d42                	ld	s10,16(sp)
     e2a:	a831                	j	e46 <vsnprintf+0x2b8>
     e2c:	64e6                	ld	s1,88(sp)
     e2e:	7ae2                	ld	s5,56(sp)
     e30:	7b42                	ld	s6,48(sp)
     e32:	7ba2                	ld	s7,40(sp)
    buf[b.i] = '\0';
     e34:	014d07b3          	add	a5,s10,s4
     e38:	00078023          	sb	zero,0(a5)
     e3c:	6946                	ld	s2,80(sp)
     e3e:	69a6                	ld	s3,72(sp)
     e40:	7c02                	ld	s8,32(sp)
     e42:	6ce2                	ld	s9,24(sp)
     e44:	6d42                	ld	s10,16(sp)

  return b.i;   // 返回理论写入长度（不含 '\0'）
}
     e46:	8552                	mv	a0,s4
     e48:	70a6                	ld	ra,104(sp)
     e4a:	7406                	ld	s0,96(sp)
     e4c:	6a06                	ld	s4,64(sp)
     e4e:	6165                	addi	sp,sp,112
     e50:	8082                	ret
  b.i   = 0;
     e52:	4a01                	li	s4,0
     e54:	b7c5                	j	e34 <vsnprintf+0x2a6>
      if(c0 == 'd'){
     e56:	06400713          	li	a4,100
     e5a:	dee78be3          	beq	a5,a4,c50 <vsnprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
     e5e:	f9478693          	addi	a3,a5,-108
     e62:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
     e66:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     e68:	4701                	li	a4,0
      } else if(c0 == 'u'){
     e6a:	07500513          	li	a0,117
     e6e:	e2a788e3          	beq	a5,a0,c9e <vsnprintf+0x110>
      } else if(c0 == 'l' && c1 == 'u'){
     e72:	f8b60513          	addi	a0,a2,-117
     e76:	e119                	bnez	a0,e7c <vsnprintf+0x2ee>
     e78:	e2069fe3          	bnez	a3,cb6 <vsnprintf+0x128>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
     e7c:	f8b58513          	addi	a0,a1,-117
     e80:	e119                	bnez	a0,e86 <vsnprintf+0x2f8>
     e82:	e40717e3          	bnez	a4,cd0 <vsnprintf+0x142>
      } else if(c0 == 'x'){
     e86:	07800513          	li	a0,120
     e8a:	e6a780e3          	beq	a5,a0,cea <vsnprintf+0x15c>
      } else if(c0 == 'l' && c1 == 'x'){
     e8e:	f8860613          	addi	a2,a2,-120
     e92:	e219                	bnez	a2,e98 <vsnprintf+0x30a>
     e94:	e60697e3          	bnez	a3,d02 <vsnprintf+0x174>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
     e98:	f8858593          	addi	a1,a1,-120
     e9c:	e199                	bnez	a1,ea2 <vsnprintf+0x314>
     e9e:	e6071fe3          	bnez	a4,d1c <vsnprintf+0x18e>
      } else if(c0 == 'p'){
     ea2:	07000713          	li	a4,112
     ea6:	e8e788e3          	beq	a5,a4,d36 <vsnprintf+0x1a8>
      } else if(c0 == 'c'){
     eaa:	06300713          	li	a4,99
     eae:	eee782e3          	beq	a5,a4,d92 <vsnprintf+0x204>
      } else if(c0 == 's'){
     eb2:	07300713          	li	a4,115
     eb6:	eee78de3          	beq	a5,a4,db0 <vsnprintf+0x222>
      } else if(c0 == '%'){
     eba:	02500713          	li	a4,37
     ebe:	f2e78ae3          	beq	a5,a4,df2 <vsnprintf+0x264>
        sprint_putc(b, '%');
     ec2:	f9442e23          	sw	s4,-100(s0)
     ec6:	f9040a13          	addi	s4,s0,-112
     eca:	02500593          	li	a1,37
     ece:	8552                	mv	a0,s4
     ed0:	8bfff0ef          	jal	78e <sprint_putc>
        sprint_putc(b, c0);
     ed4:	85e2                	mv	a1,s8
     ed6:	8552                	mv	a0,s4
     ed8:	8b7ff0ef          	jal	78e <sprint_putc>
     edc:	f9c42a03          	lw	s4,-100(s0)
      state = 0;
     ee0:	4b81                	li	s7,0
     ee2:	b339                	j	bf0 <vsnprintf+0x62>

0000000000000ee4 <snprintf>:
int
snprintf(char *buf, int n, const char *fmt, ...)
{
     ee4:	715d                	addi	sp,sp,-80
     ee6:	ec06                	sd	ra,24(sp)
     ee8:	e822                	sd	s0,16(sp)
     eea:	1000                	addi	s0,sp,32
     eec:	e414                	sd	a3,8(s0)
     eee:	e818                	sd	a4,16(s0)
     ef0:	ec1c                	sd	a5,24(s0)
     ef2:	03043023          	sd	a6,32(s0)
     ef6:	03143423          	sd	a7,40(s0)
  va_list ap;
  va_start(ap, fmt);
     efa:	00840693          	addi	a3,s0,8
     efe:	fed43423          	sd	a3,-24(s0)
  int r = vsnprintf(buf, n, fmt, ap);
     f02:	c8dff0ef          	jal	b8e <vsnprintf>
  va_end(ap);
  return r;
}
     f06:	60e2                	ld	ra,24(sp)
     f08:	6442                	ld	s0,16(sp)
     f0a:	6161                	addi	sp,sp,80
     f0c:	8082                	ret

0000000000000f0e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
     f0e:	1141                	addi	sp,sp,-16
     f10:	e406                	sd	ra,8(sp)
     f12:	e022                	sd	s0,0(sp)
     f14:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
     f16:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
     f1a:	00001797          	auipc	a5,0x1
     f1e:	0e67b783          	ld	a5,230(a5) # 2000 <freep>
     f22:	a039                	j	f30 <free+0x22>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
     f24:	6398                	ld	a4,0(a5)
     f26:	00e7e463          	bltu	a5,a4,f2e <free+0x20>
     f2a:	00e6ea63          	bltu	a3,a4,f3e <free+0x30>
{
     f2e:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
     f30:	fed7fae3          	bgeu	a5,a3,f24 <free+0x16>
     f34:	6398                	ld	a4,0(a5)
     f36:	00e6e463          	bltu	a3,a4,f3e <free+0x30>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
     f3a:	fee7eae3          	bltu	a5,a4,f2e <free+0x20>
      break;
  if(bp + bp->s.size == p->s.ptr){
     f3e:	ff852583          	lw	a1,-8(a0)
     f42:	6390                	ld	a2,0(a5)
     f44:	02059813          	slli	a6,a1,0x20
     f48:	01c85713          	srli	a4,a6,0x1c
     f4c:	9736                	add	a4,a4,a3
     f4e:	02e60563          	beq	a2,a4,f78 <free+0x6a>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
     f52:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
     f56:	4790                	lw	a2,8(a5)
     f58:	02061593          	slli	a1,a2,0x20
     f5c:	01c5d713          	srli	a4,a1,0x1c
     f60:	973e                	add	a4,a4,a5
     f62:	02e68263          	beq	a3,a4,f86 <free+0x78>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
     f66:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
     f68:	00001717          	auipc	a4,0x1
     f6c:	08f73c23          	sd	a5,152(a4) # 2000 <freep>
}
     f70:	60a2                	ld	ra,8(sp)
     f72:	6402                	ld	s0,0(sp)
     f74:	0141                	addi	sp,sp,16
     f76:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
     f78:	4618                	lw	a4,8(a2)
     f7a:	9f2d                	addw	a4,a4,a1
     f7c:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
     f80:	6398                	ld	a4,0(a5)
     f82:	6310                	ld	a2,0(a4)
     f84:	b7f9                	j	f52 <free+0x44>
    p->s.size += bp->s.size;
     f86:	ff852703          	lw	a4,-8(a0)
     f8a:	9f31                	addw	a4,a4,a2
     f8c:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
     f8e:	ff053683          	ld	a3,-16(a0)
     f92:	bfd1                	j	f66 <free+0x58>

0000000000000f94 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
     f94:	7139                	addi	sp,sp,-64
     f96:	fc06                	sd	ra,56(sp)
     f98:	f822                	sd	s0,48(sp)
     f9a:	f04a                	sd	s2,32(sp)
     f9c:	ec4e                	sd	s3,24(sp)
     f9e:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
     fa0:	02051993          	slli	s3,a0,0x20
     fa4:	0209d993          	srli	s3,s3,0x20
     fa8:	09bd                	addi	s3,s3,15
     faa:	0049d993          	srli	s3,s3,0x4
     fae:	2985                	addiw	s3,s3,1
     fb0:	894e                	mv	s2,s3
  if((prevp = freep) == 0){
     fb2:	00001517          	auipc	a0,0x1
     fb6:	04e53503          	ld	a0,78(a0) # 2000 <freep>
     fba:	c905                	beqz	a0,fea <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
     fbc:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
     fbe:	4798                	lw	a4,8(a5)
     fc0:	09377663          	bgeu	a4,s3,104c <malloc+0xb8>
     fc4:	f426                	sd	s1,40(sp)
     fc6:	e852                	sd	s4,16(sp)
     fc8:	e456                	sd	s5,8(sp)
     fca:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
     fcc:	8a4e                	mv	s4,s3
     fce:	6705                	lui	a4,0x1
     fd0:	00e9f363          	bgeu	s3,a4,fd6 <malloc+0x42>
     fd4:	6a05                	lui	s4,0x1
     fd6:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
     fda:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
     fde:	00001497          	auipc	s1,0x1
     fe2:	02248493          	addi	s1,s1,34 # 2000 <freep>
  if(p == SBRK_ERROR)
     fe6:	5afd                	li	s5,-1
     fe8:	a83d                	j	1026 <malloc+0x92>
     fea:	f426                	sd	s1,40(sp)
     fec:	e852                	sd	s4,16(sp)
     fee:	e456                	sd	s5,8(sp)
     ff0:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
     ff2:	00001797          	auipc	a5,0x1
     ff6:	01e78793          	addi	a5,a5,30 # 2010 <argv>
     ffa:	00001717          	auipc	a4,0x1
     ffe:	00f73323          	sd	a5,6(a4) # 2000 <freep>
    1002:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
    1004:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
    1008:	b7d1                	j	fcc <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
    100a:	6398                	ld	a4,0(a5)
    100c:	e118                	sd	a4,0(a0)
    100e:	a899                	j	1064 <malloc+0xd0>
  hp->s.size = nu;
    1010:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
    1014:	0541                	addi	a0,a0,16
    1016:	ef9ff0ef          	jal	f0e <free>
  return freep;
    101a:	6088                	ld	a0,0(s1)
      if((p = morecore(nunits)) == 0)
    101c:	c125                	beqz	a0,107c <malloc+0xe8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    101e:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    1020:	4798                	lw	a4,8(a5)
    1022:	03277163          	bgeu	a4,s2,1044 <malloc+0xb0>
    if(p == freep)
    1026:	6098                	ld	a4,0(s1)
    1028:	853e                	mv	a0,a5
    102a:	fef71ae3          	bne	a4,a5,101e <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
    102e:	8552                	mv	a0,s4
    1030:	e72ff0ef          	jal	6a2 <sbrk>
  if(p == SBRK_ERROR)
    1034:	fd551ee3          	bne	a0,s5,1010 <malloc+0x7c>
        return 0;
    1038:	4501                	li	a0,0
    103a:	74a2                	ld	s1,40(sp)
    103c:	6a42                	ld	s4,16(sp)
    103e:	6aa2                	ld	s5,8(sp)
    1040:	6b02                	ld	s6,0(sp)
    1042:	a03d                	j	1070 <malloc+0xdc>
    1044:	74a2                	ld	s1,40(sp)
    1046:	6a42                	ld	s4,16(sp)
    1048:	6aa2                	ld	s5,8(sp)
    104a:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
    104c:	fae90fe3          	beq	s2,a4,100a <malloc+0x76>
        p->s.size -= nunits;
    1050:	4137073b          	subw	a4,a4,s3
    1054:	c798                	sw	a4,8(a5)
        p += p->s.size;
    1056:	02071693          	slli	a3,a4,0x20
    105a:	01c6d713          	srli	a4,a3,0x1c
    105e:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
    1060:	0137a423          	sw	s3,8(a5)
      freep = prevp;
    1064:	00001717          	auipc	a4,0x1
    1068:	f8a73e23          	sd	a0,-100(a4) # 2000 <freep>
      return (void*)(p + 1);
    106c:	01078513          	addi	a0,a5,16
  }
}
    1070:	70e2                	ld	ra,56(sp)
    1072:	7442                	ld	s0,48(sp)
    1074:	7902                	ld	s2,32(sp)
    1076:	69e2                	ld	s3,24(sp)
    1078:	6121                	addi	sp,sp,64
    107a:	8082                	ret
    107c:	74a2                	ld	s1,40(sp)
    107e:	6a42                	ld	s4,16(sp)
    1080:	6aa2                	ld	s5,8(sp)
    1082:	6b02                	ld	s6,0(sp)
    1084:	b7f5                	j	1070 <malloc+0xdc>
