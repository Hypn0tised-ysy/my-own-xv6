
user/_syscalltest:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <test_basic_syscalls>:

#include "stddef.h"

char *argv[] = {};

void test_basic_syscalls(void) {
   0:	1101                	addi	sp,sp,-32
   2:	ec06                	sd	ra,24(sp)
   4:	e822                	sd	s0,16(sp)
   6:	1000                	addi	s0,sp,32
  printf("\nTesting basic system calls...\n");
   8:	00001517          	auipc	a0,0x1
   c:	df850513          	addi	a0,a0,-520 # e00 <malloc+0xfe>
  10:	0bb000ef          	jal	8ca <printf>

  int pid = getpid();
  14:	4b0000ef          	jal	4c4 <getpid>
  18:	85aa                	mv	a1,a0
  printf("curretn pid: %d\n", pid);
  1a:	00001517          	auipc	a0,0x1
  1e:	e0650513          	addi	a0,a0,-506 # e20 <malloc+0x11e>
  22:	0a9000ef          	jal	8ca <printf>

  int child_pid = fork();
  26:	416000ef          	jal	43c <fork>
  if (child_pid == 0) {
  2a:	c11d                	beqz	a0,50 <test_basic_syscalls+0x50>
    printf("child process: PID=%d\n", getpid());
    exit(42);
  } else if (child_pid > 0) {
  2c:	02a05f63          	blez	a0,6a <test_basic_syscalls+0x6a>
    int status;
    wait(&status);
  30:	fec40513          	addi	a0,s0,-20
  34:	418000ef          	jal	44c <wait>
    printf("child exited with status: %d\n", status);
  38:	fec42583          	lw	a1,-20(s0)
  3c:	00001517          	auipc	a0,0x1
  40:	e1450513          	addi	a0,a0,-492 # e50 <malloc+0x14e>
  44:	087000ef          	jal	8ca <printf>
  } else {
    printf("fork failed!\n");
  }
}
  48:	60e2                	ld	ra,24(sp)
  4a:	6442                	ld	s0,16(sp)
  4c:	6105                	addi	sp,sp,32
  4e:	8082                	ret
    printf("child process: PID=%d\n", getpid());
  50:	474000ef          	jal	4c4 <getpid>
  54:	85aa                	mv	a1,a0
  56:	00001517          	auipc	a0,0x1
  5a:	de250513          	addi	a0,a0,-542 # e38 <malloc+0x136>
  5e:	06d000ef          	jal	8ca <printf>
    exit(42);
  62:	02a00513          	li	a0,42
  66:	3de000ef          	jal	444 <exit>
    printf("fork failed!\n");
  6a:	00001517          	auipc	a0,0x1
  6e:	e0650513          	addi	a0,a0,-506 # e70 <malloc+0x16e>
  72:	059000ef          	jal	8ca <printf>
}
  76:	bfc9                	j	48 <test_basic_syscalls+0x48>

0000000000000078 <test_parameter_passing>:

void test_parameter_passing(void) {
  78:	7179                	addi	sp,sp,-48
  7a:	f406                	sd	ra,40(sp)
  7c:	f022                	sd	s0,32(sp)
  7e:	ec26                	sd	s1,24(sp)
  80:	e84a                	sd	s2,16(sp)
  82:	1800                	addi	s0,sp,48
  printf("\nTesting parameter passing...\n");
  84:	00001517          	auipc	a0,0x1
  88:	dfc50513          	addi	a0,a0,-516 # e80 <malloc+0x17e>
  8c:	03f000ef          	jal	8ca <printf>
  // 测试不同类型参数的传递 2
  char buffer[] = "Hello, World!";
  90:	00001797          	auipc	a5,0x1
  94:	e3078793          	addi	a5,a5,-464 # ec0 <malloc+0x1be>
  98:	6398                	ld	a4,0(a5)
  9a:	fce43823          	sd	a4,-48(s0)
  9e:	4798                	lw	a4,8(a5)
  a0:	fce42c23          	sw	a4,-40(s0)
  a4:	00c7d783          	lhu	a5,12(a5)
  a8:	fcf41e23          	sh	a5,-36(s0)
  int fd = open("/dev/console", O_RDWR);
  ac:	4589                	li	a1,2
  ae:	00001517          	auipc	a0,0x1
  b2:	df250513          	addi	a0,a0,-526 # ea0 <malloc+0x19e>
  b6:	3ce000ef          	jal	484 <open>
  ba:	84aa                	mv	s1,a0

  if (fd >= 0) {
  bc:	02055963          	bgez	a0,ee <test_parameter_passing+0x76>
    printf("Wrote %d bytes\n", bytes_written);
    close(fd);
  }

  // 测试边界情况
  write(-1, buffer, 10); // 无效文件描述符
  c0:	fd040913          	addi	s2,s0,-48
  c4:	4629                	li	a2,10
  c6:	85ca                	mv	a1,s2
  c8:	557d                	li	a0,-1
  ca:	39a000ef          	jal	464 <write>
  write(fd, NULL, 10);   // 空指针
  ce:	4629                	li	a2,10
  d0:	4581                	li	a1,0
  d2:	8526                	mv	a0,s1
  d4:	390000ef          	jal	464 <write>
  write(fd, buffer, -1); // 负数长度
  d8:	567d                	li	a2,-1
  da:	85ca                	mv	a1,s2
  dc:	8526                	mv	a0,s1
  de:	386000ef          	jal	464 <write>
}
  e2:	70a2                	ld	ra,40(sp)
  e4:	7402                	ld	s0,32(sp)
  e6:	64e2                	ld	s1,24(sp)
  e8:	6942                	ld	s2,16(sp)
  ea:	6145                	addi	sp,sp,48
  ec:	8082                	ret
    int bytes_written = write(fd, buffer, strlen(buffer));
  ee:	fd040913          	addi	s2,s0,-48
  f2:	854a                	mv	a0,s2
  f4:	0fa000ef          	jal	1ee <strlen>
  f8:	862a                	mv	a2,a0
  fa:	85ca                	mv	a1,s2
  fc:	8526                	mv	a0,s1
  fe:	366000ef          	jal	464 <write>
 102:	85aa                	mv	a1,a0
    printf("Wrote %d bytes\n", bytes_written);
 104:	00001517          	auipc	a0,0x1
 108:	dac50513          	addi	a0,a0,-596 # eb0 <malloc+0x1ae>
 10c:	7be000ef          	jal	8ca <printf>
    close(fd);
 110:	8526                	mv	a0,s1
 112:	35a000ef          	jal	46c <close>
 116:	b76d                	j	c0 <test_parameter_passing+0x48>

0000000000000118 <test_syscall_performance>:

void test_syscall_performance(void) { 
 118:	1101                	addi	sp,sp,-32
 11a:	ec06                	sd	ra,24(sp)
 11c:	e822                	sd	s0,16(sp)
 11e:	e426                	sd	s1,8(sp)
 120:	e04a                	sd	s2,0(sp)
 122:	1000                	addi	s0,sp,32
uint64 start_time = get_time(); 
 124:	3c8000ef          	jal	4ec <get_time>
 128:	892a                	mv	s2,a0
 12a:	6489                	lui	s1,0x2
 12c:	71048493          	addi	s1,s1,1808 # 2710 <argv+0x1700>

// 大量系统调用测试 
for (int i = 0; i < 10000; i++) { 
getpid(); // 简单的系统调用 
 130:	394000ef          	jal	4c4 <getpid>
for (int i = 0; i < 10000; i++) { 
 134:	34fd                	addiw	s1,s1,-1
 136:	fced                	bnez	s1,130 <test_syscall_performance+0x18>
} 

uint64 end_time = get_time(); 
 138:	3b4000ef          	jal	4ec <get_time>
printf("10000 getpid() calls took %lu cycles\n", 
 13c:	412505b3          	sub	a1,a0,s2
 140:	00001517          	auipc	a0,0x1
 144:	d9050513          	addi	a0,a0,-624 # ed0 <malloc+0x1ce>
 148:	782000ef          	jal	8ca <printf>
end_time - start_time); 
}
 14c:	60e2                	ld	ra,24(sp)
 14e:	6442                	ld	s0,16(sp)
 150:	64a2                	ld	s1,8(sp)
 152:	6902                	ld	s2,0(sp)
 154:	6105                	addi	sp,sp,32
 156:	8082                	ret

0000000000000158 <main>:

int main(void) {
 158:	1141                	addi	sp,sp,-16
 15a:	e406                	sd	ra,8(sp)
 15c:	e022                	sd	s0,0(sp)
 15e:	0800                	addi	s0,sp,16
  printf("\n!!!start executing syscalltest!!!\n\n");
 160:	00001517          	auipc	a0,0x1
 164:	d9850513          	addi	a0,a0,-616 # ef8 <malloc+0x1f6>
 168:	762000ef          	jal	8ca <printf>

  test_basic_syscalls();
 16c:	e95ff0ef          	jal	0 <test_basic_syscalls>

  test_syscall_performance();
 170:	fa9ff0ef          	jal	118 <test_syscall_performance>

  test_parameter_passing();
 174:	f05ff0ef          	jal	78 <test_parameter_passing>

  printf("\n!!!end executing syscalltest!!!\n\n");
 178:	00001517          	auipc	a0,0x1
 17c:	da850513          	addi	a0,a0,-600 # f20 <malloc+0x21e>
 180:	74a000ef          	jal	8ca <printf>

  return 0;

}
 184:	4501                	li	a0,0
 186:	60a2                	ld	ra,8(sp)
 188:	6402                	ld	s0,0(sp)
 18a:	0141                	addi	sp,sp,16
 18c:	8082                	ret

000000000000018e <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 18e:	1141                	addi	sp,sp,-16
 190:	e406                	sd	ra,8(sp)
 192:	e022                	sd	s0,0(sp)
 194:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 196:	fc3ff0ef          	jal	158 <main>
  exit(r);
 19a:	2aa000ef          	jal	444 <exit>

000000000000019e <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
 19e:	1141                	addi	sp,sp,-16
 1a0:	e406                	sd	ra,8(sp)
 1a2:	e022                	sd	s0,0(sp)
 1a4:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 1a6:	87aa                	mv	a5,a0
 1a8:	0585                	addi	a1,a1,1
 1aa:	0785                	addi	a5,a5,1
 1ac:	fff5c703          	lbu	a4,-1(a1)
 1b0:	fee78fa3          	sb	a4,-1(a5)
 1b4:	fb75                	bnez	a4,1a8 <strcpy+0xa>
    ;
  return os;
}
 1b6:	60a2                	ld	ra,8(sp)
 1b8:	6402                	ld	s0,0(sp)
 1ba:	0141                	addi	sp,sp,16
 1bc:	8082                	ret

00000000000001be <strcmp>:

int
strcmp(const char *p, const char *q)
{
 1be:	1141                	addi	sp,sp,-16
 1c0:	e406                	sd	ra,8(sp)
 1c2:	e022                	sd	s0,0(sp)
 1c4:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 1c6:	00054783          	lbu	a5,0(a0)
 1ca:	cb91                	beqz	a5,1de <strcmp+0x20>
 1cc:	0005c703          	lbu	a4,0(a1)
 1d0:	00f71763          	bne	a4,a5,1de <strcmp+0x20>
    p++, q++;
 1d4:	0505                	addi	a0,a0,1
 1d6:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 1d8:	00054783          	lbu	a5,0(a0)
 1dc:	fbe5                	bnez	a5,1cc <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
 1de:	0005c503          	lbu	a0,0(a1)
}
 1e2:	40a7853b          	subw	a0,a5,a0
 1e6:	60a2                	ld	ra,8(sp)
 1e8:	6402                	ld	s0,0(sp)
 1ea:	0141                	addi	sp,sp,16
 1ec:	8082                	ret

00000000000001ee <strlen>:

uint
strlen(const char *s)
{
 1ee:	1141                	addi	sp,sp,-16
 1f0:	e406                	sd	ra,8(sp)
 1f2:	e022                	sd	s0,0(sp)
 1f4:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 1f6:	00054783          	lbu	a5,0(a0)
 1fa:	cf91                	beqz	a5,216 <strlen+0x28>
 1fc:	00150793          	addi	a5,a0,1
 200:	86be                	mv	a3,a5
 202:	0785                	addi	a5,a5,1
 204:	fff7c703          	lbu	a4,-1(a5)
 208:	ff65                	bnez	a4,200 <strlen+0x12>
 20a:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
 20e:	60a2                	ld	ra,8(sp)
 210:	6402                	ld	s0,0(sp)
 212:	0141                	addi	sp,sp,16
 214:	8082                	ret
  for(n = 0; s[n]; n++)
 216:	4501                	li	a0,0
 218:	bfdd                	j	20e <strlen+0x20>

000000000000021a <memset>:

void*
memset(void *dst, int c, uint n)
{
 21a:	1141                	addi	sp,sp,-16
 21c:	e406                	sd	ra,8(sp)
 21e:	e022                	sd	s0,0(sp)
 220:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 222:	ca19                	beqz	a2,238 <memset+0x1e>
 224:	87aa                	mv	a5,a0
 226:	1602                	slli	a2,a2,0x20
 228:	9201                	srli	a2,a2,0x20
 22a:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 22e:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 232:	0785                	addi	a5,a5,1
 234:	fee79de3          	bne	a5,a4,22e <memset+0x14>
  }
  return dst;
}
 238:	60a2                	ld	ra,8(sp)
 23a:	6402                	ld	s0,0(sp)
 23c:	0141                	addi	sp,sp,16
 23e:	8082                	ret

0000000000000240 <strchr>:

char*
strchr(const char *s, char c)
{
 240:	1141                	addi	sp,sp,-16
 242:	e406                	sd	ra,8(sp)
 244:	e022                	sd	s0,0(sp)
 246:	0800                	addi	s0,sp,16
  for(; *s; s++)
 248:	00054783          	lbu	a5,0(a0)
 24c:	cf81                	beqz	a5,264 <strchr+0x24>
    if(*s == c)
 24e:	00f58763          	beq	a1,a5,25c <strchr+0x1c>
  for(; *s; s++)
 252:	0505                	addi	a0,a0,1
 254:	00054783          	lbu	a5,0(a0)
 258:	fbfd                	bnez	a5,24e <strchr+0xe>
      return (char*)s;
  return 0;
 25a:	4501                	li	a0,0
}
 25c:	60a2                	ld	ra,8(sp)
 25e:	6402                	ld	s0,0(sp)
 260:	0141                	addi	sp,sp,16
 262:	8082                	ret
  return 0;
 264:	4501                	li	a0,0
 266:	bfdd                	j	25c <strchr+0x1c>

0000000000000268 <gets>:

char*
gets(char *buf, int max)
{
 268:	711d                	addi	sp,sp,-96
 26a:	ec86                	sd	ra,88(sp)
 26c:	e8a2                	sd	s0,80(sp)
 26e:	e4a6                	sd	s1,72(sp)
 270:	e0ca                	sd	s2,64(sp)
 272:	fc4e                	sd	s3,56(sp)
 274:	f852                	sd	s4,48(sp)
 276:	f456                	sd	s5,40(sp)
 278:	f05a                	sd	s6,32(sp)
 27a:	ec5e                	sd	s7,24(sp)
 27c:	e862                	sd	s8,16(sp)
 27e:	1080                	addi	s0,sp,96
 280:	8baa                	mv	s7,a0
 282:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 284:	892a                	mv	s2,a0
 286:	4481                	li	s1,0
    cc = read(0, &c, 1);
 288:	faf40b13          	addi	s6,s0,-81
 28c:	4a85                	li	s5,1
  for(i=0; i+1 < max; ){
 28e:	8c26                	mv	s8,s1
 290:	0014899b          	addiw	s3,s1,1
 294:	84ce                	mv	s1,s3
 296:	0349d463          	bge	s3,s4,2be <gets+0x56>
    cc = read(0, &c, 1);
 29a:	8656                	mv	a2,s5
 29c:	85da                	mv	a1,s6
 29e:	4501                	li	a0,0
 2a0:	1bc000ef          	jal	45c <read>
    if(cc < 1)
 2a4:	00a05d63          	blez	a0,2be <gets+0x56>
      break;
    buf[i++] = c;
 2a8:	faf44783          	lbu	a5,-81(s0)
 2ac:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 2b0:	0905                	addi	s2,s2,1
 2b2:	ff678713          	addi	a4,a5,-10
 2b6:	c319                	beqz	a4,2bc <gets+0x54>
 2b8:	17cd                	addi	a5,a5,-13
 2ba:	fbf1                	bnez	a5,28e <gets+0x26>
    buf[i++] = c;
 2bc:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
 2be:	9c5e                	add	s8,s8,s7
 2c0:	000c0023          	sb	zero,0(s8)
  return buf;
}
 2c4:	855e                	mv	a0,s7
 2c6:	60e6                	ld	ra,88(sp)
 2c8:	6446                	ld	s0,80(sp)
 2ca:	64a6                	ld	s1,72(sp)
 2cc:	6906                	ld	s2,64(sp)
 2ce:	79e2                	ld	s3,56(sp)
 2d0:	7a42                	ld	s4,48(sp)
 2d2:	7aa2                	ld	s5,40(sp)
 2d4:	7b02                	ld	s6,32(sp)
 2d6:	6be2                	ld	s7,24(sp)
 2d8:	6c42                	ld	s8,16(sp)
 2da:	6125                	addi	sp,sp,96
 2dc:	8082                	ret

00000000000002de <stat>:

int
stat(const char *n, struct stat *st)
{
 2de:	1101                	addi	sp,sp,-32
 2e0:	ec06                	sd	ra,24(sp)
 2e2:	e822                	sd	s0,16(sp)
 2e4:	e04a                	sd	s2,0(sp)
 2e6:	1000                	addi	s0,sp,32
 2e8:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 2ea:	4581                	li	a1,0
 2ec:	198000ef          	jal	484 <open>
  if(fd < 0)
 2f0:	02054263          	bltz	a0,314 <stat+0x36>
 2f4:	e426                	sd	s1,8(sp)
 2f6:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 2f8:	85ca                	mv	a1,s2
 2fa:	1a2000ef          	jal	49c <fstat>
 2fe:	892a                	mv	s2,a0
  close(fd);
 300:	8526                	mv	a0,s1
 302:	16a000ef          	jal	46c <close>
  return r;
 306:	64a2                	ld	s1,8(sp)
}
 308:	854a                	mv	a0,s2
 30a:	60e2                	ld	ra,24(sp)
 30c:	6442                	ld	s0,16(sp)
 30e:	6902                	ld	s2,0(sp)
 310:	6105                	addi	sp,sp,32
 312:	8082                	ret
    return -1;
 314:	57fd                	li	a5,-1
 316:	893e                	mv	s2,a5
 318:	bfc5                	j	308 <stat+0x2a>

000000000000031a <atoi>:

int
atoi(const char *s)
{
 31a:	1141                	addi	sp,sp,-16
 31c:	e406                	sd	ra,8(sp)
 31e:	e022                	sd	s0,0(sp)
 320:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 322:	00054683          	lbu	a3,0(a0)
 326:	fd06879b          	addiw	a5,a3,-48
 32a:	0ff7f793          	zext.b	a5,a5
 32e:	4625                	li	a2,9
 330:	02f66963          	bltu	a2,a5,362 <atoi+0x48>
 334:	872a                	mv	a4,a0
  n = 0;
 336:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
 338:	0705                	addi	a4,a4,1
 33a:	0025179b          	slliw	a5,a0,0x2
 33e:	9fa9                	addw	a5,a5,a0
 340:	0017979b          	slliw	a5,a5,0x1
 344:	9fb5                	addw	a5,a5,a3
 346:	fd07851b          	addiw	a0,a5,-48
  while('0' <= *s && *s <= '9')
 34a:	00074683          	lbu	a3,0(a4)
 34e:	fd06879b          	addiw	a5,a3,-48
 352:	0ff7f793          	zext.b	a5,a5
 356:	fef671e3          	bgeu	a2,a5,338 <atoi+0x1e>
  return n;
}
 35a:	60a2                	ld	ra,8(sp)
 35c:	6402                	ld	s0,0(sp)
 35e:	0141                	addi	sp,sp,16
 360:	8082                	ret
  n = 0;
 362:	4501                	li	a0,0
 364:	bfdd                	j	35a <atoi+0x40>

0000000000000366 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 366:	1141                	addi	sp,sp,-16
 368:	e406                	sd	ra,8(sp)
 36a:	e022                	sd	s0,0(sp)
 36c:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 36e:	02b57563          	bgeu	a0,a1,398 <memmove+0x32>
    while(n-- > 0)
 372:	00c05f63          	blez	a2,390 <memmove+0x2a>
 376:	1602                	slli	a2,a2,0x20
 378:	9201                	srli	a2,a2,0x20
 37a:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 37e:	872a                	mv	a4,a0
      *dst++ = *src++;
 380:	0585                	addi	a1,a1,1
 382:	0705                	addi	a4,a4,1
 384:	fff5c683          	lbu	a3,-1(a1)
 388:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 38c:	fee79ae3          	bne	a5,a4,380 <memmove+0x1a>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 390:	60a2                	ld	ra,8(sp)
 392:	6402                	ld	s0,0(sp)
 394:	0141                	addi	sp,sp,16
 396:	8082                	ret
    while(n-- > 0)
 398:	fec05ce3          	blez	a2,390 <memmove+0x2a>
    dst += n;
 39c:	00c50733          	add	a4,a0,a2
    src += n;
 3a0:	95b2                	add	a1,a1,a2
 3a2:	fff6079b          	addiw	a5,a2,-1
 3a6:	1782                	slli	a5,a5,0x20
 3a8:	9381                	srli	a5,a5,0x20
 3aa:	fff7c793          	not	a5,a5
 3ae:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 3b0:	15fd                	addi	a1,a1,-1
 3b2:	177d                	addi	a4,a4,-1
 3b4:	0005c683          	lbu	a3,0(a1)
 3b8:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 3bc:	fef71ae3          	bne	a4,a5,3b0 <memmove+0x4a>
 3c0:	bfc1                	j	390 <memmove+0x2a>

00000000000003c2 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 3c2:	1141                	addi	sp,sp,-16
 3c4:	e406                	sd	ra,8(sp)
 3c6:	e022                	sd	s0,0(sp)
 3c8:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 3ca:	c61d                	beqz	a2,3f8 <memcmp+0x36>
 3cc:	1602                	slli	a2,a2,0x20
 3ce:	9201                	srli	a2,a2,0x20
 3d0:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
 3d4:	00054783          	lbu	a5,0(a0)
 3d8:	0005c703          	lbu	a4,0(a1)
 3dc:	00e79863          	bne	a5,a4,3ec <memcmp+0x2a>
      return *p1 - *p2;
    }
    p1++;
 3e0:	0505                	addi	a0,a0,1
    p2++;
 3e2:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 3e4:	fed518e3          	bne	a0,a3,3d4 <memcmp+0x12>
  }
  return 0;
 3e8:	4501                	li	a0,0
 3ea:	a019                	j	3f0 <memcmp+0x2e>
      return *p1 - *p2;
 3ec:	40e7853b          	subw	a0,a5,a4
}
 3f0:	60a2                	ld	ra,8(sp)
 3f2:	6402                	ld	s0,0(sp)
 3f4:	0141                	addi	sp,sp,16
 3f6:	8082                	ret
  return 0;
 3f8:	4501                	li	a0,0
 3fa:	bfdd                	j	3f0 <memcmp+0x2e>

00000000000003fc <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 3fc:	1141                	addi	sp,sp,-16
 3fe:	e406                	sd	ra,8(sp)
 400:	e022                	sd	s0,0(sp)
 402:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 404:	f63ff0ef          	jal	366 <memmove>
}
 408:	60a2                	ld	ra,8(sp)
 40a:	6402                	ld	s0,0(sp)
 40c:	0141                	addi	sp,sp,16
 40e:	8082                	ret

0000000000000410 <sbrk>:

char *
sbrk(int n) {
 410:	1141                	addi	sp,sp,-16
 412:	e406                	sd	ra,8(sp)
 414:	e022                	sd	s0,0(sp)
 416:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 418:	4585                	li	a1,1
 41a:	0b2000ef          	jal	4cc <sys_sbrk>
}
 41e:	60a2                	ld	ra,8(sp)
 420:	6402                	ld	s0,0(sp)
 422:	0141                	addi	sp,sp,16
 424:	8082                	ret

0000000000000426 <sbrklazy>:

char *
sbrklazy(int n) {
 426:	1141                	addi	sp,sp,-16
 428:	e406                	sd	ra,8(sp)
 42a:	e022                	sd	s0,0(sp)
 42c:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 42e:	4589                	li	a1,2
 430:	09c000ef          	jal	4cc <sys_sbrk>
}
 434:	60a2                	ld	ra,8(sp)
 436:	6402                	ld	s0,0(sp)
 438:	0141                	addi	sp,sp,16
 43a:	8082                	ret

000000000000043c <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 43c:	4885                	li	a7,1
 ecall
 43e:	00000073          	ecall
 ret
 442:	8082                	ret

0000000000000444 <exit>:
.global exit
exit:
 li a7, SYS_exit
 444:	4889                	li	a7,2
 ecall
 446:	00000073          	ecall
 ret
 44a:	8082                	ret

000000000000044c <wait>:
.global wait
wait:
 li a7, SYS_wait
 44c:	488d                	li	a7,3
 ecall
 44e:	00000073          	ecall
 ret
 452:	8082                	ret

0000000000000454 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 454:	4891                	li	a7,4
 ecall
 456:	00000073          	ecall
 ret
 45a:	8082                	ret

000000000000045c <read>:
.global read
read:
 li a7, SYS_read
 45c:	4895                	li	a7,5
 ecall
 45e:	00000073          	ecall
 ret
 462:	8082                	ret

0000000000000464 <write>:
.global write
write:
 li a7, SYS_write
 464:	48c1                	li	a7,16
 ecall
 466:	00000073          	ecall
 ret
 46a:	8082                	ret

000000000000046c <close>:
.global close
close:
 li a7, SYS_close
 46c:	48d5                	li	a7,21
 ecall
 46e:	00000073          	ecall
 ret
 472:	8082                	ret

0000000000000474 <kill>:
.global kill
kill:
 li a7, SYS_kill
 474:	4899                	li	a7,6
 ecall
 476:	00000073          	ecall
 ret
 47a:	8082                	ret

000000000000047c <exec>:
.global exec
exec:
 li a7, SYS_exec
 47c:	489d                	li	a7,7
 ecall
 47e:	00000073          	ecall
 ret
 482:	8082                	ret

0000000000000484 <open>:
.global open
open:
 li a7, SYS_open
 484:	48bd                	li	a7,15
 ecall
 486:	00000073          	ecall
 ret
 48a:	8082                	ret

000000000000048c <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 48c:	48c5                	li	a7,17
 ecall
 48e:	00000073          	ecall
 ret
 492:	8082                	ret

0000000000000494 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 494:	48c9                	li	a7,18
 ecall
 496:	00000073          	ecall
 ret
 49a:	8082                	ret

000000000000049c <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 49c:	48a1                	li	a7,8
 ecall
 49e:	00000073          	ecall
 ret
 4a2:	8082                	ret

00000000000004a4 <link>:
.global link
link:
 li a7, SYS_link
 4a4:	48cd                	li	a7,19
 ecall
 4a6:	00000073          	ecall
 ret
 4aa:	8082                	ret

00000000000004ac <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 4ac:	48d1                	li	a7,20
 ecall
 4ae:	00000073          	ecall
 ret
 4b2:	8082                	ret

00000000000004b4 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 4b4:	48a5                	li	a7,9
 ecall
 4b6:	00000073          	ecall
 ret
 4ba:	8082                	ret

00000000000004bc <dup>:
.global dup
dup:
 li a7, SYS_dup
 4bc:	48a9                	li	a7,10
 ecall
 4be:	00000073          	ecall
 ret
 4c2:	8082                	ret

00000000000004c4 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 4c4:	48ad                	li	a7,11
 ecall
 4c6:	00000073          	ecall
 ret
 4ca:	8082                	ret

00000000000004cc <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 4cc:	48b1                	li	a7,12
 ecall
 4ce:	00000073          	ecall
 ret
 4d2:	8082                	ret

00000000000004d4 <pause>:
.global pause
pause:
 li a7, SYS_pause
 4d4:	48b5                	li	a7,13
 ecall
 4d6:	00000073          	ecall
 ret
 4da:	8082                	ret

00000000000004dc <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 4dc:	48b9                	li	a7,14
 ecall
 4de:	00000073          	ecall
 ret
 4e2:	8082                	ret

00000000000004e4 <user_printf>:
.global user_printf
user_printf:
 li a7, SYS_user_printf
 4e4:	48d9                	li	a7,22
 ecall
 4e6:	00000073          	ecall
 ret
 4ea:	8082                	ret

00000000000004ec <get_time>:
.global get_time
get_time:
 li a7, SYS_get_time
 4ec:	48dd                	li	a7,23
 ecall
 4ee:	00000073          	ecall
 ret
 4f2:	8082                	ret

00000000000004f4 <crashlog>:
.global crashlog
crashlog:
 li a7, SYS_crashlog
 4f4:	48e1                	li	a7,24
 ecall
 4f6:	00000073          	ecall
 ret
 4fa:	8082                	ret

00000000000004fc <sprint_putc>:

// 专用 putc，用于替换原本写入 fd 的 putc。
// 注意：不会写超过 n-1 的部分（留出 '\0'）。
static void
sprint_putc(struct sprintbuf *b, char c)
{
 4fc:	1141                	addi	sp,sp,-16
 4fe:	e406                	sd	ra,8(sp)
 500:	e022                	sd	s0,0(sp)
 502:	0800                	addi	s0,sp,16
  if(b->i < b->n - 1){
 504:	4558                	lw	a4,12(a0)
 506:	451c                	lw	a5,8(a0)
 508:	37fd                	addiw	a5,a5,-1
 50a:	00f75663          	bge	a4,a5,516 <sprint_putc+0x1a>
    b->buf[b->i] = c;
 50e:	611c                	ld	a5,0(a0)
 510:	97ba                	add	a5,a5,a4
 512:	00b78023          	sb	a1,0(a5)
  }
  b->i += 1; // 逻辑长度永远会递增（用于返回值）
 516:	455c                	lw	a5,12(a0)
 518:	2785                	addiw	a5,a5,1
 51a:	c55c                	sw	a5,12(a0)
}
 51c:	60a2                	ld	ra,8(sp)
 51e:	6402                	ld	s0,0(sp)
 520:	0141                	addi	sp,sp,16
 522:	8082                	ret

0000000000000524 <putc>:
{
 524:	1101                	addi	sp,sp,-32
 526:	ec06                	sd	ra,24(sp)
 528:	e822                	sd	s0,16(sp)
 52a:	1000                	addi	s0,sp,32
 52c:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 530:	4605                	li	a2,1
 532:	fef40593          	addi	a1,s0,-17
 536:	f2fff0ef          	jal	464 <write>
}
 53a:	60e2                	ld	ra,24(sp)
 53c:	6442                	ld	s0,16(sp)
 53e:	6105                	addi	sp,sp,32
 540:	8082                	ret

0000000000000542 <printint>:
{
 542:	715d                	addi	sp,sp,-80
 544:	e486                	sd	ra,72(sp)
 546:	e0a2                	sd	s0,64(sp)
 548:	f84a                	sd	s2,48(sp)
 54a:	f44e                	sd	s3,40(sp)
 54c:	0880                	addi	s0,sp,80
 54e:	892a                	mv	s2,a0
  if(sgn && xx < 0){
 550:	c6d1                	beqz	a3,5dc <printint+0x9a>
 552:	0805d563          	bgez	a1,5dc <printint+0x9a>
    x = -xx;
 556:	40b005b3          	neg	a1,a1
    neg = 1;
 55a:	4305                	li	t1,1
  i = 0;
 55c:	fb840993          	addi	s3,s0,-72
  neg = 0;
 560:	86ce                	mv	a3,s3
  i = 0;
 562:	4701                	li	a4,0
    buf[i++] = digits[x % base];
 564:	00001817          	auipc	a6,0x1
 568:	9ec80813          	addi	a6,a6,-1556 # f50 <digits>
 56c:	88ba                	mv	a7,a4
 56e:	0017051b          	addiw	a0,a4,1
 572:	872a                	mv	a4,a0
 574:	02c5f7b3          	remu	a5,a1,a2
 578:	97c2                	add	a5,a5,a6
 57a:	0007c783          	lbu	a5,0(a5)
 57e:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 582:	87ae                	mv	a5,a1
 584:	02c5d5b3          	divu	a1,a1,a2
 588:	0685                	addi	a3,a3,1
 58a:	fec7f1e3          	bgeu	a5,a2,56c <printint+0x2a>
  if(neg)
 58e:	00030c63          	beqz	t1,5a6 <printint+0x64>
    buf[i++] = '-';
 592:	fd050793          	addi	a5,a0,-48
 596:	00878533          	add	a0,a5,s0
 59a:	02d00793          	li	a5,45
 59e:	fef50423          	sb	a5,-24(a0)
 5a2:	0028871b          	addiw	a4,a7,2
  while(--i >= 0)
 5a6:	02e05563          	blez	a4,5d0 <printint+0x8e>
 5aa:	fc26                	sd	s1,56(sp)
 5ac:	377d                	addiw	a4,a4,-1
 5ae:	00e984b3          	add	s1,s3,a4
 5b2:	19fd                	addi	s3,s3,-1
 5b4:	99ba                	add	s3,s3,a4
 5b6:	1702                	slli	a4,a4,0x20
 5b8:	9301                	srli	a4,a4,0x20
 5ba:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 5be:	0004c583          	lbu	a1,0(s1)
 5c2:	854a                	mv	a0,s2
 5c4:	f61ff0ef          	jal	524 <putc>
  while(--i >= 0)
 5c8:	14fd                	addi	s1,s1,-1
 5ca:	ff349ae3          	bne	s1,s3,5be <printint+0x7c>
 5ce:	74e2                	ld	s1,56(sp)
}
 5d0:	60a6                	ld	ra,72(sp)
 5d2:	6406                	ld	s0,64(sp)
 5d4:	7942                	ld	s2,48(sp)
 5d6:	79a2                	ld	s3,40(sp)
 5d8:	6161                	addi	sp,sp,80
 5da:	8082                	ret
  neg = 0;
 5dc:	4301                	li	t1,0
 5de:	bfbd                	j	55c <printint+0x1a>

00000000000005e0 <vprintf>:
{
 5e0:	711d                	addi	sp,sp,-96
 5e2:	ec86                	sd	ra,88(sp)
 5e4:	e8a2                	sd	s0,80(sp)
 5e6:	e4a6                	sd	s1,72(sp)
 5e8:	1080                	addi	s0,sp,96
  for(i = 0; fmt[i]; i++){
 5ea:	0005c483          	lbu	s1,0(a1)
 5ee:	22048363          	beqz	s1,814 <vprintf+0x234>
 5f2:	e0ca                	sd	s2,64(sp)
 5f4:	fc4e                	sd	s3,56(sp)
 5f6:	f852                	sd	s4,48(sp)
 5f8:	f456                	sd	s5,40(sp)
 5fa:	f05a                	sd	s6,32(sp)
 5fc:	ec5e                	sd	s7,24(sp)
 5fe:	e862                	sd	s8,16(sp)
 600:	8b2a                	mv	s6,a0
 602:	8a2e                	mv	s4,a1
 604:	8bb2                	mv	s7,a2
  state = 0;
 606:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
 608:	4901                	li	s2,0
 60a:	4701                	li	a4,0
    } else if(state == '%'){
 60c:	02500a93          	li	s5,37
      if(c0 == 'd'){
 610:	06400c13          	li	s8,100
 614:	a00d                	j	636 <vprintf+0x56>
        putc(fd, c0);
 616:	85a6                	mv	a1,s1
 618:	855a                	mv	a0,s6
 61a:	f0bff0ef          	jal	524 <putc>
 61e:	a019                	j	624 <vprintf+0x44>
    } else if(state == '%'){
 620:	03598363          	beq	s3,s5,646 <vprintf+0x66>
  for(i = 0; fmt[i]; i++){
 624:	0019079b          	addiw	a5,s2,1
 628:	893e                	mv	s2,a5
 62a:	873e                	mv	a4,a5
 62c:	97d2                	add	a5,a5,s4
 62e:	0007c483          	lbu	s1,0(a5)
 632:	1c048a63          	beqz	s1,806 <vprintf+0x226>
    c0 = fmt[i] & 0xff;
 636:	0004879b          	sext.w	a5,s1
    if(state == 0){
 63a:	fe0993e3          	bnez	s3,620 <vprintf+0x40>
      if(c0 == '%'){
 63e:	fd579ce3          	bne	a5,s5,616 <vprintf+0x36>
        state = '%';
 642:	89be                	mv	s3,a5
 644:	b7c5                	j	624 <vprintf+0x44>
      if(c0) c1 = fmt[i+1] & 0xff;
 646:	00ea06b3          	add	a3,s4,a4
 64a:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
 64e:	1c060863          	beqz	a2,81e <vprintf+0x23e>
      if(c0 == 'd'){
 652:	03878763          	beq	a5,s8,680 <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
 656:	f9478693          	addi	a3,a5,-108
 65a:	0016b693          	seqz	a3,a3
 65e:	f9c60593          	addi	a1,a2,-100
 662:	e99d                	bnez	a1,698 <vprintf+0xb8>
 664:	ca95                	beqz	a3,698 <vprintf+0xb8>
        printint(fd, va_arg(ap, uint64), 10, 1);
 666:	008b8493          	addi	s1,s7,8
 66a:	4685                	li	a3,1
 66c:	4629                	li	a2,10
 66e:	000bb583          	ld	a1,0(s7)
 672:	855a                	mv	a0,s6
 674:	ecfff0ef          	jal	542 <printint>
        i += 1;
 678:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 67a:	8ba6                	mv	s7,s1
      state = 0;
 67c:	4981                	li	s3,0
 67e:	b75d                	j	624 <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
 680:	008b8493          	addi	s1,s7,8
 684:	4685                	li	a3,1
 686:	4629                	li	a2,10
 688:	000ba583          	lw	a1,0(s7)
 68c:	855a                	mv	a0,s6
 68e:	eb5ff0ef          	jal	542 <printint>
 692:	8ba6                	mv	s7,s1
      state = 0;
 694:	4981                	li	s3,0
 696:	b779                	j	624 <vprintf+0x44>
      if(c1) c2 = fmt[i+2] & 0xff;
 698:	9752                	add	a4,a4,s4
 69a:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 69e:	f9460713          	addi	a4,a2,-108
 6a2:	00173713          	seqz	a4,a4
 6a6:	8f75                	and	a4,a4,a3
 6a8:	f9c58513          	addi	a0,a1,-100
 6ac:	18051363          	bnez	a0,832 <vprintf+0x252>
 6b0:	18070163          	beqz	a4,832 <vprintf+0x252>
        printint(fd, va_arg(ap, uint64), 10, 1);
 6b4:	008b8493          	addi	s1,s7,8
 6b8:	4685                	li	a3,1
 6ba:	4629                	li	a2,10
 6bc:	000bb583          	ld	a1,0(s7)
 6c0:	855a                	mv	a0,s6
 6c2:	e81ff0ef          	jal	542 <printint>
        i += 2;
 6c6:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 6c8:	8ba6                	mv	s7,s1
      state = 0;
 6ca:	4981                	li	s3,0
        i += 2;
 6cc:	bfa1                	j	624 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
 6ce:	008b8493          	addi	s1,s7,8
 6d2:	4681                	li	a3,0
 6d4:	4629                	li	a2,10
 6d6:	000be583          	lwu	a1,0(s7)
 6da:	855a                	mv	a0,s6
 6dc:	e67ff0ef          	jal	542 <printint>
 6e0:	8ba6                	mv	s7,s1
      state = 0;
 6e2:	4981                	li	s3,0
 6e4:	b781                	j	624 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6e6:	008b8493          	addi	s1,s7,8
 6ea:	4681                	li	a3,0
 6ec:	4629                	li	a2,10
 6ee:	000bb583          	ld	a1,0(s7)
 6f2:	855a                	mv	a0,s6
 6f4:	e4fff0ef          	jal	542 <printint>
        i += 1;
 6f8:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 6fa:	8ba6                	mv	s7,s1
      state = 0;
 6fc:	4981                	li	s3,0
 6fe:	b71d                	j	624 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 700:	008b8493          	addi	s1,s7,8
 704:	4681                	li	a3,0
 706:	4629                	li	a2,10
 708:	000bb583          	ld	a1,0(s7)
 70c:	855a                	mv	a0,s6
 70e:	e35ff0ef          	jal	542 <printint>
        i += 2;
 712:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 714:	8ba6                	mv	s7,s1
      state = 0;
 716:	4981                	li	s3,0
        i += 2;
 718:	b731                	j	624 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
 71a:	008b8493          	addi	s1,s7,8
 71e:	4681                	li	a3,0
 720:	4641                	li	a2,16
 722:	000be583          	lwu	a1,0(s7)
 726:	855a                	mv	a0,s6
 728:	e1bff0ef          	jal	542 <printint>
 72c:	8ba6                	mv	s7,s1
      state = 0;
 72e:	4981                	li	s3,0
 730:	bdd5                	j	624 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 732:	008b8493          	addi	s1,s7,8
 736:	4681                	li	a3,0
 738:	4641                	li	a2,16
 73a:	000bb583          	ld	a1,0(s7)
 73e:	855a                	mv	a0,s6
 740:	e03ff0ef          	jal	542 <printint>
        i += 1;
 744:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 746:	8ba6                	mv	s7,s1
      state = 0;
 748:	4981                	li	s3,0
 74a:	bde9                	j	624 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 74c:	008b8493          	addi	s1,s7,8
 750:	4681                	li	a3,0
 752:	4641                	li	a2,16
 754:	000bb583          	ld	a1,0(s7)
 758:	855a                	mv	a0,s6
 75a:	de9ff0ef          	jal	542 <printint>
        i += 2;
 75e:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 760:	8ba6                	mv	s7,s1
      state = 0;
 762:	4981                	li	s3,0
        i += 2;
 764:	b5c1                	j	624 <vprintf+0x44>
 766:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
 768:	008b8793          	addi	a5,s7,8
 76c:	8cbe                	mv	s9,a5
 76e:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 772:	03000593          	li	a1,48
 776:	855a                	mv	a0,s6
 778:	dadff0ef          	jal	524 <putc>
  putc(fd, 'x');
 77c:	07800593          	li	a1,120
 780:	855a                	mv	a0,s6
 782:	da3ff0ef          	jal	524 <putc>
 786:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 788:	00000b97          	auipc	s7,0x0
 78c:	7c8b8b93          	addi	s7,s7,1992 # f50 <digits>
 790:	03c9d793          	srli	a5,s3,0x3c
 794:	97de                	add	a5,a5,s7
 796:	0007c583          	lbu	a1,0(a5)
 79a:	855a                	mv	a0,s6
 79c:	d89ff0ef          	jal	524 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 7a0:	0992                	slli	s3,s3,0x4
 7a2:	34fd                	addiw	s1,s1,-1
 7a4:	f4f5                	bnez	s1,790 <vprintf+0x1b0>
        printptr(fd, va_arg(ap, uint64));
 7a6:	8be6                	mv	s7,s9
      state = 0;
 7a8:	4981                	li	s3,0
 7aa:	6ca2                	ld	s9,8(sp)
 7ac:	bda5                	j	624 <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
 7ae:	008b8493          	addi	s1,s7,8
 7b2:	000bc583          	lbu	a1,0(s7)
 7b6:	855a                	mv	a0,s6
 7b8:	d6dff0ef          	jal	524 <putc>
 7bc:	8ba6                	mv	s7,s1
      state = 0;
 7be:	4981                	li	s3,0
 7c0:	b595                	j	624 <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
 7c2:	008b8993          	addi	s3,s7,8
 7c6:	000bb483          	ld	s1,0(s7)
 7ca:	cc91                	beqz	s1,7e6 <vprintf+0x206>
        for(; *s; s++)
 7cc:	0004c583          	lbu	a1,0(s1)
 7d0:	c985                	beqz	a1,800 <vprintf+0x220>
          putc(fd, *s);
 7d2:	855a                	mv	a0,s6
 7d4:	d51ff0ef          	jal	524 <putc>
        for(; *s; s++)
 7d8:	0485                	addi	s1,s1,1
 7da:	0004c583          	lbu	a1,0(s1)
 7de:	f9f5                	bnez	a1,7d2 <vprintf+0x1f2>
        if((s = va_arg(ap, char*)) == 0)
 7e0:	8bce                	mv	s7,s3
      state = 0;
 7e2:	4981                	li	s3,0
 7e4:	b581                	j	624 <vprintf+0x44>
          s = "(null)";
 7e6:	00000497          	auipc	s1,0x0
 7ea:	76248493          	addi	s1,s1,1890 # f48 <malloc+0x246>
        for(; *s; s++)
 7ee:	02800593          	li	a1,40
 7f2:	b7c5                	j	7d2 <vprintf+0x1f2>
        putc(fd, '%');
 7f4:	85be                	mv	a1,a5
 7f6:	855a                	mv	a0,s6
 7f8:	d2dff0ef          	jal	524 <putc>
      state = 0;
 7fc:	4981                	li	s3,0
 7fe:	b51d                	j	624 <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
 800:	8bce                	mv	s7,s3
      state = 0;
 802:	4981                	li	s3,0
 804:	b505                	j	624 <vprintf+0x44>
 806:	6906                	ld	s2,64(sp)
 808:	79e2                	ld	s3,56(sp)
 80a:	7a42                	ld	s4,48(sp)
 80c:	7aa2                	ld	s5,40(sp)
 80e:	7b02                	ld	s6,32(sp)
 810:	6be2                	ld	s7,24(sp)
 812:	6c42                	ld	s8,16(sp)
}
 814:	60e6                	ld	ra,88(sp)
 816:	6446                	ld	s0,80(sp)
 818:	64a6                	ld	s1,72(sp)
 81a:	6125                	addi	sp,sp,96
 81c:	8082                	ret
      if(c0 == 'd'){
 81e:	06400713          	li	a4,100
 822:	e4e78fe3          	beq	a5,a4,680 <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
 826:	f9478693          	addi	a3,a5,-108
 82a:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
 82e:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 830:	4701                	li	a4,0
      } else if(c0 == 'u'){
 832:	07500513          	li	a0,117
 836:	e8a78ce3          	beq	a5,a0,6ce <vprintf+0xee>
      } else if(c0 == 'l' && c1 == 'u'){
 83a:	f8b60513          	addi	a0,a2,-117
 83e:	e119                	bnez	a0,844 <vprintf+0x264>
 840:	ea0693e3          	bnez	a3,6e6 <vprintf+0x106>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 844:	f8b58513          	addi	a0,a1,-117
 848:	e119                	bnez	a0,84e <vprintf+0x26e>
 84a:	ea071be3          	bnez	a4,700 <vprintf+0x120>
      } else if(c0 == 'x'){
 84e:	07800513          	li	a0,120
 852:	eca784e3          	beq	a5,a0,71a <vprintf+0x13a>
      } else if(c0 == 'l' && c1 == 'x'){
 856:	f8860613          	addi	a2,a2,-120
 85a:	e219                	bnez	a2,860 <vprintf+0x280>
 85c:	ec069be3          	bnez	a3,732 <vprintf+0x152>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 860:	f8858593          	addi	a1,a1,-120
 864:	e199                	bnez	a1,86a <vprintf+0x28a>
 866:	ee0713e3          	bnez	a4,74c <vprintf+0x16c>
      } else if(c0 == 'p'){
 86a:	07000713          	li	a4,112
 86e:	eee78ce3          	beq	a5,a4,766 <vprintf+0x186>
      } else if(c0 == 'c'){
 872:	06300713          	li	a4,99
 876:	f2e78ce3          	beq	a5,a4,7ae <vprintf+0x1ce>
      } else if(c0 == 's'){
 87a:	07300713          	li	a4,115
 87e:	f4e782e3          	beq	a5,a4,7c2 <vprintf+0x1e2>
      } else if(c0 == '%'){
 882:	02500713          	li	a4,37
 886:	f6e787e3          	beq	a5,a4,7f4 <vprintf+0x214>
        putc(fd, '%');
 88a:	02500593          	li	a1,37
 88e:	855a                	mv	a0,s6
 890:	c95ff0ef          	jal	524 <putc>
        putc(fd, c0);
 894:	85a6                	mv	a1,s1
 896:	855a                	mv	a0,s6
 898:	c8dff0ef          	jal	524 <putc>
      state = 0;
 89c:	4981                	li	s3,0
 89e:	b359                	j	624 <vprintf+0x44>

00000000000008a0 <fprintf>:
{
 8a0:	715d                	addi	sp,sp,-80
 8a2:	ec06                	sd	ra,24(sp)
 8a4:	e822                	sd	s0,16(sp)
 8a6:	1000                	addi	s0,sp,32
 8a8:	e010                	sd	a2,0(s0)
 8aa:	e414                	sd	a3,8(s0)
 8ac:	e818                	sd	a4,16(s0)
 8ae:	ec1c                	sd	a5,24(s0)
 8b0:	03043023          	sd	a6,32(s0)
 8b4:	03143423          	sd	a7,40(s0)
  va_start(ap, fmt);
 8b8:	8622                	mv	a2,s0
 8ba:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 8be:	d23ff0ef          	jal	5e0 <vprintf>
}
 8c2:	60e2                	ld	ra,24(sp)
 8c4:	6442                	ld	s0,16(sp)
 8c6:	6161                	addi	sp,sp,80
 8c8:	8082                	ret

00000000000008ca <printf>:
{
 8ca:	711d                	addi	sp,sp,-96
 8cc:	ec06                	sd	ra,24(sp)
 8ce:	e822                	sd	s0,16(sp)
 8d0:	1000                	addi	s0,sp,32
 8d2:	e40c                	sd	a1,8(s0)
 8d4:	e810                	sd	a2,16(s0)
 8d6:	ec14                	sd	a3,24(s0)
 8d8:	f018                	sd	a4,32(s0)
 8da:	f41c                	sd	a5,40(s0)
 8dc:	03043823          	sd	a6,48(s0)
 8e0:	03143c23          	sd	a7,56(s0)
  va_start(ap, fmt);
 8e4:	00840613          	addi	a2,s0,8
 8e8:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 8ec:	85aa                	mv	a1,a0
 8ee:	4505                	li	a0,1
 8f0:	cf1ff0ef          	jal	5e0 <vprintf>
}
 8f4:	60e2                	ld	ra,24(sp)
 8f6:	6442                	ld	s0,16(sp)
 8f8:	6125                	addi	sp,sp,96
 8fa:	8082                	ret

00000000000008fc <vsnprintf>:
    }
  }
}
int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
 8fc:	7159                	addi	sp,sp,-112
 8fe:	f486                	sd	ra,104(sp)
 900:	f0a2                	sd	s0,96(sp)
 902:	e0d2                	sd	s4,64(sp)
 904:	1880                	addi	s0,sp,112
  struct sprintbuf b;
  b.buf = buf;
 906:	f8a43823          	sd	a0,-112(s0)
  b.n   = n;
 90a:	f8b42c23          	sw	a1,-104(s0)
  b.i   = 0;

  if(n <= 0)
    return 0;
 90e:	4a01                	li	s4,0
  if(n <= 0)
 910:	2ab05263          	blez	a1,bb4 <vsnprintf+0x2b8>
 914:	e8ca                	sd	s2,80(sp)
 916:	e4ce                	sd	s3,72(sp)
 918:	f062                	sd	s8,32(sp)
 91a:	ec66                	sd	s9,24(sp)
 91c:	e86a                	sd	s10,16(sp)
 91e:	8d2a                	mv	s10,a0
 920:	89ae                	mv	s3,a1
 922:	8932                	mv	s2,a2
 924:	8cb6                	mv	s9,a3
  for(i = 0; fmt[i]; i++){
 926:	00064c03          	lbu	s8,0(a2)
 92a:	280c0b63          	beqz	s8,bc0 <vsnprintf+0x2c4>
 92e:	eca6                	sd	s1,88(sp)
 930:	fc56                	sd	s5,56(sp)
 932:	f85a                	sd	s6,48(sp)
 934:	f45e                	sd	s7,40(sp)
  b.i   = 0;
 936:	4a01                	li	s4,0
  for(i = 0; fmt[i]; i++){
 938:	4481                	li	s1,0
 93a:	4701                	li	a4,0
  state = 0;
 93c:	4b81                	li	s7,0
    } else if(state == '%'){
 93e:	02500a93          	li	s5,37
        sprint_putc(b, c0);
 942:	f9040b13          	addi	s6,s0,-112
 946:	a02d                	j	970 <vsnprintf+0x74>
 948:	f9442e23          	sw	s4,-100(s0)
 94c:	85e2                	mv	a1,s8
 94e:	855a                	mv	a0,s6
 950:	badff0ef          	jal	4fc <sprint_putc>
 954:	f9c42a03          	lw	s4,-100(s0)
 958:	a019                	j	95e <vsnprintf+0x62>
    } else if(state == '%'){
 95a:	035b8363          	beq	s7,s5,980 <vsnprintf+0x84>
  for(i = 0; fmt[i]; i++){
 95e:	0014879b          	addiw	a5,s1,1
 962:	84be                	mv	s1,a5
 964:	873e                	mv	a4,a5
 966:	97ca                	add	a5,a5,s2
 968:	0007cc03          	lbu	s8,0(a5)
 96c:	200c0763          	beqz	s8,b7a <vsnprintf+0x27e>
    c0 = fmt[i] & 0xff;
 970:	000c079b          	sext.w	a5,s8
    if(state == 0){
 974:	fe0b93e3          	bnez	s7,95a <vsnprintf+0x5e>
      if(c0 == '%'){
 978:	fd5798e3          	bne	a5,s5,948 <vsnprintf+0x4c>
        state = '%';
 97c:	8bbe                	mv	s7,a5
 97e:	b7c5                	j	95e <vsnprintf+0x62>
      if(c0) c1 = fmt[i+1] & 0xff;
 980:	00e906b3          	add	a3,s2,a4
 984:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
 988:	22060e63          	beqz	a2,bc4 <vsnprintf+0x2c8>
      if(c0 == 'd'){
 98c:	06400693          	li	a3,100
 990:	02d78763          	beq	a5,a3,9be <vsnprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
 994:	f9478693          	addi	a3,a5,-108
 998:	0016b693          	seqz	a3,a3
 99c:	f9c60593          	addi	a1,a2,-100
 9a0:	e99d                	bnez	a1,9d6 <vsnprintf+0xda>
 9a2:	ca95                	beqz	a3,9d6 <vsnprintf+0xda>
        printint(-1, va_arg(ap, uint64), 10, 1); i+=1;
 9a4:	008c8b93          	addi	s7,s9,8
 9a8:	4685                	li	a3,1
 9aa:	4629                	li	a2,10
 9ac:	000cb583          	ld	a1,0(s9)
 9b0:	557d                	li	a0,-1
 9b2:	b91ff0ef          	jal	542 <printint>
 9b6:	2485                	addiw	s1,s1,1
 9b8:	8cde                	mv	s9,s7
      state = 0;
 9ba:	4b81                	li	s7,0
 9bc:	b74d                	j	95e <vsnprintf+0x62>
        printint(-1, va_arg(ap, int), 10, 1);
 9be:	008c8b93          	addi	s7,s9,8
 9c2:	4685                	li	a3,1
 9c4:	4629                	li	a2,10
 9c6:	000ca583          	lw	a1,0(s9)
 9ca:	557d                	li	a0,-1
 9cc:	b77ff0ef          	jal	542 <printint>
 9d0:	8cde                	mv	s9,s7
      state = 0;
 9d2:	4b81                	li	s7,0
 9d4:	b769                	j	95e <vsnprintf+0x62>
      if(c1) c2 = fmt[i+2] & 0xff;
 9d6:	974a                	add	a4,a4,s2
 9d8:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 9dc:	f9460713          	addi	a4,a2,-108
 9e0:	00173713          	seqz	a4,a4
 9e4:	8f75                	and	a4,a4,a3
 9e6:	f9c58513          	addi	a0,a1,-100
 9ea:	1e051763          	bnez	a0,bd8 <vsnprintf+0x2dc>
 9ee:	1e070563          	beqz	a4,bd8 <vsnprintf+0x2dc>
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
 9f2:	008c8b93          	addi	s7,s9,8
 9f6:	4685                	li	a3,1
 9f8:	4629                	li	a2,10
 9fa:	000cb583          	ld	a1,0(s9)
 9fe:	557d                	li	a0,-1
 a00:	b43ff0ef          	jal	542 <printint>
 a04:	2489                	addiw	s1,s1,2
 a06:	8cde                	mv	s9,s7
      state = 0;
 a08:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
 a0a:	bf91                	j	95e <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint32), 10, 0);
 a0c:	008c8b93          	addi	s7,s9,8
 a10:	4681                	li	a3,0
 a12:	4629                	li	a2,10
 a14:	000ce583          	lwu	a1,0(s9)
 a18:	557d                	li	a0,-1
 a1a:	b29ff0ef          	jal	542 <printint>
 a1e:	8cde                	mv	s9,s7
      state = 0;
 a20:	4b81                	li	s7,0
 a22:	bf35                	j	95e <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 10, 0); i+=1;
 a24:	008c8b93          	addi	s7,s9,8
 a28:	4681                	li	a3,0
 a2a:	4629                	li	a2,10
 a2c:	000cb583          	ld	a1,0(s9)
 a30:	557d                	li	a0,-1
 a32:	b11ff0ef          	jal	542 <printint>
 a36:	2485                	addiw	s1,s1,1
 a38:	8cde                	mv	s9,s7
      state = 0;
 a3a:	4b81                	li	s7,0
 a3c:	b70d                	j	95e <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
 a3e:	008c8b93          	addi	s7,s9,8
 a42:	4681                	li	a3,0
 a44:	4629                	li	a2,10
 a46:	000cb583          	ld	a1,0(s9)
 a4a:	557d                	li	a0,-1
 a4c:	af7ff0ef          	jal	542 <printint>
 a50:	2489                	addiw	s1,s1,2
 a52:	8cde                	mv	s9,s7
      state = 0;
 a54:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
 a56:	b721                	j	95e <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint32), 16, 0);
 a58:	008c8b93          	addi	s7,s9,8
 a5c:	4681                	li	a3,0
 a5e:	4641                	li	a2,16
 a60:	000ce583          	lwu	a1,0(s9)
 a64:	557d                	li	a0,-1
 a66:	addff0ef          	jal	542 <printint>
 a6a:	8cde                	mv	s9,s7
      state = 0;
 a6c:	4b81                	li	s7,0
 a6e:	bdc5                	j	95e <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 16, 0); i+=1;
 a70:	008c8b93          	addi	s7,s9,8
 a74:	4681                	li	a3,0
 a76:	4641                	li	a2,16
 a78:	000cb583          	ld	a1,0(s9)
 a7c:	557d                	li	a0,-1
 a7e:	ac5ff0ef          	jal	542 <printint>
 a82:	2485                	addiw	s1,s1,1
 a84:	8cde                	mv	s9,s7
      state = 0;
 a86:	4b81                	li	s7,0
 a88:	bdd9                	j	95e <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
 a8a:	008c8b93          	addi	s7,s9,8
 a8e:	4681                	li	a3,0
 a90:	4641                	li	a2,16
 a92:	000cb583          	ld	a1,0(s9)
 a96:	557d                	li	a0,-1
 a98:	aabff0ef          	jal	542 <printint>
 a9c:	2489                	addiw	s1,s1,2
 a9e:	8cde                	mv	s9,s7
      state = 0;
 aa0:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
 aa2:	bd75                	j	95e <vsnprintf+0x62>
        uint64 x = va_arg(ap, uint64);
 aa4:	87e6                	mv	a5,s9
 aa6:	008c8713          	addi	a4,s9,8
 aaa:	8cba                	mv	s9,a4
 aac:	0007bb83          	ld	s7,0(a5)
        sprint_putc(b, '0');
 ab0:	f9442e23          	sw	s4,-100(s0)
 ab4:	f9040a13          	addi	s4,s0,-112
 ab8:	03000593          	li	a1,48
 abc:	8552                	mv	a0,s4
 abe:	a3fff0ef          	jal	4fc <sprint_putc>
        sprint_putc(b, 'x');
 ac2:	07800593          	li	a1,120
 ac6:	8552                	mv	a0,s4
 ac8:	a35ff0ef          	jal	4fc <sprint_putc>
 acc:	f9c42a03          	lw	s4,-100(s0)
 ad0:	4c41                	li	s8,16
          sprint_putc(b, digits[x >> (sizeof(uint64)*8 - 4)]);
 ad2:	03cbd793          	srli	a5,s7,0x3c
 ad6:	00000717          	auipc	a4,0x0
 ada:	47a70713          	addi	a4,a4,1146 # f50 <digits>
 ade:	97ba                	add	a5,a5,a4
 ae0:	f9442e23          	sw	s4,-100(s0)
 ae4:	0007c583          	lbu	a1,0(a5)
 ae8:	f9040513          	addi	a0,s0,-112
 aec:	a11ff0ef          	jal	4fc <sprint_putc>
 af0:	f9c42a03          	lw	s4,-100(s0)
        for(int j = 0; j < (sizeof(uint64)*2); j++, x <<= 4)
 af4:	0b92                	slli	s7,s7,0x4
 af6:	3c7d                	addiw	s8,s8,-1
 af8:	fc0c1de3          	bnez	s8,ad2 <vsnprintf+0x1d6>
      state = 0;
 afc:	4b81                	li	s7,0
 afe:	b585                	j	95e <vsnprintf+0x62>
        sprint_putc(b, va_arg(ap, uint32));
 b00:	008c8b93          	addi	s7,s9,8
 b04:	000cc583          	lbu	a1,0(s9)
 b08:	f9442e23          	sw	s4,-100(s0)
 b0c:	f9040513          	addi	a0,s0,-112
 b10:	9edff0ef          	jal	4fc <sprint_putc>
 b14:	f9c42a03          	lw	s4,-100(s0)
 b18:	8cde                	mv	s9,s7
      state = 0;
 b1a:	4b81                	li	s7,0
 b1c:	b589                	j	95e <vsnprintf+0x62>
        if((s = va_arg(ap, char*)) == 0)
 b1e:	87e6                	mv	a5,s9
 b20:	008c8713          	addi	a4,s9,8
 b24:	8cba                	mv	s9,a4
 b26:	0007bb83          	ld	s7,0(a5)
 b2a:	020b8463          	beqz	s7,b52 <vsnprintf+0x256>
        for(; *s; s++)
 b2e:	000bc583          	lbu	a1,0(s7)
 b32:	c1b1                	beqz	a1,b76 <vsnprintf+0x27a>
          sprint_putc(b, *s);
 b34:	f9040c13          	addi	s8,s0,-112
 b38:	f9442e23          	sw	s4,-100(s0)
 b3c:	8562                	mv	a0,s8
 b3e:	9bfff0ef          	jal	4fc <sprint_putc>
 b42:	f9c42a03          	lw	s4,-100(s0)
        for(; *s; s++)
 b46:	0b85                	addi	s7,s7,1
 b48:	000bc583          	lbu	a1,0(s7)
 b4c:	f5f5                	bnez	a1,b38 <vsnprintf+0x23c>
      state = 0;
 b4e:	4b81                	li	s7,0
 b50:	b539                	j	95e <vsnprintf+0x62>
          s = "(null)";
 b52:	00000b97          	auipc	s7,0x0
 b56:	3f6b8b93          	addi	s7,s7,1014 # f48 <malloc+0x246>
        for(; *s; s++)
 b5a:	02800593          	li	a1,40
 b5e:	bfd9                	j	b34 <vsnprintf+0x238>
        sprint_putc(b, '%');
 b60:	f9442e23          	sw	s4,-100(s0)
 b64:	85be                	mv	a1,a5
 b66:	f9040513          	addi	a0,s0,-112
 b6a:	993ff0ef          	jal	4fc <sprint_putc>
 b6e:	f9c42a03          	lw	s4,-100(s0)
      state = 0;
 b72:	4b81                	li	s7,0
 b74:	b3ed                	j	95e <vsnprintf+0x62>
 b76:	4b81                	li	s7,0
 b78:	b3dd                	j	95e <vsnprintf+0x62>

  bvprintf(&b, fmt, ap);

  // 末尾补 '\0'
  if(b.i < n)
 b7a:	033a4063          	blt	s4,s3,b9a <vsnprintf+0x29e>
    buf[b.i] = '\0';
  else
    buf[n-1] = '\0';
 b7e:	013d07b3          	add	a5,s10,s3
 b82:	fe078fa3          	sb	zero,-1(a5)
 b86:	64e6                	ld	s1,88(sp)
 b88:	6946                	ld	s2,80(sp)
 b8a:	69a6                	ld	s3,72(sp)
 b8c:	7ae2                	ld	s5,56(sp)
 b8e:	7b42                	ld	s6,48(sp)
 b90:	7ba2                	ld	s7,40(sp)
 b92:	7c02                	ld	s8,32(sp)
 b94:	6ce2                	ld	s9,24(sp)
 b96:	6d42                	ld	s10,16(sp)
 b98:	a831                	j	bb4 <vsnprintf+0x2b8>
 b9a:	64e6                	ld	s1,88(sp)
 b9c:	7ae2                	ld	s5,56(sp)
 b9e:	7b42                	ld	s6,48(sp)
 ba0:	7ba2                	ld	s7,40(sp)
    buf[b.i] = '\0';
 ba2:	014d07b3          	add	a5,s10,s4
 ba6:	00078023          	sb	zero,0(a5)
 baa:	6946                	ld	s2,80(sp)
 bac:	69a6                	ld	s3,72(sp)
 bae:	7c02                	ld	s8,32(sp)
 bb0:	6ce2                	ld	s9,24(sp)
 bb2:	6d42                	ld	s10,16(sp)

  return b.i;   // 返回理论写入长度（不含 '\0'）
}
 bb4:	8552                	mv	a0,s4
 bb6:	70a6                	ld	ra,104(sp)
 bb8:	7406                	ld	s0,96(sp)
 bba:	6a06                	ld	s4,64(sp)
 bbc:	6165                	addi	sp,sp,112
 bbe:	8082                	ret
  b.i   = 0;
 bc0:	4a01                	li	s4,0
 bc2:	b7c5                	j	ba2 <vsnprintf+0x2a6>
      if(c0 == 'd'){
 bc4:	06400713          	li	a4,100
 bc8:	dee78be3          	beq	a5,a4,9be <vsnprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
 bcc:	f9478693          	addi	a3,a5,-108
 bd0:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
 bd4:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 bd6:	4701                	li	a4,0
      } else if(c0 == 'u'){
 bd8:	07500513          	li	a0,117
 bdc:	e2a788e3          	beq	a5,a0,a0c <vsnprintf+0x110>
      } else if(c0 == 'l' && c1 == 'u'){
 be0:	f8b60513          	addi	a0,a2,-117
 be4:	e119                	bnez	a0,bea <vsnprintf+0x2ee>
 be6:	e2069fe3          	bnez	a3,a24 <vsnprintf+0x128>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 bea:	f8b58513          	addi	a0,a1,-117
 bee:	e119                	bnez	a0,bf4 <vsnprintf+0x2f8>
 bf0:	e40717e3          	bnez	a4,a3e <vsnprintf+0x142>
      } else if(c0 == 'x'){
 bf4:	07800513          	li	a0,120
 bf8:	e6a780e3          	beq	a5,a0,a58 <vsnprintf+0x15c>
      } else if(c0 == 'l' && c1 == 'x'){
 bfc:	f8860613          	addi	a2,a2,-120
 c00:	e219                	bnez	a2,c06 <vsnprintf+0x30a>
 c02:	e60697e3          	bnez	a3,a70 <vsnprintf+0x174>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 c06:	f8858593          	addi	a1,a1,-120
 c0a:	e199                	bnez	a1,c10 <vsnprintf+0x314>
 c0c:	e6071fe3          	bnez	a4,a8a <vsnprintf+0x18e>
      } else if(c0 == 'p'){
 c10:	07000713          	li	a4,112
 c14:	e8e788e3          	beq	a5,a4,aa4 <vsnprintf+0x1a8>
      } else if(c0 == 'c'){
 c18:	06300713          	li	a4,99
 c1c:	eee782e3          	beq	a5,a4,b00 <vsnprintf+0x204>
      } else if(c0 == 's'){
 c20:	07300713          	li	a4,115
 c24:	eee78de3          	beq	a5,a4,b1e <vsnprintf+0x222>
      } else if(c0 == '%'){
 c28:	02500713          	li	a4,37
 c2c:	f2e78ae3          	beq	a5,a4,b60 <vsnprintf+0x264>
        sprint_putc(b, '%');
 c30:	f9442e23          	sw	s4,-100(s0)
 c34:	f9040a13          	addi	s4,s0,-112
 c38:	02500593          	li	a1,37
 c3c:	8552                	mv	a0,s4
 c3e:	8bfff0ef          	jal	4fc <sprint_putc>
        sprint_putc(b, c0);
 c42:	85e2                	mv	a1,s8
 c44:	8552                	mv	a0,s4
 c46:	8b7ff0ef          	jal	4fc <sprint_putc>
 c4a:	f9c42a03          	lw	s4,-100(s0)
      state = 0;
 c4e:	4b81                	li	s7,0
 c50:	b339                	j	95e <vsnprintf+0x62>

0000000000000c52 <snprintf>:
int
snprintf(char *buf, int n, const char *fmt, ...)
{
 c52:	715d                	addi	sp,sp,-80
 c54:	ec06                	sd	ra,24(sp)
 c56:	e822                	sd	s0,16(sp)
 c58:	1000                	addi	s0,sp,32
 c5a:	e414                	sd	a3,8(s0)
 c5c:	e818                	sd	a4,16(s0)
 c5e:	ec1c                	sd	a5,24(s0)
 c60:	03043023          	sd	a6,32(s0)
 c64:	03143423          	sd	a7,40(s0)
  va_list ap;
  va_start(ap, fmt);
 c68:	00840693          	addi	a3,s0,8
 c6c:	fed43423          	sd	a3,-24(s0)
  int r = vsnprintf(buf, n, fmt, ap);
 c70:	c8dff0ef          	jal	8fc <vsnprintf>
  va_end(ap);
  return r;
}
 c74:	60e2                	ld	ra,24(sp)
 c76:	6442                	ld	s0,16(sp)
 c78:	6161                	addi	sp,sp,80
 c7a:	8082                	ret

0000000000000c7c <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 c7c:	1141                	addi	sp,sp,-16
 c7e:	e406                	sd	ra,8(sp)
 c80:	e022                	sd	s0,0(sp)
 c82:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 c84:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 c88:	00000797          	auipc	a5,0x0
 c8c:	3787b783          	ld	a5,888(a5) # 1000 <freep>
 c90:	a039                	j	c9e <free+0x22>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 c92:	6398                	ld	a4,0(a5)
 c94:	00e7e463          	bltu	a5,a4,c9c <free+0x20>
 c98:	00e6ea63          	bltu	a3,a4,cac <free+0x30>
{
 c9c:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 c9e:	fed7fae3          	bgeu	a5,a3,c92 <free+0x16>
 ca2:	6398                	ld	a4,0(a5)
 ca4:	00e6e463          	bltu	a3,a4,cac <free+0x30>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 ca8:	fee7eae3          	bltu	a5,a4,c9c <free+0x20>
      break;
  if(bp + bp->s.size == p->s.ptr){
 cac:	ff852583          	lw	a1,-8(a0)
 cb0:	6390                	ld	a2,0(a5)
 cb2:	02059813          	slli	a6,a1,0x20
 cb6:	01c85713          	srli	a4,a6,0x1c
 cba:	9736                	add	a4,a4,a3
 cbc:	02e60563          	beq	a2,a4,ce6 <free+0x6a>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
 cc0:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
 cc4:	4790                	lw	a2,8(a5)
 cc6:	02061593          	slli	a1,a2,0x20
 cca:	01c5d713          	srli	a4,a1,0x1c
 cce:	973e                	add	a4,a4,a5
 cd0:	02e68263          	beq	a3,a4,cf4 <free+0x78>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
 cd4:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 cd6:	00000717          	auipc	a4,0x0
 cda:	32f73523          	sd	a5,810(a4) # 1000 <freep>
}
 cde:	60a2                	ld	ra,8(sp)
 ce0:	6402                	ld	s0,0(sp)
 ce2:	0141                	addi	sp,sp,16
 ce4:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
 ce6:	4618                	lw	a4,8(a2)
 ce8:	9f2d                	addw	a4,a4,a1
 cea:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 cee:	6398                	ld	a4,0(a5)
 cf0:	6310                	ld	a2,0(a4)
 cf2:	b7f9                	j	cc0 <free+0x44>
    p->s.size += bp->s.size;
 cf4:	ff852703          	lw	a4,-8(a0)
 cf8:	9f31                	addw	a4,a4,a2
 cfa:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 cfc:	ff053683          	ld	a3,-16(a0)
 d00:	bfd1                	j	cd4 <free+0x58>

0000000000000d02 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 d02:	7139                	addi	sp,sp,-64
 d04:	fc06                	sd	ra,56(sp)
 d06:	f822                	sd	s0,48(sp)
 d08:	f04a                	sd	s2,32(sp)
 d0a:	ec4e                	sd	s3,24(sp)
 d0c:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 d0e:	02051993          	slli	s3,a0,0x20
 d12:	0209d993          	srli	s3,s3,0x20
 d16:	09bd                	addi	s3,s3,15
 d18:	0049d993          	srli	s3,s3,0x4
 d1c:	2985                	addiw	s3,s3,1
 d1e:	894e                	mv	s2,s3
  if((prevp = freep) == 0){
 d20:	00000517          	auipc	a0,0x0
 d24:	2e053503          	ld	a0,736(a0) # 1000 <freep>
 d28:	c905                	beqz	a0,d58 <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 d2a:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 d2c:	4798                	lw	a4,8(a5)
 d2e:	09377663          	bgeu	a4,s3,dba <malloc+0xb8>
 d32:	f426                	sd	s1,40(sp)
 d34:	e852                	sd	s4,16(sp)
 d36:	e456                	sd	s5,8(sp)
 d38:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 d3a:	8a4e                	mv	s4,s3
 d3c:	6705                	lui	a4,0x1
 d3e:	00e9f363          	bgeu	s3,a4,d44 <malloc+0x42>
 d42:	6a05                	lui	s4,0x1
 d44:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 d48:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 d4c:	00000497          	auipc	s1,0x0
 d50:	2b448493          	addi	s1,s1,692 # 1000 <freep>
  if(p == SBRK_ERROR)
 d54:	5afd                	li	s5,-1
 d56:	a83d                	j	d94 <malloc+0x92>
 d58:	f426                	sd	s1,40(sp)
 d5a:	e852                	sd	s4,16(sp)
 d5c:	e456                	sd	s5,8(sp)
 d5e:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 d60:	00000797          	auipc	a5,0x0
 d64:	2b078793          	addi	a5,a5,688 # 1010 <argv>
 d68:	00000717          	auipc	a4,0x0
 d6c:	28f73c23          	sd	a5,664(a4) # 1000 <freep>
 d70:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 d72:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
 d76:	b7d1                	j	d3a <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
 d78:	6398                	ld	a4,0(a5)
 d7a:	e118                	sd	a4,0(a0)
 d7c:	a899                	j	dd2 <malloc+0xd0>
  hp->s.size = nu;
 d7e:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 d82:	0541                	addi	a0,a0,16
 d84:	ef9ff0ef          	jal	c7c <free>
  return freep;
 d88:	6088                	ld	a0,0(s1)
      if((p = morecore(nunits)) == 0)
 d8a:	c125                	beqz	a0,dea <malloc+0xe8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 d8c:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 d8e:	4798                	lw	a4,8(a5)
 d90:	03277163          	bgeu	a4,s2,db2 <malloc+0xb0>
    if(p == freep)
 d94:	6098                	ld	a4,0(s1)
 d96:	853e                	mv	a0,a5
 d98:	fef71ae3          	bne	a4,a5,d8c <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
 d9c:	8552                	mv	a0,s4
 d9e:	e72ff0ef          	jal	410 <sbrk>
  if(p == SBRK_ERROR)
 da2:	fd551ee3          	bne	a0,s5,d7e <malloc+0x7c>
        return 0;
 da6:	4501                	li	a0,0
 da8:	74a2                	ld	s1,40(sp)
 daa:	6a42                	ld	s4,16(sp)
 dac:	6aa2                	ld	s5,8(sp)
 dae:	6b02                	ld	s6,0(sp)
 db0:	a03d                	j	dde <malloc+0xdc>
 db2:	74a2                	ld	s1,40(sp)
 db4:	6a42                	ld	s4,16(sp)
 db6:	6aa2                	ld	s5,8(sp)
 db8:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 dba:	fae90fe3          	beq	s2,a4,d78 <malloc+0x76>
        p->s.size -= nunits;
 dbe:	4137073b          	subw	a4,a4,s3
 dc2:	c798                	sw	a4,8(a5)
        p += p->s.size;
 dc4:	02071693          	slli	a3,a4,0x20
 dc8:	01c6d713          	srli	a4,a3,0x1c
 dcc:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 dce:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 dd2:	00000717          	auipc	a4,0x0
 dd6:	22a73723          	sd	a0,558(a4) # 1000 <freep>
      return (void*)(p + 1);
 dda:	01078513          	addi	a0,a5,16
  }
}
 dde:	70e2                	ld	ra,56(sp)
 de0:	7442                	ld	s0,48(sp)
 de2:	7902                	ld	s2,32(sp)
 de4:	69e2                	ld	s3,24(sp)
 de6:	6121                	addi	sp,sp,64
 de8:	8082                	ret
 dea:	74a2                	ld	s1,40(sp)
 dec:	6a42                	ld	s4,16(sp)
 dee:	6aa2                	ld	s5,8(sp)
 df0:	6b02                	ld	s6,0(sp)
 df2:	b7f5                	j	dde <malloc+0xdc>
