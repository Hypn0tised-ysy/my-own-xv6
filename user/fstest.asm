
user/_fstest:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <test_filesystem_integrity>:

#include "stddef.h"

char *argv[] = {};

void test_filesystem_integrity(void) {
       0:	7119                	addi	sp,sp,-128
       2:	fc86                	sd	ra,120(sp)
       4:	f8a2                	sd	s0,112(sp)
       6:	f4a6                	sd	s1,104(sp)
       8:	f0ca                	sd	s2,96(sp)
       a:	ecce                	sd	s3,88(sp)
       c:	0100                	addi	s0,sp,128
  printf("testing filesystem integrity...\n");
       e:	00001517          	auipc	a0,0x1
      12:	01250513          	addi	a0,a0,18 # 1020 <malloc+0xf6>
      16:	2dd000ef          	jal	af2 <printf>

  int fd = open("testfile", O_CREATE | O_RDWR);
      1a:	20200593          	li	a1,514
      1e:	00001517          	auipc	a0,0x1
      22:	02a50513          	addi	a0,a0,42 # 1048 <malloc+0x11e>
      26:	686000ef          	jal	6ac <open>
      2a:	84aa                	mv	s1,a0
  if (fd < 0) {
      2c:	0a054263          	bltz	a0,d0 <test_filesystem_integrity+0xd0>
    printf("fd < 0 \n");
  }

  char buffer[] = "filesystem,!?!?";
      30:	00001797          	auipc	a5,0x1
      34:	09878793          	addi	a5,a5,152 # 10c8 <malloc+0x19e>
      38:	6398                	ld	a4,0(a5)
      3a:	fce43023          	sd	a4,-64(s0)
      3e:	679c                	ld	a5,8(a5)
      40:	fcf43423          	sd	a5,-56(s0)
  int bytes = write(fd, buffer, strlen(buffer));
      44:	fc040913          	addi	s2,s0,-64
      48:	854a                	mv	a0,s2
      4a:	3cc000ef          	jal	416 <strlen>
      4e:	862a                	mv	a2,a0
      50:	85ca                	mv	a1,s2
      52:	8526                	mv	a0,s1
      54:	638000ef          	jal	68c <write>
      58:	89aa                	mv	s3,a0
  if (bytes != strlen(buffer)) {
      5a:	854a                	mv	a0,s2
      5c:	3ba000ef          	jal	416 <strlen>
      60:	07351f63          	bne	a0,s3,de <test_filesystem_integrity+0xde>
    printf("bytes != strlen of buffer\n");
  }
  close(fd);
      64:	8526                	mv	a0,s1
      66:	62e000ef          	jal	694 <close>

  fd = open("testfile", O_RDONLY);
      6a:	4581                	li	a1,0
      6c:	00001517          	auipc	a0,0x1
      70:	fdc50513          	addi	a0,a0,-36 # 1048 <malloc+0x11e>
      74:	638000ef          	jal	6ac <open>
      78:	84aa                	mv	s1,a0
  if (fd < 0) {
      7a:	06054963          	bltz	a0,ec <test_filesystem_integrity+0xec>
    printf("fd < 0 \n");
  }

  char read_buffer[64];
  bytes = read(fd, read_buffer, sizeof(read_buffer));
      7e:	f8040913          	addi	s2,s0,-128
      82:	04000613          	li	a2,64
      86:	85ca                	mv	a1,s2
      88:	8526                	mv	a0,s1
      8a:	5fa000ef          	jal	684 <read>
  read_buffer[bytes] = '\0';
      8e:	fe050793          	addi	a5,a0,-32
      92:	ff040713          	addi	a4,s0,-16
      96:	00e78533          	add	a0,a5,a4
      9a:	fa050823          	sb	zero,-80(a0)

  if (strcmp(buffer, read_buffer) != 0) {
      9e:	85ca                	mv	a1,s2
      a0:	fc040513          	addi	a0,s0,-64
      a4:	342000ef          	jal	3e6 <strcmp>
      a8:	e929                	bnez	a0,fa <test_filesystem_integrity+0xfa>
    printf("buffer != read buffer\n");
  }

  unlink("testfile");
      aa:	00001517          	auipc	a0,0x1
      ae:	f9e50513          	addi	a0,a0,-98 # 1048 <malloc+0x11e>
      b2:	60a000ef          	jal	6bc <unlink>

  printf("filesyetem integrity test passed!\n");
      b6:	00001517          	auipc	a0,0x1
      ba:	fea50513          	addi	a0,a0,-22 # 10a0 <malloc+0x176>
      be:	235000ef          	jal	af2 <printf>
}
      c2:	70e6                	ld	ra,120(sp)
      c4:	7446                	ld	s0,112(sp)
      c6:	74a6                	ld	s1,104(sp)
      c8:	7906                	ld	s2,96(sp)
      ca:	69e6                	ld	s3,88(sp)
      cc:	6109                	addi	sp,sp,128
      ce:	8082                	ret
    printf("fd < 0 \n");
      d0:	00001517          	auipc	a0,0x1
      d4:	f8850513          	addi	a0,a0,-120 # 1058 <malloc+0x12e>
      d8:	21b000ef          	jal	af2 <printf>
      dc:	bf91                	j	30 <test_filesystem_integrity+0x30>
    printf("bytes != strlen of buffer\n");
      de:	00001517          	auipc	a0,0x1
      e2:	f8a50513          	addi	a0,a0,-118 # 1068 <malloc+0x13e>
      e6:	20d000ef          	jal	af2 <printf>
      ea:	bfad                	j	64 <test_filesystem_integrity+0x64>
    printf("fd < 0 \n");
      ec:	00001517          	auipc	a0,0x1
      f0:	f6c50513          	addi	a0,a0,-148 # 1058 <malloc+0x12e>
      f4:	1ff000ef          	jal	af2 <printf>
      f8:	b759                	j	7e <test_filesystem_integrity+0x7e>
    printf("buffer != read buffer\n");
      fa:	00001517          	auipc	a0,0x1
      fe:	f8e50513          	addi	a0,a0,-114 # 1088 <malloc+0x15e>
     102:	1f1000ef          	jal	af2 <printf>
     106:	b755                	j	aa <test_filesystem_integrity+0xaa>

0000000000000108 <test_concurrent_access>:

void test_concurrent_access(void) {
     108:	711d                	addi	sp,sp,-96
     10a:	ec86                	sd	ra,88(sp)
     10c:	e8a2                	sd	s0,80(sp)
     10e:	e4a6                	sd	s1,72(sp)
     110:	e0ca                	sd	s2,64(sp)
     112:	1080                	addi	s0,sp,96
  printf("testing concurrent file access...\n");
     114:	00001517          	auipc	a0,0x1
     118:	fc450513          	addi	a0,a0,-60 # 10d8 <malloc+0x1ae>
     11c:	1d7000ef          	jal	af2 <printf>

  for (int i = 0; i < 4; i++) {
     120:	4481                	li	s1,0
     122:	4911                	li	s2,4
    if (fork() == 0) {
     124:	540000ef          	jal	664 <fork>
     128:	c515                	beqz	a0,154 <test_concurrent_access+0x4c>
  for (int i = 0; i < 4; i++) {
     12a:	2485                	addiw	s1,s1,1
     12c:	ff249ce3          	bne	s1,s2,124 <test_concurrent_access+0x1c>
     130:	4491                	li	s1,4
      }
      exit(0);
    }
  }
  for (int i = 0; i < 4; i++) {
    wait(NULL);
     132:	4501                	li	a0,0
     134:	540000ef          	jal	674 <wait>
  for (int i = 0; i < 4; i++) {
     138:	34fd                	addiw	s1,s1,-1
     13a:	fce5                	bnez	s1,132 <test_concurrent_access+0x2a>
  }

  printf("concurrent access test completed\n");
     13c:	00001517          	auipc	a0,0x1
     140:	fcc50513          	addi	a0,a0,-52 # 1108 <malloc+0x1de>
     144:	1af000ef          	jal	af2 <printf>
}
     148:	60e6                	ld	ra,88(sp)
     14a:	6446                	ld	s0,80(sp)
     14c:	64a6                	ld	s1,72(sp)
     14e:	6906                	ld	s2,64(sp)
     150:	6125                	addi	sp,sp,96
     152:	8082                	ret
     154:	fc4e                	sd	s3,56(sp)
      snprintf(filename, sizeof(filename), "test_%d", i);
     156:	86a6                	mv	a3,s1
     158:	00001617          	auipc	a2,0x1
     15c:	fa860613          	addi	a2,a2,-88 # 1100 <malloc+0x1d6>
     160:	02000593          	li	a1,32
     164:	fb040513          	addi	a0,s0,-80
     168:	513000ef          	jal	e7a <snprintf>
      for (int j = 0; j < 100; j++) {
     16c:	fa042623          	sw	zero,-84(s0)
        int fd = open(filename, O_CREATE | O_RDWR);
     170:	fb040913          	addi	s2,s0,-80
          write(fd, &j, sizeof(j));
     174:	fac40493          	addi	s1,s0,-84
     178:	a811                	j	18c <test_concurrent_access+0x84>
      for (int j = 0; j < 100; j++) {
     17a:	fac42783          	lw	a5,-84(s0)
     17e:	2785                	addiw	a5,a5,1
     180:	faf42623          	sw	a5,-84(s0)
     184:	06300713          	li	a4,99
     188:	02f74563          	blt	a4,a5,1b2 <test_concurrent_access+0xaa>
        int fd = open(filename, O_CREATE | O_RDWR);
     18c:	20200593          	li	a1,514
     190:	854a                	mv	a0,s2
     192:	51a000ef          	jal	6ac <open>
        if (fd >= 0) {
     196:	89aa                	mv	s3,a0
     198:	fe0541e3          	bltz	a0,17a <test_concurrent_access+0x72>
          write(fd, &j, sizeof(j));
     19c:	4611                	li	a2,4
     19e:	85a6                	mv	a1,s1
     1a0:	4ec000ef          	jal	68c <write>
          close(fd);
     1a4:	854e                	mv	a0,s3
     1a6:	4ee000ef          	jal	694 <close>
          unlink(filename);
     1aa:	854a                	mv	a0,s2
     1ac:	510000ef          	jal	6bc <unlink>
     1b0:	b7e9                	j	17a <test_concurrent_access+0x72>
      exit(0);
     1b2:	4501                	li	a0,0
     1b4:	4b8000ef          	jal	66c <exit>

00000000000001b8 <test_filesystem_performance>:

void test_filesystem_performance(void) {
     1b8:	7119                	addi	sp,sp,-128
     1ba:	fc86                	sd	ra,120(sp)
     1bc:	f8a2                	sd	s0,112(sp)
     1be:	f4a6                	sd	s1,104(sp)
     1c0:	f0ca                	sd	s2,96(sp)
     1c2:	ecce                	sd	s3,88(sp)
     1c4:	e8d2                	sd	s4,80(sp)
     1c6:	e4d6                	sd	s5,72(sp)
     1c8:	e0da                	sd	s6,64(sp)
     1ca:	fc5e                	sd	s7,56(sp)
     1cc:	f862                	sd	s8,48(sp)
     1ce:	f466                	sd	s9,40(sp)
     1d0:	f06a                	sd	s10,32(sp)
     1d2:	0100                	addi	s0,sp,128
     1d4:	80010113          	addi	sp,sp,-2048
     1d8:	80010113          	addi	sp,sp,-2048
  printf("Testing filesystem performance…\n");
     1dc:	00001517          	auipc	a0,0x1
     1e0:	f5450513          	addi	a0,a0,-172 # 1130 <malloc+0x206>
     1e4:	10f000ef          	jal	af2 <printf>
  uint64 start_time = get_time();
     1e8:	52c000ef          	jal	714 <get_time>
     1ec:	8d2a                	mv	s10,a0

  // 大量小文件测试 5
  for (int i = 0; i < 1000; i++) {
     1ee:	4481                	li	s1,0
    char filename[32];
    snprintf(filename, sizeof(filename), "small_%d", i);
     1f0:	77fd                	lui	a5,0xfffff
     1f2:	f8078793          	addi	a5,a5,-128 # ffffffffffffef80 <argv+0xffffffffffffcf70>
     1f6:	00f409b3          	add	s3,s0,a5
     1fa:	00001c97          	auipc	s9,0x1
     1fe:	f5ec8c93          	addi	s9,s9,-162 # 1158 <malloc+0x22e>
     202:	02000c13          	li	s8,32
    int fd = open(filename, O_CREATE | O_RDWR);
     206:	20200b93          	li	s7,514
    write(fd, "test", 4);
     20a:	4b11                	li	s6,4
     20c:	00001a97          	auipc	s5,0x1
     210:	f5ca8a93          	addi	s5,s5,-164 # 1168 <malloc+0x23e>
  for (int i = 0; i < 1000; i++) {
     214:	3e800a13          	li	s4,1000
    snprintf(filename, sizeof(filename), "small_%d", i);
     218:	86a6                	mv	a3,s1
     21a:	8666                	mv	a2,s9
     21c:	85e2                	mv	a1,s8
     21e:	854e                	mv	a0,s3
     220:	45b000ef          	jal	e7a <snprintf>
    int fd = open(filename, O_CREATE | O_RDWR);
     224:	85de                	mv	a1,s7
     226:	854e                	mv	a0,s3
     228:	484000ef          	jal	6ac <open>
     22c:	892a                	mv	s2,a0
    write(fd, "test", 4);
     22e:	865a                	mv	a2,s6
     230:	85d6                	mv	a1,s5
     232:	45a000ef          	jal	68c <write>
    close(fd);
     236:	854a                	mv	a0,s2
     238:	45c000ef          	jal	694 <close>
  for (int i = 0; i < 1000; i++) {
     23c:	2485                	addiw	s1,s1,1
     23e:	fd449de3          	bne	s1,s4,218 <test_filesystem_performance+0x60>
  }
  uint64 small_files_time = get_time() - start_time;
     242:	4d2000ef          	jal	714 <get_time>
     246:	41a50ab3          	sub	s5,a0,s10

  // 大文件测试
  start_time = get_time();
     24a:	4ca000ef          	jal	714 <get_time>
     24e:	8b2a                	mv	s6,a0
  int fd = open("large_file", O_CREATE | O_RDWR);
     250:	20200593          	li	a1,514
     254:	00001517          	auipc	a0,0x1
     258:	f1c50513          	addi	a0,a0,-228 # 1170 <malloc+0x246>
     25c:	450000ef          	jal	6ac <open>
     260:	892a                	mv	s2,a0
     262:	40000493          	li	s1,1024
  char large_buffer[4096];
  for (int i = 0; i < 1024; i++) { // 4MB文件
    write(fd, large_buffer, sizeof(large_buffer));
     266:	80040993          	addi	s3,s0,-2048
     26a:	fa098993          	addi	s3,s3,-96
     26e:	80098993          	addi	s3,s3,-2048
     272:	6a05                	lui	s4,0x1
     274:	8652                	mv	a2,s4
     276:	85ce                	mv	a1,s3
     278:	854a                	mv	a0,s2
     27a:	412000ef          	jal	68c <write>
  for (int i = 0; i < 1024; i++) { // 4MB文件
     27e:	34fd                	addiw	s1,s1,-1
     280:	f8f5                	bnez	s1,274 <test_filesystem_performance+0xbc>
  }
  close(fd);
     282:	854a                	mv	a0,s2
     284:	410000ef          	jal	694 <close>
  uint64 large_file_time = get_time() - start_time;
     288:	48c000ef          	jal	714 <get_time>
     28c:	41650b33          	sub	s6,a0,s6
  printf("Small files (1000x4B): %lu cycles\n", small_files_time);
     290:	85d6                	mv	a1,s5
     292:	00001517          	auipc	a0,0x1
     296:	eee50513          	addi	a0,a0,-274 # 1180 <malloc+0x256>
     29a:	059000ef          	jal	af2 <printf>
  printf("Large file (1x4MB): %lu cycles\n", large_file_time);
     29e:	85da                	mv	a1,s6
     2a0:	00001517          	auipc	a0,0x1
     2a4:	f0850513          	addi	a0,a0,-248 # 11a8 <malloc+0x27e>
     2a8:	04b000ef          	jal	af2 <printf>

  // 清理测试文件
  for (int i = 0; i < 1000; i++) {
    char filename[32];
    snprintf(filename, sizeof(filename), "small_%d", i);
     2ac:	77fd                	lui	a5,0xfffff
     2ae:	f8078793          	addi	a5,a5,-128 # ffffffffffffef80 <argv+0xffffffffffffcf70>
     2b2:	00f40933          	add	s2,s0,a5
     2b6:	00001a97          	auipc	s5,0x1
     2ba:	ea2a8a93          	addi	s5,s5,-350 # 1158 <malloc+0x22e>
     2be:	02000a13          	li	s4,32
  for (int i = 0; i < 1000; i++) {
     2c2:	3e800993          	li	s3,1000
    snprintf(filename, sizeof(filename), "small_%d", i);
     2c6:	86a6                	mv	a3,s1
     2c8:	8656                	mv	a2,s5
     2ca:	85d2                	mv	a1,s4
     2cc:	854a                	mv	a0,s2
     2ce:	3ad000ef          	jal	e7a <snprintf>
    unlink(filename);
     2d2:	854a                	mv	a0,s2
     2d4:	3e8000ef          	jal	6bc <unlink>
  for (int i = 0; i < 1000; i++) {
     2d8:	2485                	addiw	s1,s1,1
     2da:	ff3496e3          	bne	s1,s3,2c6 <test_filesystem_performance+0x10e>
  }
  unlink("large_file");
     2de:	00001517          	auipc	a0,0x1
     2e2:	e9250513          	addi	a0,a0,-366 # 1170 <malloc+0x246>
     2e6:	3d6000ef          	jal	6bc <unlink>
}
     2ea:	6285                	lui	t0,0x1
     2ec:	9116                	add	sp,sp,t0
     2ee:	70e6                	ld	ra,120(sp)
     2f0:	7446                	ld	s0,112(sp)
     2f2:	74a6                	ld	s1,104(sp)
     2f4:	7906                	ld	s2,96(sp)
     2f6:	69e6                	ld	s3,88(sp)
     2f8:	6a46                	ld	s4,80(sp)
     2fa:	6aa6                	ld	s5,72(sp)
     2fc:	6b06                	ld	s6,64(sp)
     2fe:	7be2                	ld	s7,56(sp)
     300:	7c42                	ld	s8,48(sp)
     302:	7ca2                	ld	s9,40(sp)
     304:	7d02                	ld	s10,32(sp)
     306:	6109                	addi	sp,sp,128
     308:	8082                	ret

000000000000030a <test_log_recover>:

void   test_log_recover()
{
     30a:	1101                	addi	sp,sp,-32
     30c:	ec06                	sd	ra,24(sp)
     30e:	e822                	sd	s0,16(sp)
     310:	1000                	addi	s0,sp,32
printf("fstest: start\n");
     312:	00001517          	auipc	a0,0x1
     316:	eb650513          	addi	a0,a0,-330 # 11c8 <malloc+0x29e>
     31a:	7d8000ef          	jal	af2 <printf>

  // 选择一个崩溃点
  int point = 3;   // 举例：写完 header 后崩溃
  crashlog(1, point);
     31e:	458d                	li	a1,3
     320:	4505                	li	a0,1
     322:	3fa000ef          	jal	71c <crashlog>
  printf("fstest: will crash in commit at point %d\n", point);
     326:	458d                	li	a1,3
     328:	00001517          	auipc	a0,0x1
     32c:	eb050513          	addi	a0,a0,-336 # 11d8 <malloc+0x2ae>
     330:	7c2000ef          	jal	af2 <printf>

  int fd = open("foo", O_CREATE | O_WRONLY);
     334:	20100593          	li	a1,513
     338:	00001517          	auipc	a0,0x1
     33c:	ed050513          	addi	a0,a0,-304 # 1208 <malloc+0x2de>
     340:	36c000ef          	jal	6ac <open>
  if (fd < 0) {
     344:	02054763          	bltz	a0,372 <test_log_recover+0x68>
     348:	e426                	sd	s1,8(sp)
     34a:	84aa                	mv	s1,a0
    printf("fstest: open foo failed\n");
    exit(1);
  }

  // 写一点数据，触发 log / commit
  if (write(fd, "hello xv6\n", 10) != 10) {
     34c:	4629                	li	a2,10
     34e:	00001597          	auipc	a1,0x1
     352:	ee258593          	addi	a1,a1,-286 # 1230 <malloc+0x306>
     356:	336000ef          	jal	68c <write>
     35a:	47a9                	li	a5,10
     35c:	02f50563          	beq	a0,a5,386 <test_log_recover+0x7c>
    printf("fstest: write failed\n");
     360:	00001517          	auipc	a0,0x1
     364:	ee050513          	addi	a0,a0,-288 # 1240 <malloc+0x316>
     368:	78a000ef          	jal	af2 <printf>
    exit(1);
     36c:	4505                	li	a0,1
     36e:	2fe000ef          	jal	66c <exit>
     372:	e426                	sd	s1,8(sp)
    printf("fstest: open foo failed\n");
     374:	00001517          	auipc	a0,0x1
     378:	e9c50513          	addi	a0,a0,-356 # 1210 <malloc+0x2e6>
     37c:	776000ef          	jal	af2 <printf>
    exit(1);
     380:	4505                	li	a0,1
     382:	2ea000ef          	jal	66c <exit>
  }
  close(fd);
     386:	8526                	mv	a0,s1
     388:	30c000ef          	jal	694 <close>

  // 这里某一次 end_op() → commit() → 走到你设置的崩溃点 panic
  printf("fstest: if you see this, commit didn't crash as expected\n");
     38c:	00001517          	auipc	a0,0x1
     390:	ecc50513          	addi	a0,a0,-308 # 1258 <malloc+0x32e>
     394:	75e000ef          	jal	af2 <printf>

  exit(0);
     398:	4501                	li	a0,0
     39a:	2d2000ef          	jal	66c <exit>

000000000000039e <main>:
}

int main(void) {
     39e:	1141                	addi	sp,sp,-16
     3a0:	e406                	sd	ra,8(sp)
     3a2:	e022                	sd	s0,0(sp)
     3a4:	0800                	addi	s0,sp,16
  printf("\n!!!start executing file system test!!!\n\n");
     3a6:	00001517          	auipc	a0,0x1
     3aa:	ef250513          	addi	a0,a0,-270 # 1298 <malloc+0x36e>
     3ae:	744000ef          	jal	af2 <printf>

  test_log_recover();
     3b2:	f59ff0ef          	jal	30a <test_log_recover>

00000000000003b6 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
     3b6:	1141                	addi	sp,sp,-16
     3b8:	e406                	sd	ra,8(sp)
     3ba:	e022                	sd	s0,0(sp)
     3bc:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
     3be:	fe1ff0ef          	jal	39e <main>
  exit(r);
     3c2:	2aa000ef          	jal	66c <exit>

00000000000003c6 <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
     3c6:	1141                	addi	sp,sp,-16
     3c8:	e406                	sd	ra,8(sp)
     3ca:	e022                	sd	s0,0(sp)
     3cc:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
     3ce:	87aa                	mv	a5,a0
     3d0:	0585                	addi	a1,a1,1
     3d2:	0785                	addi	a5,a5,1
     3d4:	fff5c703          	lbu	a4,-1(a1)
     3d8:	fee78fa3          	sb	a4,-1(a5)
     3dc:	fb75                	bnez	a4,3d0 <strcpy+0xa>
    ;
  return os;
}
     3de:	60a2                	ld	ra,8(sp)
     3e0:	6402                	ld	s0,0(sp)
     3e2:	0141                	addi	sp,sp,16
     3e4:	8082                	ret

00000000000003e6 <strcmp>:

int
strcmp(const char *p, const char *q)
{
     3e6:	1141                	addi	sp,sp,-16
     3e8:	e406                	sd	ra,8(sp)
     3ea:	e022                	sd	s0,0(sp)
     3ec:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
     3ee:	00054783          	lbu	a5,0(a0)
     3f2:	cb91                	beqz	a5,406 <strcmp+0x20>
     3f4:	0005c703          	lbu	a4,0(a1)
     3f8:	00f71763          	bne	a4,a5,406 <strcmp+0x20>
    p++, q++;
     3fc:	0505                	addi	a0,a0,1
     3fe:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
     400:	00054783          	lbu	a5,0(a0)
     404:	fbe5                	bnez	a5,3f4 <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
     406:	0005c503          	lbu	a0,0(a1)
}
     40a:	40a7853b          	subw	a0,a5,a0
     40e:	60a2                	ld	ra,8(sp)
     410:	6402                	ld	s0,0(sp)
     412:	0141                	addi	sp,sp,16
     414:	8082                	ret

0000000000000416 <strlen>:

uint
strlen(const char *s)
{
     416:	1141                	addi	sp,sp,-16
     418:	e406                	sd	ra,8(sp)
     41a:	e022                	sd	s0,0(sp)
     41c:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
     41e:	00054783          	lbu	a5,0(a0)
     422:	cf91                	beqz	a5,43e <strlen+0x28>
     424:	00150793          	addi	a5,a0,1
     428:	86be                	mv	a3,a5
     42a:	0785                	addi	a5,a5,1
     42c:	fff7c703          	lbu	a4,-1(a5)
     430:	ff65                	bnez	a4,428 <strlen+0x12>
     432:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
     436:	60a2                	ld	ra,8(sp)
     438:	6402                	ld	s0,0(sp)
     43a:	0141                	addi	sp,sp,16
     43c:	8082                	ret
  for(n = 0; s[n]; n++)
     43e:	4501                	li	a0,0
     440:	bfdd                	j	436 <strlen+0x20>

0000000000000442 <memset>:

void*
memset(void *dst, int c, uint n)
{
     442:	1141                	addi	sp,sp,-16
     444:	e406                	sd	ra,8(sp)
     446:	e022                	sd	s0,0(sp)
     448:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
     44a:	ca19                	beqz	a2,460 <memset+0x1e>
     44c:	87aa                	mv	a5,a0
     44e:	1602                	slli	a2,a2,0x20
     450:	9201                	srli	a2,a2,0x20
     452:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
     456:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
     45a:	0785                	addi	a5,a5,1
     45c:	fee79de3          	bne	a5,a4,456 <memset+0x14>
  }
  return dst;
}
     460:	60a2                	ld	ra,8(sp)
     462:	6402                	ld	s0,0(sp)
     464:	0141                	addi	sp,sp,16
     466:	8082                	ret

0000000000000468 <strchr>:

char*
strchr(const char *s, char c)
{
     468:	1141                	addi	sp,sp,-16
     46a:	e406                	sd	ra,8(sp)
     46c:	e022                	sd	s0,0(sp)
     46e:	0800                	addi	s0,sp,16
  for(; *s; s++)
     470:	00054783          	lbu	a5,0(a0)
     474:	cf81                	beqz	a5,48c <strchr+0x24>
    if(*s == c)
     476:	00f58763          	beq	a1,a5,484 <strchr+0x1c>
  for(; *s; s++)
     47a:	0505                	addi	a0,a0,1
     47c:	00054783          	lbu	a5,0(a0)
     480:	fbfd                	bnez	a5,476 <strchr+0xe>
      return (char*)s;
  return 0;
     482:	4501                	li	a0,0
}
     484:	60a2                	ld	ra,8(sp)
     486:	6402                	ld	s0,0(sp)
     488:	0141                	addi	sp,sp,16
     48a:	8082                	ret
  return 0;
     48c:	4501                	li	a0,0
     48e:	bfdd                	j	484 <strchr+0x1c>

0000000000000490 <gets>:

char*
gets(char *buf, int max)
{
     490:	711d                	addi	sp,sp,-96
     492:	ec86                	sd	ra,88(sp)
     494:	e8a2                	sd	s0,80(sp)
     496:	e4a6                	sd	s1,72(sp)
     498:	e0ca                	sd	s2,64(sp)
     49a:	fc4e                	sd	s3,56(sp)
     49c:	f852                	sd	s4,48(sp)
     49e:	f456                	sd	s5,40(sp)
     4a0:	f05a                	sd	s6,32(sp)
     4a2:	ec5e                	sd	s7,24(sp)
     4a4:	e862                	sd	s8,16(sp)
     4a6:	1080                	addi	s0,sp,96
     4a8:	8baa                	mv	s7,a0
     4aa:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
     4ac:	892a                	mv	s2,a0
     4ae:	4481                	li	s1,0
    cc = read(0, &c, 1);
     4b0:	faf40b13          	addi	s6,s0,-81
     4b4:	4a85                	li	s5,1
  for(i=0; i+1 < max; ){
     4b6:	8c26                	mv	s8,s1
     4b8:	0014899b          	addiw	s3,s1,1
     4bc:	84ce                	mv	s1,s3
     4be:	0349d463          	bge	s3,s4,4e6 <gets+0x56>
    cc = read(0, &c, 1);
     4c2:	8656                	mv	a2,s5
     4c4:	85da                	mv	a1,s6
     4c6:	4501                	li	a0,0
     4c8:	1bc000ef          	jal	684 <read>
    if(cc < 1)
     4cc:	00a05d63          	blez	a0,4e6 <gets+0x56>
      break;
    buf[i++] = c;
     4d0:	faf44783          	lbu	a5,-81(s0)
     4d4:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
     4d8:	0905                	addi	s2,s2,1
     4da:	ff678713          	addi	a4,a5,-10
     4de:	c319                	beqz	a4,4e4 <gets+0x54>
     4e0:	17cd                	addi	a5,a5,-13
     4e2:	fbf1                	bnez	a5,4b6 <gets+0x26>
    buf[i++] = c;
     4e4:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
     4e6:	9c5e                	add	s8,s8,s7
     4e8:	000c0023          	sb	zero,0(s8)
  return buf;
}
     4ec:	855e                	mv	a0,s7
     4ee:	60e6                	ld	ra,88(sp)
     4f0:	6446                	ld	s0,80(sp)
     4f2:	64a6                	ld	s1,72(sp)
     4f4:	6906                	ld	s2,64(sp)
     4f6:	79e2                	ld	s3,56(sp)
     4f8:	7a42                	ld	s4,48(sp)
     4fa:	7aa2                	ld	s5,40(sp)
     4fc:	7b02                	ld	s6,32(sp)
     4fe:	6be2                	ld	s7,24(sp)
     500:	6c42                	ld	s8,16(sp)
     502:	6125                	addi	sp,sp,96
     504:	8082                	ret

0000000000000506 <stat>:

int
stat(const char *n, struct stat *st)
{
     506:	1101                	addi	sp,sp,-32
     508:	ec06                	sd	ra,24(sp)
     50a:	e822                	sd	s0,16(sp)
     50c:	e04a                	sd	s2,0(sp)
     50e:	1000                	addi	s0,sp,32
     510:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
     512:	4581                	li	a1,0
     514:	198000ef          	jal	6ac <open>
  if(fd < 0)
     518:	02054263          	bltz	a0,53c <stat+0x36>
     51c:	e426                	sd	s1,8(sp)
     51e:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
     520:	85ca                	mv	a1,s2
     522:	1a2000ef          	jal	6c4 <fstat>
     526:	892a                	mv	s2,a0
  close(fd);
     528:	8526                	mv	a0,s1
     52a:	16a000ef          	jal	694 <close>
  return r;
     52e:	64a2                	ld	s1,8(sp)
}
     530:	854a                	mv	a0,s2
     532:	60e2                	ld	ra,24(sp)
     534:	6442                	ld	s0,16(sp)
     536:	6902                	ld	s2,0(sp)
     538:	6105                	addi	sp,sp,32
     53a:	8082                	ret
    return -1;
     53c:	57fd                	li	a5,-1
     53e:	893e                	mv	s2,a5
     540:	bfc5                	j	530 <stat+0x2a>

0000000000000542 <atoi>:

int
atoi(const char *s)
{
     542:	1141                	addi	sp,sp,-16
     544:	e406                	sd	ra,8(sp)
     546:	e022                	sd	s0,0(sp)
     548:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
     54a:	00054683          	lbu	a3,0(a0)
     54e:	fd06879b          	addiw	a5,a3,-48
     552:	0ff7f793          	zext.b	a5,a5
     556:	4625                	li	a2,9
     558:	02f66963          	bltu	a2,a5,58a <atoi+0x48>
     55c:	872a                	mv	a4,a0
  n = 0;
     55e:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
     560:	0705                	addi	a4,a4,1
     562:	0025179b          	slliw	a5,a0,0x2
     566:	9fa9                	addw	a5,a5,a0
     568:	0017979b          	slliw	a5,a5,0x1
     56c:	9fb5                	addw	a5,a5,a3
     56e:	fd07851b          	addiw	a0,a5,-48
  while('0' <= *s && *s <= '9')
     572:	00074683          	lbu	a3,0(a4)
     576:	fd06879b          	addiw	a5,a3,-48
     57a:	0ff7f793          	zext.b	a5,a5
     57e:	fef671e3          	bgeu	a2,a5,560 <atoi+0x1e>
  return n;
}
     582:	60a2                	ld	ra,8(sp)
     584:	6402                	ld	s0,0(sp)
     586:	0141                	addi	sp,sp,16
     588:	8082                	ret
  n = 0;
     58a:	4501                	li	a0,0
     58c:	bfdd                	j	582 <atoi+0x40>

000000000000058e <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
     58e:	1141                	addi	sp,sp,-16
     590:	e406                	sd	ra,8(sp)
     592:	e022                	sd	s0,0(sp)
     594:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
     596:	02b57563          	bgeu	a0,a1,5c0 <memmove+0x32>
    while(n-- > 0)
     59a:	00c05f63          	blez	a2,5b8 <memmove+0x2a>
     59e:	1602                	slli	a2,a2,0x20
     5a0:	9201                	srli	a2,a2,0x20
     5a2:	00c507b3          	add	a5,a0,a2
  dst = vdst;
     5a6:	872a                	mv	a4,a0
      *dst++ = *src++;
     5a8:	0585                	addi	a1,a1,1
     5aa:	0705                	addi	a4,a4,1
     5ac:	fff5c683          	lbu	a3,-1(a1)
     5b0:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
     5b4:	fee79ae3          	bne	a5,a4,5a8 <memmove+0x1a>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
     5b8:	60a2                	ld	ra,8(sp)
     5ba:	6402                	ld	s0,0(sp)
     5bc:	0141                	addi	sp,sp,16
     5be:	8082                	ret
    while(n-- > 0)
     5c0:	fec05ce3          	blez	a2,5b8 <memmove+0x2a>
    dst += n;
     5c4:	00c50733          	add	a4,a0,a2
    src += n;
     5c8:	95b2                	add	a1,a1,a2
     5ca:	fff6079b          	addiw	a5,a2,-1
     5ce:	1782                	slli	a5,a5,0x20
     5d0:	9381                	srli	a5,a5,0x20
     5d2:	fff7c793          	not	a5,a5
     5d6:	97ba                	add	a5,a5,a4
      *--dst = *--src;
     5d8:	15fd                	addi	a1,a1,-1
     5da:	177d                	addi	a4,a4,-1
     5dc:	0005c683          	lbu	a3,0(a1)
     5e0:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
     5e4:	fef71ae3          	bne	a4,a5,5d8 <memmove+0x4a>
     5e8:	bfc1                	j	5b8 <memmove+0x2a>

00000000000005ea <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
     5ea:	1141                	addi	sp,sp,-16
     5ec:	e406                	sd	ra,8(sp)
     5ee:	e022                	sd	s0,0(sp)
     5f0:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
     5f2:	c61d                	beqz	a2,620 <memcmp+0x36>
     5f4:	1602                	slli	a2,a2,0x20
     5f6:	9201                	srli	a2,a2,0x20
     5f8:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
     5fc:	00054783          	lbu	a5,0(a0)
     600:	0005c703          	lbu	a4,0(a1)
     604:	00e79863          	bne	a5,a4,614 <memcmp+0x2a>
      return *p1 - *p2;
    }
    p1++;
     608:	0505                	addi	a0,a0,1
    p2++;
     60a:	0585                	addi	a1,a1,1
  while (n-- > 0) {
     60c:	fed518e3          	bne	a0,a3,5fc <memcmp+0x12>
  }
  return 0;
     610:	4501                	li	a0,0
     612:	a019                	j	618 <memcmp+0x2e>
      return *p1 - *p2;
     614:	40e7853b          	subw	a0,a5,a4
}
     618:	60a2                	ld	ra,8(sp)
     61a:	6402                	ld	s0,0(sp)
     61c:	0141                	addi	sp,sp,16
     61e:	8082                	ret
  return 0;
     620:	4501                	li	a0,0
     622:	bfdd                	j	618 <memcmp+0x2e>

0000000000000624 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
     624:	1141                	addi	sp,sp,-16
     626:	e406                	sd	ra,8(sp)
     628:	e022                	sd	s0,0(sp)
     62a:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
     62c:	f63ff0ef          	jal	58e <memmove>
}
     630:	60a2                	ld	ra,8(sp)
     632:	6402                	ld	s0,0(sp)
     634:	0141                	addi	sp,sp,16
     636:	8082                	ret

0000000000000638 <sbrk>:

char *
sbrk(int n) {
     638:	1141                	addi	sp,sp,-16
     63a:	e406                	sd	ra,8(sp)
     63c:	e022                	sd	s0,0(sp)
     63e:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
     640:	4585                	li	a1,1
     642:	0b2000ef          	jal	6f4 <sys_sbrk>
}
     646:	60a2                	ld	ra,8(sp)
     648:	6402                	ld	s0,0(sp)
     64a:	0141                	addi	sp,sp,16
     64c:	8082                	ret

000000000000064e <sbrklazy>:

char *
sbrklazy(int n) {
     64e:	1141                	addi	sp,sp,-16
     650:	e406                	sd	ra,8(sp)
     652:	e022                	sd	s0,0(sp)
     654:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
     656:	4589                	li	a1,2
     658:	09c000ef          	jal	6f4 <sys_sbrk>
}
     65c:	60a2                	ld	ra,8(sp)
     65e:	6402                	ld	s0,0(sp)
     660:	0141                	addi	sp,sp,16
     662:	8082                	ret

0000000000000664 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
     664:	4885                	li	a7,1
 ecall
     666:	00000073          	ecall
 ret
     66a:	8082                	ret

000000000000066c <exit>:
.global exit
exit:
 li a7, SYS_exit
     66c:	4889                	li	a7,2
 ecall
     66e:	00000073          	ecall
 ret
     672:	8082                	ret

0000000000000674 <wait>:
.global wait
wait:
 li a7, SYS_wait
     674:	488d                	li	a7,3
 ecall
     676:	00000073          	ecall
 ret
     67a:	8082                	ret

000000000000067c <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
     67c:	4891                	li	a7,4
 ecall
     67e:	00000073          	ecall
 ret
     682:	8082                	ret

0000000000000684 <read>:
.global read
read:
 li a7, SYS_read
     684:	4895                	li	a7,5
 ecall
     686:	00000073          	ecall
 ret
     68a:	8082                	ret

000000000000068c <write>:
.global write
write:
 li a7, SYS_write
     68c:	48c1                	li	a7,16
 ecall
     68e:	00000073          	ecall
 ret
     692:	8082                	ret

0000000000000694 <close>:
.global close
close:
 li a7, SYS_close
     694:	48d5                	li	a7,21
 ecall
     696:	00000073          	ecall
 ret
     69a:	8082                	ret

000000000000069c <kill>:
.global kill
kill:
 li a7, SYS_kill
     69c:	4899                	li	a7,6
 ecall
     69e:	00000073          	ecall
 ret
     6a2:	8082                	ret

00000000000006a4 <exec>:
.global exec
exec:
 li a7, SYS_exec
     6a4:	489d                	li	a7,7
 ecall
     6a6:	00000073          	ecall
 ret
     6aa:	8082                	ret

00000000000006ac <open>:
.global open
open:
 li a7, SYS_open
     6ac:	48bd                	li	a7,15
 ecall
     6ae:	00000073          	ecall
 ret
     6b2:	8082                	ret

00000000000006b4 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
     6b4:	48c5                	li	a7,17
 ecall
     6b6:	00000073          	ecall
 ret
     6ba:	8082                	ret

00000000000006bc <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
     6bc:	48c9                	li	a7,18
 ecall
     6be:	00000073          	ecall
 ret
     6c2:	8082                	ret

00000000000006c4 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
     6c4:	48a1                	li	a7,8
 ecall
     6c6:	00000073          	ecall
 ret
     6ca:	8082                	ret

00000000000006cc <link>:
.global link
link:
 li a7, SYS_link
     6cc:	48cd                	li	a7,19
 ecall
     6ce:	00000073          	ecall
 ret
     6d2:	8082                	ret

00000000000006d4 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
     6d4:	48d1                	li	a7,20
 ecall
     6d6:	00000073          	ecall
 ret
     6da:	8082                	ret

00000000000006dc <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
     6dc:	48a5                	li	a7,9
 ecall
     6de:	00000073          	ecall
 ret
     6e2:	8082                	ret

00000000000006e4 <dup>:
.global dup
dup:
 li a7, SYS_dup
     6e4:	48a9                	li	a7,10
 ecall
     6e6:	00000073          	ecall
 ret
     6ea:	8082                	ret

00000000000006ec <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
     6ec:	48ad                	li	a7,11
 ecall
     6ee:	00000073          	ecall
 ret
     6f2:	8082                	ret

00000000000006f4 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
     6f4:	48b1                	li	a7,12
 ecall
     6f6:	00000073          	ecall
 ret
     6fa:	8082                	ret

00000000000006fc <pause>:
.global pause
pause:
 li a7, SYS_pause
     6fc:	48b5                	li	a7,13
 ecall
     6fe:	00000073          	ecall
 ret
     702:	8082                	ret

0000000000000704 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
     704:	48b9                	li	a7,14
 ecall
     706:	00000073          	ecall
 ret
     70a:	8082                	ret

000000000000070c <user_printf>:
.global user_printf
user_printf:
 li a7, SYS_user_printf
     70c:	48d9                	li	a7,22
 ecall
     70e:	00000073          	ecall
 ret
     712:	8082                	ret

0000000000000714 <get_time>:
.global get_time
get_time:
 li a7, SYS_get_time
     714:	48dd                	li	a7,23
 ecall
     716:	00000073          	ecall
 ret
     71a:	8082                	ret

000000000000071c <crashlog>:
.global crashlog
crashlog:
 li a7, SYS_crashlog
     71c:	48e1                	li	a7,24
 ecall
     71e:	00000073          	ecall
 ret
     722:	8082                	ret

0000000000000724 <sprint_putc>:

// 专用 putc，用于替换原本写入 fd 的 putc。
// 注意：不会写超过 n-1 的部分（留出 '\0'）。
static void
sprint_putc(struct sprintbuf *b, char c)
{
     724:	1141                	addi	sp,sp,-16
     726:	e406                	sd	ra,8(sp)
     728:	e022                	sd	s0,0(sp)
     72a:	0800                	addi	s0,sp,16
  if(b->i < b->n - 1){
     72c:	4558                	lw	a4,12(a0)
     72e:	451c                	lw	a5,8(a0)
     730:	37fd                	addiw	a5,a5,-1
     732:	00f75663          	bge	a4,a5,73e <sprint_putc+0x1a>
    b->buf[b->i] = c;
     736:	611c                	ld	a5,0(a0)
     738:	97ba                	add	a5,a5,a4
     73a:	00b78023          	sb	a1,0(a5)
  }
  b->i += 1; // 逻辑长度永远会递增（用于返回值）
     73e:	455c                	lw	a5,12(a0)
     740:	2785                	addiw	a5,a5,1
     742:	c55c                	sw	a5,12(a0)
}
     744:	60a2                	ld	ra,8(sp)
     746:	6402                	ld	s0,0(sp)
     748:	0141                	addi	sp,sp,16
     74a:	8082                	ret

000000000000074c <putc>:
{
     74c:	1101                	addi	sp,sp,-32
     74e:	ec06                	sd	ra,24(sp)
     750:	e822                	sd	s0,16(sp)
     752:	1000                	addi	s0,sp,32
     754:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
     758:	4605                	li	a2,1
     75a:	fef40593          	addi	a1,s0,-17
     75e:	f2fff0ef          	jal	68c <write>
}
     762:	60e2                	ld	ra,24(sp)
     764:	6442                	ld	s0,16(sp)
     766:	6105                	addi	sp,sp,32
     768:	8082                	ret

000000000000076a <printint>:
{
     76a:	715d                	addi	sp,sp,-80
     76c:	e486                	sd	ra,72(sp)
     76e:	e0a2                	sd	s0,64(sp)
     770:	f84a                	sd	s2,48(sp)
     772:	f44e                	sd	s3,40(sp)
     774:	0880                	addi	s0,sp,80
     776:	892a                	mv	s2,a0
  if(sgn && xx < 0){
     778:	c6d1                	beqz	a3,804 <printint+0x9a>
     77a:	0805d563          	bgez	a1,804 <printint+0x9a>
    x = -xx;
     77e:	40b005b3          	neg	a1,a1
    neg = 1;
     782:	4305                	li	t1,1
  i = 0;
     784:	fb840993          	addi	s3,s0,-72
  neg = 0;
     788:	86ce                	mv	a3,s3
  i = 0;
     78a:	4701                	li	a4,0
    buf[i++] = digits[x % base];
     78c:	00001817          	auipc	a6,0x1
     790:	b4480813          	addi	a6,a6,-1212 # 12d0 <digits>
     794:	88ba                	mv	a7,a4
     796:	0017051b          	addiw	a0,a4,1
     79a:	872a                	mv	a4,a0
     79c:	02c5f7b3          	remu	a5,a1,a2
     7a0:	97c2                	add	a5,a5,a6
     7a2:	0007c783          	lbu	a5,0(a5)
     7a6:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
     7aa:	87ae                	mv	a5,a1
     7ac:	02c5d5b3          	divu	a1,a1,a2
     7b0:	0685                	addi	a3,a3,1
     7b2:	fec7f1e3          	bgeu	a5,a2,794 <printint+0x2a>
  if(neg)
     7b6:	00030c63          	beqz	t1,7ce <printint+0x64>
    buf[i++] = '-';
     7ba:	fd050793          	addi	a5,a0,-48
     7be:	00878533          	add	a0,a5,s0
     7c2:	02d00793          	li	a5,45
     7c6:	fef50423          	sb	a5,-24(a0)
     7ca:	0028871b          	addiw	a4,a7,2
  while(--i >= 0)
     7ce:	02e05563          	blez	a4,7f8 <printint+0x8e>
     7d2:	fc26                	sd	s1,56(sp)
     7d4:	377d                	addiw	a4,a4,-1
     7d6:	00e984b3          	add	s1,s3,a4
     7da:	19fd                	addi	s3,s3,-1
     7dc:	99ba                	add	s3,s3,a4
     7de:	1702                	slli	a4,a4,0x20
     7e0:	9301                	srli	a4,a4,0x20
     7e2:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
     7e6:	0004c583          	lbu	a1,0(s1)
     7ea:	854a                	mv	a0,s2
     7ec:	f61ff0ef          	jal	74c <putc>
  while(--i >= 0)
     7f0:	14fd                	addi	s1,s1,-1
     7f2:	ff349ae3          	bne	s1,s3,7e6 <printint+0x7c>
     7f6:	74e2                	ld	s1,56(sp)
}
     7f8:	60a6                	ld	ra,72(sp)
     7fa:	6406                	ld	s0,64(sp)
     7fc:	7942                	ld	s2,48(sp)
     7fe:	79a2                	ld	s3,40(sp)
     800:	6161                	addi	sp,sp,80
     802:	8082                	ret
  neg = 0;
     804:	4301                	li	t1,0
     806:	bfbd                	j	784 <printint+0x1a>

0000000000000808 <vprintf>:
{
     808:	711d                	addi	sp,sp,-96
     80a:	ec86                	sd	ra,88(sp)
     80c:	e8a2                	sd	s0,80(sp)
     80e:	e4a6                	sd	s1,72(sp)
     810:	1080                	addi	s0,sp,96
  for(i = 0; fmt[i]; i++){
     812:	0005c483          	lbu	s1,0(a1)
     816:	22048363          	beqz	s1,a3c <vprintf+0x234>
     81a:	e0ca                	sd	s2,64(sp)
     81c:	fc4e                	sd	s3,56(sp)
     81e:	f852                	sd	s4,48(sp)
     820:	f456                	sd	s5,40(sp)
     822:	f05a                	sd	s6,32(sp)
     824:	ec5e                	sd	s7,24(sp)
     826:	e862                	sd	s8,16(sp)
     828:	8b2a                	mv	s6,a0
     82a:	8a2e                	mv	s4,a1
     82c:	8bb2                	mv	s7,a2
  state = 0;
     82e:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
     830:	4901                	li	s2,0
     832:	4701                	li	a4,0
    } else if(state == '%'){
     834:	02500a93          	li	s5,37
      if(c0 == 'd'){
     838:	06400c13          	li	s8,100
     83c:	a00d                	j	85e <vprintf+0x56>
        putc(fd, c0);
     83e:	85a6                	mv	a1,s1
     840:	855a                	mv	a0,s6
     842:	f0bff0ef          	jal	74c <putc>
     846:	a019                	j	84c <vprintf+0x44>
    } else if(state == '%'){
     848:	03598363          	beq	s3,s5,86e <vprintf+0x66>
  for(i = 0; fmt[i]; i++){
     84c:	0019079b          	addiw	a5,s2,1
     850:	893e                	mv	s2,a5
     852:	873e                	mv	a4,a5
     854:	97d2                	add	a5,a5,s4
     856:	0007c483          	lbu	s1,0(a5)
     85a:	1c048a63          	beqz	s1,a2e <vprintf+0x226>
    c0 = fmt[i] & 0xff;
     85e:	0004879b          	sext.w	a5,s1
    if(state == 0){
     862:	fe0993e3          	bnez	s3,848 <vprintf+0x40>
      if(c0 == '%'){
     866:	fd579ce3          	bne	a5,s5,83e <vprintf+0x36>
        state = '%';
     86a:	89be                	mv	s3,a5
     86c:	b7c5                	j	84c <vprintf+0x44>
      if(c0) c1 = fmt[i+1] & 0xff;
     86e:	00ea06b3          	add	a3,s4,a4
     872:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
     876:	1c060863          	beqz	a2,a46 <vprintf+0x23e>
      if(c0 == 'd'){
     87a:	03878763          	beq	a5,s8,8a8 <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
     87e:	f9478693          	addi	a3,a5,-108
     882:	0016b693          	seqz	a3,a3
     886:	f9c60593          	addi	a1,a2,-100
     88a:	e99d                	bnez	a1,8c0 <vprintf+0xb8>
     88c:	ca95                	beqz	a3,8c0 <vprintf+0xb8>
        printint(fd, va_arg(ap, uint64), 10, 1);
     88e:	008b8493          	addi	s1,s7,8
     892:	4685                	li	a3,1
     894:	4629                	li	a2,10
     896:	000bb583          	ld	a1,0(s7)
     89a:	855a                	mv	a0,s6
     89c:	ecfff0ef          	jal	76a <printint>
        i += 1;
     8a0:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
     8a2:	8ba6                	mv	s7,s1
      state = 0;
     8a4:	4981                	li	s3,0
     8a6:	b75d                	j	84c <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
     8a8:	008b8493          	addi	s1,s7,8
     8ac:	4685                	li	a3,1
     8ae:	4629                	li	a2,10
     8b0:	000ba583          	lw	a1,0(s7)
     8b4:	855a                	mv	a0,s6
     8b6:	eb5ff0ef          	jal	76a <printint>
     8ba:	8ba6                	mv	s7,s1
      state = 0;
     8bc:	4981                	li	s3,0
     8be:	b779                	j	84c <vprintf+0x44>
      if(c1) c2 = fmt[i+2] & 0xff;
     8c0:	9752                	add	a4,a4,s4
     8c2:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     8c6:	f9460713          	addi	a4,a2,-108
     8ca:	00173713          	seqz	a4,a4
     8ce:	8f75                	and	a4,a4,a3
     8d0:	f9c58513          	addi	a0,a1,-100
     8d4:	18051363          	bnez	a0,a5a <vprintf+0x252>
     8d8:	18070163          	beqz	a4,a5a <vprintf+0x252>
        printint(fd, va_arg(ap, uint64), 10, 1);
     8dc:	008b8493          	addi	s1,s7,8
     8e0:	4685                	li	a3,1
     8e2:	4629                	li	a2,10
     8e4:	000bb583          	ld	a1,0(s7)
     8e8:	855a                	mv	a0,s6
     8ea:	e81ff0ef          	jal	76a <printint>
        i += 2;
     8ee:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
     8f0:	8ba6                	mv	s7,s1
      state = 0;
     8f2:	4981                	li	s3,0
        i += 2;
     8f4:	bfa1                	j	84c <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
     8f6:	008b8493          	addi	s1,s7,8
     8fa:	4681                	li	a3,0
     8fc:	4629                	li	a2,10
     8fe:	000be583          	lwu	a1,0(s7)
     902:	855a                	mv	a0,s6
     904:	e67ff0ef          	jal	76a <printint>
     908:	8ba6                	mv	s7,s1
      state = 0;
     90a:	4981                	li	s3,0
     90c:	b781                	j	84c <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
     90e:	008b8493          	addi	s1,s7,8
     912:	4681                	li	a3,0
     914:	4629                	li	a2,10
     916:	000bb583          	ld	a1,0(s7)
     91a:	855a                	mv	a0,s6
     91c:	e4fff0ef          	jal	76a <printint>
        i += 1;
     920:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
     922:	8ba6                	mv	s7,s1
      state = 0;
     924:	4981                	li	s3,0
     926:	b71d                	j	84c <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
     928:	008b8493          	addi	s1,s7,8
     92c:	4681                	li	a3,0
     92e:	4629                	li	a2,10
     930:	000bb583          	ld	a1,0(s7)
     934:	855a                	mv	a0,s6
     936:	e35ff0ef          	jal	76a <printint>
        i += 2;
     93a:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
     93c:	8ba6                	mv	s7,s1
      state = 0;
     93e:	4981                	li	s3,0
        i += 2;
     940:	b731                	j	84c <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
     942:	008b8493          	addi	s1,s7,8
     946:	4681                	li	a3,0
     948:	4641                	li	a2,16
     94a:	000be583          	lwu	a1,0(s7)
     94e:	855a                	mv	a0,s6
     950:	e1bff0ef          	jal	76a <printint>
     954:	8ba6                	mv	s7,s1
      state = 0;
     956:	4981                	li	s3,0
     958:	bdd5                	j	84c <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
     95a:	008b8493          	addi	s1,s7,8
     95e:	4681                	li	a3,0
     960:	4641                	li	a2,16
     962:	000bb583          	ld	a1,0(s7)
     966:	855a                	mv	a0,s6
     968:	e03ff0ef          	jal	76a <printint>
        i += 1;
     96c:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
     96e:	8ba6                	mv	s7,s1
      state = 0;
     970:	4981                	li	s3,0
     972:	bde9                	j	84c <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
     974:	008b8493          	addi	s1,s7,8
     978:	4681                	li	a3,0
     97a:	4641                	li	a2,16
     97c:	000bb583          	ld	a1,0(s7)
     980:	855a                	mv	a0,s6
     982:	de9ff0ef          	jal	76a <printint>
        i += 2;
     986:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
     988:	8ba6                	mv	s7,s1
      state = 0;
     98a:	4981                	li	s3,0
        i += 2;
     98c:	b5c1                	j	84c <vprintf+0x44>
     98e:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
     990:	008b8793          	addi	a5,s7,8
     994:	8cbe                	mv	s9,a5
     996:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
     99a:	03000593          	li	a1,48
     99e:	855a                	mv	a0,s6
     9a0:	dadff0ef          	jal	74c <putc>
  putc(fd, 'x');
     9a4:	07800593          	li	a1,120
     9a8:	855a                	mv	a0,s6
     9aa:	da3ff0ef          	jal	74c <putc>
     9ae:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
     9b0:	00001b97          	auipc	s7,0x1
     9b4:	920b8b93          	addi	s7,s7,-1760 # 12d0 <digits>
     9b8:	03c9d793          	srli	a5,s3,0x3c
     9bc:	97de                	add	a5,a5,s7
     9be:	0007c583          	lbu	a1,0(a5)
     9c2:	855a                	mv	a0,s6
     9c4:	d89ff0ef          	jal	74c <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
     9c8:	0992                	slli	s3,s3,0x4
     9ca:	34fd                	addiw	s1,s1,-1
     9cc:	f4f5                	bnez	s1,9b8 <vprintf+0x1b0>
        printptr(fd, va_arg(ap, uint64));
     9ce:	8be6                	mv	s7,s9
      state = 0;
     9d0:	4981                	li	s3,0
     9d2:	6ca2                	ld	s9,8(sp)
     9d4:	bda5                	j	84c <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
     9d6:	008b8493          	addi	s1,s7,8
     9da:	000bc583          	lbu	a1,0(s7)
     9de:	855a                	mv	a0,s6
     9e0:	d6dff0ef          	jal	74c <putc>
     9e4:	8ba6                	mv	s7,s1
      state = 0;
     9e6:	4981                	li	s3,0
     9e8:	b595                	j	84c <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
     9ea:	008b8993          	addi	s3,s7,8
     9ee:	000bb483          	ld	s1,0(s7)
     9f2:	cc91                	beqz	s1,a0e <vprintf+0x206>
        for(; *s; s++)
     9f4:	0004c583          	lbu	a1,0(s1)
     9f8:	c985                	beqz	a1,a28 <vprintf+0x220>
          putc(fd, *s);
     9fa:	855a                	mv	a0,s6
     9fc:	d51ff0ef          	jal	74c <putc>
        for(; *s; s++)
     a00:	0485                	addi	s1,s1,1
     a02:	0004c583          	lbu	a1,0(s1)
     a06:	f9f5                	bnez	a1,9fa <vprintf+0x1f2>
        if((s = va_arg(ap, char*)) == 0)
     a08:	8bce                	mv	s7,s3
      state = 0;
     a0a:	4981                	li	s3,0
     a0c:	b581                	j	84c <vprintf+0x44>
          s = "(null)";
     a0e:	00001497          	auipc	s1,0x1
     a12:	8ba48493          	addi	s1,s1,-1862 # 12c8 <malloc+0x39e>
        for(; *s; s++)
     a16:	02800593          	li	a1,40
     a1a:	b7c5                	j	9fa <vprintf+0x1f2>
        putc(fd, '%');
     a1c:	85be                	mv	a1,a5
     a1e:	855a                	mv	a0,s6
     a20:	d2dff0ef          	jal	74c <putc>
      state = 0;
     a24:	4981                	li	s3,0
     a26:	b51d                	j	84c <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
     a28:	8bce                	mv	s7,s3
      state = 0;
     a2a:	4981                	li	s3,0
     a2c:	b505                	j	84c <vprintf+0x44>
     a2e:	6906                	ld	s2,64(sp)
     a30:	79e2                	ld	s3,56(sp)
     a32:	7a42                	ld	s4,48(sp)
     a34:	7aa2                	ld	s5,40(sp)
     a36:	7b02                	ld	s6,32(sp)
     a38:	6be2                	ld	s7,24(sp)
     a3a:	6c42                	ld	s8,16(sp)
}
     a3c:	60e6                	ld	ra,88(sp)
     a3e:	6446                	ld	s0,80(sp)
     a40:	64a6                	ld	s1,72(sp)
     a42:	6125                	addi	sp,sp,96
     a44:	8082                	ret
      if(c0 == 'd'){
     a46:	06400713          	li	a4,100
     a4a:	e4e78fe3          	beq	a5,a4,8a8 <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
     a4e:	f9478693          	addi	a3,a5,-108
     a52:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
     a56:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     a58:	4701                	li	a4,0
      } else if(c0 == 'u'){
     a5a:	07500513          	li	a0,117
     a5e:	e8a78ce3          	beq	a5,a0,8f6 <vprintf+0xee>
      } else if(c0 == 'l' && c1 == 'u'){
     a62:	f8b60513          	addi	a0,a2,-117
     a66:	e119                	bnez	a0,a6c <vprintf+0x264>
     a68:	ea0693e3          	bnez	a3,90e <vprintf+0x106>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
     a6c:	f8b58513          	addi	a0,a1,-117
     a70:	e119                	bnez	a0,a76 <vprintf+0x26e>
     a72:	ea071be3          	bnez	a4,928 <vprintf+0x120>
      } else if(c0 == 'x'){
     a76:	07800513          	li	a0,120
     a7a:	eca784e3          	beq	a5,a0,942 <vprintf+0x13a>
      } else if(c0 == 'l' && c1 == 'x'){
     a7e:	f8860613          	addi	a2,a2,-120
     a82:	e219                	bnez	a2,a88 <vprintf+0x280>
     a84:	ec069be3          	bnez	a3,95a <vprintf+0x152>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
     a88:	f8858593          	addi	a1,a1,-120
     a8c:	e199                	bnez	a1,a92 <vprintf+0x28a>
     a8e:	ee0713e3          	bnez	a4,974 <vprintf+0x16c>
      } else if(c0 == 'p'){
     a92:	07000713          	li	a4,112
     a96:	eee78ce3          	beq	a5,a4,98e <vprintf+0x186>
      } else if(c0 == 'c'){
     a9a:	06300713          	li	a4,99
     a9e:	f2e78ce3          	beq	a5,a4,9d6 <vprintf+0x1ce>
      } else if(c0 == 's'){
     aa2:	07300713          	li	a4,115
     aa6:	f4e782e3          	beq	a5,a4,9ea <vprintf+0x1e2>
      } else if(c0 == '%'){
     aaa:	02500713          	li	a4,37
     aae:	f6e787e3          	beq	a5,a4,a1c <vprintf+0x214>
        putc(fd, '%');
     ab2:	02500593          	li	a1,37
     ab6:	855a                	mv	a0,s6
     ab8:	c95ff0ef          	jal	74c <putc>
        putc(fd, c0);
     abc:	85a6                	mv	a1,s1
     abe:	855a                	mv	a0,s6
     ac0:	c8dff0ef          	jal	74c <putc>
      state = 0;
     ac4:	4981                	li	s3,0
     ac6:	b359                	j	84c <vprintf+0x44>

0000000000000ac8 <fprintf>:
{
     ac8:	715d                	addi	sp,sp,-80
     aca:	ec06                	sd	ra,24(sp)
     acc:	e822                	sd	s0,16(sp)
     ace:	1000                	addi	s0,sp,32
     ad0:	e010                	sd	a2,0(s0)
     ad2:	e414                	sd	a3,8(s0)
     ad4:	e818                	sd	a4,16(s0)
     ad6:	ec1c                	sd	a5,24(s0)
     ad8:	03043023          	sd	a6,32(s0)
     adc:	03143423          	sd	a7,40(s0)
  va_start(ap, fmt);
     ae0:	8622                	mv	a2,s0
     ae2:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
     ae6:	d23ff0ef          	jal	808 <vprintf>
}
     aea:	60e2                	ld	ra,24(sp)
     aec:	6442                	ld	s0,16(sp)
     aee:	6161                	addi	sp,sp,80
     af0:	8082                	ret

0000000000000af2 <printf>:
{
     af2:	711d                	addi	sp,sp,-96
     af4:	ec06                	sd	ra,24(sp)
     af6:	e822                	sd	s0,16(sp)
     af8:	1000                	addi	s0,sp,32
     afa:	e40c                	sd	a1,8(s0)
     afc:	e810                	sd	a2,16(s0)
     afe:	ec14                	sd	a3,24(s0)
     b00:	f018                	sd	a4,32(s0)
     b02:	f41c                	sd	a5,40(s0)
     b04:	03043823          	sd	a6,48(s0)
     b08:	03143c23          	sd	a7,56(s0)
  va_start(ap, fmt);
     b0c:	00840613          	addi	a2,s0,8
     b10:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
     b14:	85aa                	mv	a1,a0
     b16:	4505                	li	a0,1
     b18:	cf1ff0ef          	jal	808 <vprintf>
}
     b1c:	60e2                	ld	ra,24(sp)
     b1e:	6442                	ld	s0,16(sp)
     b20:	6125                	addi	sp,sp,96
     b22:	8082                	ret

0000000000000b24 <vsnprintf>:
    }
  }
}
int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
     b24:	7159                	addi	sp,sp,-112
     b26:	f486                	sd	ra,104(sp)
     b28:	f0a2                	sd	s0,96(sp)
     b2a:	e0d2                	sd	s4,64(sp)
     b2c:	1880                	addi	s0,sp,112
  struct sprintbuf b;
  b.buf = buf;
     b2e:	f8a43823          	sd	a0,-112(s0)
  b.n   = n;
     b32:	f8b42c23          	sw	a1,-104(s0)
  b.i   = 0;

  if(n <= 0)
    return 0;
     b36:	4a01                	li	s4,0
  if(n <= 0)
     b38:	2ab05263          	blez	a1,ddc <vsnprintf+0x2b8>
     b3c:	e8ca                	sd	s2,80(sp)
     b3e:	e4ce                	sd	s3,72(sp)
     b40:	f062                	sd	s8,32(sp)
     b42:	ec66                	sd	s9,24(sp)
     b44:	e86a                	sd	s10,16(sp)
     b46:	8d2a                	mv	s10,a0
     b48:	89ae                	mv	s3,a1
     b4a:	8932                	mv	s2,a2
     b4c:	8cb6                	mv	s9,a3
  for(i = 0; fmt[i]; i++){
     b4e:	00064c03          	lbu	s8,0(a2)
     b52:	280c0b63          	beqz	s8,de8 <vsnprintf+0x2c4>
     b56:	eca6                	sd	s1,88(sp)
     b58:	fc56                	sd	s5,56(sp)
     b5a:	f85a                	sd	s6,48(sp)
     b5c:	f45e                	sd	s7,40(sp)
  b.i   = 0;
     b5e:	4a01                	li	s4,0
  for(i = 0; fmt[i]; i++){
     b60:	4481                	li	s1,0
     b62:	4701                	li	a4,0
  state = 0;
     b64:	4b81                	li	s7,0
    } else if(state == '%'){
     b66:	02500a93          	li	s5,37
        sprint_putc(b, c0);
     b6a:	f9040b13          	addi	s6,s0,-112
     b6e:	a02d                	j	b98 <vsnprintf+0x74>
     b70:	f9442e23          	sw	s4,-100(s0)
     b74:	85e2                	mv	a1,s8
     b76:	855a                	mv	a0,s6
     b78:	badff0ef          	jal	724 <sprint_putc>
     b7c:	f9c42a03          	lw	s4,-100(s0)
     b80:	a019                	j	b86 <vsnprintf+0x62>
    } else if(state == '%'){
     b82:	035b8363          	beq	s7,s5,ba8 <vsnprintf+0x84>
  for(i = 0; fmt[i]; i++){
     b86:	0014879b          	addiw	a5,s1,1
     b8a:	84be                	mv	s1,a5
     b8c:	873e                	mv	a4,a5
     b8e:	97ca                	add	a5,a5,s2
     b90:	0007cc03          	lbu	s8,0(a5)
     b94:	200c0763          	beqz	s8,da2 <vsnprintf+0x27e>
    c0 = fmt[i] & 0xff;
     b98:	000c079b          	sext.w	a5,s8
    if(state == 0){
     b9c:	fe0b93e3          	bnez	s7,b82 <vsnprintf+0x5e>
      if(c0 == '%'){
     ba0:	fd5798e3          	bne	a5,s5,b70 <vsnprintf+0x4c>
        state = '%';
     ba4:	8bbe                	mv	s7,a5
     ba6:	b7c5                	j	b86 <vsnprintf+0x62>
      if(c0) c1 = fmt[i+1] & 0xff;
     ba8:	00e906b3          	add	a3,s2,a4
     bac:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
     bb0:	22060e63          	beqz	a2,dec <vsnprintf+0x2c8>
      if(c0 == 'd'){
     bb4:	06400693          	li	a3,100
     bb8:	02d78763          	beq	a5,a3,be6 <vsnprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
     bbc:	f9478693          	addi	a3,a5,-108
     bc0:	0016b693          	seqz	a3,a3
     bc4:	f9c60593          	addi	a1,a2,-100
     bc8:	e99d                	bnez	a1,bfe <vsnprintf+0xda>
     bca:	ca95                	beqz	a3,bfe <vsnprintf+0xda>
        printint(-1, va_arg(ap, uint64), 10, 1); i+=1;
     bcc:	008c8b93          	addi	s7,s9,8
     bd0:	4685                	li	a3,1
     bd2:	4629                	li	a2,10
     bd4:	000cb583          	ld	a1,0(s9)
     bd8:	557d                	li	a0,-1
     bda:	b91ff0ef          	jal	76a <printint>
     bde:	2485                	addiw	s1,s1,1
     be0:	8cde                	mv	s9,s7
      state = 0;
     be2:	4b81                	li	s7,0
     be4:	b74d                	j	b86 <vsnprintf+0x62>
        printint(-1, va_arg(ap, int), 10, 1);
     be6:	008c8b93          	addi	s7,s9,8
     bea:	4685                	li	a3,1
     bec:	4629                	li	a2,10
     bee:	000ca583          	lw	a1,0(s9)
     bf2:	557d                	li	a0,-1
     bf4:	b77ff0ef          	jal	76a <printint>
     bf8:	8cde                	mv	s9,s7
      state = 0;
     bfa:	4b81                	li	s7,0
     bfc:	b769                	j	b86 <vsnprintf+0x62>
      if(c1) c2 = fmt[i+2] & 0xff;
     bfe:	974a                	add	a4,a4,s2
     c00:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     c04:	f9460713          	addi	a4,a2,-108
     c08:	00173713          	seqz	a4,a4
     c0c:	8f75                	and	a4,a4,a3
     c0e:	f9c58513          	addi	a0,a1,-100
     c12:	1e051763          	bnez	a0,e00 <vsnprintf+0x2dc>
     c16:	1e070563          	beqz	a4,e00 <vsnprintf+0x2dc>
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
     c1a:	008c8b93          	addi	s7,s9,8
     c1e:	4685                	li	a3,1
     c20:	4629                	li	a2,10
     c22:	000cb583          	ld	a1,0(s9)
     c26:	557d                	li	a0,-1
     c28:	b43ff0ef          	jal	76a <printint>
     c2c:	2489                	addiw	s1,s1,2
     c2e:	8cde                	mv	s9,s7
      state = 0;
     c30:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
     c32:	bf91                	j	b86 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint32), 10, 0);
     c34:	008c8b93          	addi	s7,s9,8
     c38:	4681                	li	a3,0
     c3a:	4629                	li	a2,10
     c3c:	000ce583          	lwu	a1,0(s9)
     c40:	557d                	li	a0,-1
     c42:	b29ff0ef          	jal	76a <printint>
     c46:	8cde                	mv	s9,s7
      state = 0;
     c48:	4b81                	li	s7,0
     c4a:	bf35                	j	b86 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 10, 0); i+=1;
     c4c:	008c8b93          	addi	s7,s9,8
     c50:	4681                	li	a3,0
     c52:	4629                	li	a2,10
     c54:	000cb583          	ld	a1,0(s9)
     c58:	557d                	li	a0,-1
     c5a:	b11ff0ef          	jal	76a <printint>
     c5e:	2485                	addiw	s1,s1,1
     c60:	8cde                	mv	s9,s7
      state = 0;
     c62:	4b81                	li	s7,0
     c64:	b70d                	j	b86 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
     c66:	008c8b93          	addi	s7,s9,8
     c6a:	4681                	li	a3,0
     c6c:	4629                	li	a2,10
     c6e:	000cb583          	ld	a1,0(s9)
     c72:	557d                	li	a0,-1
     c74:	af7ff0ef          	jal	76a <printint>
     c78:	2489                	addiw	s1,s1,2
     c7a:	8cde                	mv	s9,s7
      state = 0;
     c7c:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
     c7e:	b721                	j	b86 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint32), 16, 0);
     c80:	008c8b93          	addi	s7,s9,8
     c84:	4681                	li	a3,0
     c86:	4641                	li	a2,16
     c88:	000ce583          	lwu	a1,0(s9)
     c8c:	557d                	li	a0,-1
     c8e:	addff0ef          	jal	76a <printint>
     c92:	8cde                	mv	s9,s7
      state = 0;
     c94:	4b81                	li	s7,0
     c96:	bdc5                	j	b86 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 16, 0); i+=1;
     c98:	008c8b93          	addi	s7,s9,8
     c9c:	4681                	li	a3,0
     c9e:	4641                	li	a2,16
     ca0:	000cb583          	ld	a1,0(s9)
     ca4:	557d                	li	a0,-1
     ca6:	ac5ff0ef          	jal	76a <printint>
     caa:	2485                	addiw	s1,s1,1
     cac:	8cde                	mv	s9,s7
      state = 0;
     cae:	4b81                	li	s7,0
     cb0:	bdd9                	j	b86 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
     cb2:	008c8b93          	addi	s7,s9,8
     cb6:	4681                	li	a3,0
     cb8:	4641                	li	a2,16
     cba:	000cb583          	ld	a1,0(s9)
     cbe:	557d                	li	a0,-1
     cc0:	aabff0ef          	jal	76a <printint>
     cc4:	2489                	addiw	s1,s1,2
     cc6:	8cde                	mv	s9,s7
      state = 0;
     cc8:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
     cca:	bd75                	j	b86 <vsnprintf+0x62>
        uint64 x = va_arg(ap, uint64);
     ccc:	87e6                	mv	a5,s9
     cce:	008c8713          	addi	a4,s9,8
     cd2:	8cba                	mv	s9,a4
     cd4:	0007bb83          	ld	s7,0(a5)
        sprint_putc(b, '0');
     cd8:	f9442e23          	sw	s4,-100(s0)
     cdc:	f9040a13          	addi	s4,s0,-112
     ce0:	03000593          	li	a1,48
     ce4:	8552                	mv	a0,s4
     ce6:	a3fff0ef          	jal	724 <sprint_putc>
        sprint_putc(b, 'x');
     cea:	07800593          	li	a1,120
     cee:	8552                	mv	a0,s4
     cf0:	a35ff0ef          	jal	724 <sprint_putc>
     cf4:	f9c42a03          	lw	s4,-100(s0)
     cf8:	4c41                	li	s8,16
          sprint_putc(b, digits[x >> (sizeof(uint64)*8 - 4)]);
     cfa:	03cbd793          	srli	a5,s7,0x3c
     cfe:	00000717          	auipc	a4,0x0
     d02:	5d270713          	addi	a4,a4,1490 # 12d0 <digits>
     d06:	97ba                	add	a5,a5,a4
     d08:	f9442e23          	sw	s4,-100(s0)
     d0c:	0007c583          	lbu	a1,0(a5)
     d10:	f9040513          	addi	a0,s0,-112
     d14:	a11ff0ef          	jal	724 <sprint_putc>
     d18:	f9c42a03          	lw	s4,-100(s0)
        for(int j = 0; j < (sizeof(uint64)*2); j++, x <<= 4)
     d1c:	0b92                	slli	s7,s7,0x4
     d1e:	3c7d                	addiw	s8,s8,-1
     d20:	fc0c1de3          	bnez	s8,cfa <vsnprintf+0x1d6>
      state = 0;
     d24:	4b81                	li	s7,0
     d26:	b585                	j	b86 <vsnprintf+0x62>
        sprint_putc(b, va_arg(ap, uint32));
     d28:	008c8b93          	addi	s7,s9,8
     d2c:	000cc583          	lbu	a1,0(s9)
     d30:	f9442e23          	sw	s4,-100(s0)
     d34:	f9040513          	addi	a0,s0,-112
     d38:	9edff0ef          	jal	724 <sprint_putc>
     d3c:	f9c42a03          	lw	s4,-100(s0)
     d40:	8cde                	mv	s9,s7
      state = 0;
     d42:	4b81                	li	s7,0
     d44:	b589                	j	b86 <vsnprintf+0x62>
        if((s = va_arg(ap, char*)) == 0)
     d46:	87e6                	mv	a5,s9
     d48:	008c8713          	addi	a4,s9,8
     d4c:	8cba                	mv	s9,a4
     d4e:	0007bb83          	ld	s7,0(a5)
     d52:	020b8463          	beqz	s7,d7a <vsnprintf+0x256>
        for(; *s; s++)
     d56:	000bc583          	lbu	a1,0(s7)
     d5a:	c1b1                	beqz	a1,d9e <vsnprintf+0x27a>
          sprint_putc(b, *s);
     d5c:	f9040c13          	addi	s8,s0,-112
     d60:	f9442e23          	sw	s4,-100(s0)
     d64:	8562                	mv	a0,s8
     d66:	9bfff0ef          	jal	724 <sprint_putc>
     d6a:	f9c42a03          	lw	s4,-100(s0)
        for(; *s; s++)
     d6e:	0b85                	addi	s7,s7,1
     d70:	000bc583          	lbu	a1,0(s7)
     d74:	f5f5                	bnez	a1,d60 <vsnprintf+0x23c>
      state = 0;
     d76:	4b81                	li	s7,0
     d78:	b539                	j	b86 <vsnprintf+0x62>
          s = "(null)";
     d7a:	00000b97          	auipc	s7,0x0
     d7e:	54eb8b93          	addi	s7,s7,1358 # 12c8 <malloc+0x39e>
        for(; *s; s++)
     d82:	02800593          	li	a1,40
     d86:	bfd9                	j	d5c <vsnprintf+0x238>
        sprint_putc(b, '%');
     d88:	f9442e23          	sw	s4,-100(s0)
     d8c:	85be                	mv	a1,a5
     d8e:	f9040513          	addi	a0,s0,-112
     d92:	993ff0ef          	jal	724 <sprint_putc>
     d96:	f9c42a03          	lw	s4,-100(s0)
      state = 0;
     d9a:	4b81                	li	s7,0
     d9c:	b3ed                	j	b86 <vsnprintf+0x62>
     d9e:	4b81                	li	s7,0
     da0:	b3dd                	j	b86 <vsnprintf+0x62>

  bvprintf(&b, fmt, ap);

  // 末尾补 '\0'
  if(b.i < n)
     da2:	033a4063          	blt	s4,s3,dc2 <vsnprintf+0x29e>
    buf[b.i] = '\0';
  else
    buf[n-1] = '\0';
     da6:	013d07b3          	add	a5,s10,s3
     daa:	fe078fa3          	sb	zero,-1(a5)
     dae:	64e6                	ld	s1,88(sp)
     db0:	6946                	ld	s2,80(sp)
     db2:	69a6                	ld	s3,72(sp)
     db4:	7ae2                	ld	s5,56(sp)
     db6:	7b42                	ld	s6,48(sp)
     db8:	7ba2                	ld	s7,40(sp)
     dba:	7c02                	ld	s8,32(sp)
     dbc:	6ce2                	ld	s9,24(sp)
     dbe:	6d42                	ld	s10,16(sp)
     dc0:	a831                	j	ddc <vsnprintf+0x2b8>
     dc2:	64e6                	ld	s1,88(sp)
     dc4:	7ae2                	ld	s5,56(sp)
     dc6:	7b42                	ld	s6,48(sp)
     dc8:	7ba2                	ld	s7,40(sp)
    buf[b.i] = '\0';
     dca:	014d07b3          	add	a5,s10,s4
     dce:	00078023          	sb	zero,0(a5)
     dd2:	6946                	ld	s2,80(sp)
     dd4:	69a6                	ld	s3,72(sp)
     dd6:	7c02                	ld	s8,32(sp)
     dd8:	6ce2                	ld	s9,24(sp)
     dda:	6d42                	ld	s10,16(sp)

  return b.i;   // 返回理论写入长度（不含 '\0'）
}
     ddc:	8552                	mv	a0,s4
     dde:	70a6                	ld	ra,104(sp)
     de0:	7406                	ld	s0,96(sp)
     de2:	6a06                	ld	s4,64(sp)
     de4:	6165                	addi	sp,sp,112
     de6:	8082                	ret
  b.i   = 0;
     de8:	4a01                	li	s4,0
     dea:	b7c5                	j	dca <vsnprintf+0x2a6>
      if(c0 == 'd'){
     dec:	06400713          	li	a4,100
     df0:	dee78be3          	beq	a5,a4,be6 <vsnprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
     df4:	f9478693          	addi	a3,a5,-108
     df8:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
     dfc:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     dfe:	4701                	li	a4,0
      } else if(c0 == 'u'){
     e00:	07500513          	li	a0,117
     e04:	e2a788e3          	beq	a5,a0,c34 <vsnprintf+0x110>
      } else if(c0 == 'l' && c1 == 'u'){
     e08:	f8b60513          	addi	a0,a2,-117
     e0c:	e119                	bnez	a0,e12 <vsnprintf+0x2ee>
     e0e:	e2069fe3          	bnez	a3,c4c <vsnprintf+0x128>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
     e12:	f8b58513          	addi	a0,a1,-117
     e16:	e119                	bnez	a0,e1c <vsnprintf+0x2f8>
     e18:	e40717e3          	bnez	a4,c66 <vsnprintf+0x142>
      } else if(c0 == 'x'){
     e1c:	07800513          	li	a0,120
     e20:	e6a780e3          	beq	a5,a0,c80 <vsnprintf+0x15c>
      } else if(c0 == 'l' && c1 == 'x'){
     e24:	f8860613          	addi	a2,a2,-120
     e28:	e219                	bnez	a2,e2e <vsnprintf+0x30a>
     e2a:	e60697e3          	bnez	a3,c98 <vsnprintf+0x174>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
     e2e:	f8858593          	addi	a1,a1,-120
     e32:	e199                	bnez	a1,e38 <vsnprintf+0x314>
     e34:	e6071fe3          	bnez	a4,cb2 <vsnprintf+0x18e>
      } else if(c0 == 'p'){
     e38:	07000713          	li	a4,112
     e3c:	e8e788e3          	beq	a5,a4,ccc <vsnprintf+0x1a8>
      } else if(c0 == 'c'){
     e40:	06300713          	li	a4,99
     e44:	eee782e3          	beq	a5,a4,d28 <vsnprintf+0x204>
      } else if(c0 == 's'){
     e48:	07300713          	li	a4,115
     e4c:	eee78de3          	beq	a5,a4,d46 <vsnprintf+0x222>
      } else if(c0 == '%'){
     e50:	02500713          	li	a4,37
     e54:	f2e78ae3          	beq	a5,a4,d88 <vsnprintf+0x264>
        sprint_putc(b, '%');
     e58:	f9442e23          	sw	s4,-100(s0)
     e5c:	f9040a13          	addi	s4,s0,-112
     e60:	02500593          	li	a1,37
     e64:	8552                	mv	a0,s4
     e66:	8bfff0ef          	jal	724 <sprint_putc>
        sprint_putc(b, c0);
     e6a:	85e2                	mv	a1,s8
     e6c:	8552                	mv	a0,s4
     e6e:	8b7ff0ef          	jal	724 <sprint_putc>
     e72:	f9c42a03          	lw	s4,-100(s0)
      state = 0;
     e76:	4b81                	li	s7,0
     e78:	b339                	j	b86 <vsnprintf+0x62>

0000000000000e7a <snprintf>:
int
snprintf(char *buf, int n, const char *fmt, ...)
{
     e7a:	715d                	addi	sp,sp,-80
     e7c:	ec06                	sd	ra,24(sp)
     e7e:	e822                	sd	s0,16(sp)
     e80:	1000                	addi	s0,sp,32
     e82:	e414                	sd	a3,8(s0)
     e84:	e818                	sd	a4,16(s0)
     e86:	ec1c                	sd	a5,24(s0)
     e88:	03043023          	sd	a6,32(s0)
     e8c:	03143423          	sd	a7,40(s0)
  va_list ap;
  va_start(ap, fmt);
     e90:	00840693          	addi	a3,s0,8
     e94:	fed43423          	sd	a3,-24(s0)
  int r = vsnprintf(buf, n, fmt, ap);
     e98:	c8dff0ef          	jal	b24 <vsnprintf>
  va_end(ap);
  return r;
}
     e9c:	60e2                	ld	ra,24(sp)
     e9e:	6442                	ld	s0,16(sp)
     ea0:	6161                	addi	sp,sp,80
     ea2:	8082                	ret

0000000000000ea4 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
     ea4:	1141                	addi	sp,sp,-16
     ea6:	e406                	sd	ra,8(sp)
     ea8:	e022                	sd	s0,0(sp)
     eaa:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
     eac:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
     eb0:	00001797          	auipc	a5,0x1
     eb4:	1507b783          	ld	a5,336(a5) # 2000 <freep>
     eb8:	a039                	j	ec6 <free+0x22>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
     eba:	6398                	ld	a4,0(a5)
     ebc:	00e7e463          	bltu	a5,a4,ec4 <free+0x20>
     ec0:	00e6ea63          	bltu	a3,a4,ed4 <free+0x30>
{
     ec4:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
     ec6:	fed7fae3          	bgeu	a5,a3,eba <free+0x16>
     eca:	6398                	ld	a4,0(a5)
     ecc:	00e6e463          	bltu	a3,a4,ed4 <free+0x30>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
     ed0:	fee7eae3          	bltu	a5,a4,ec4 <free+0x20>
      break;
  if(bp + bp->s.size == p->s.ptr){
     ed4:	ff852583          	lw	a1,-8(a0)
     ed8:	6390                	ld	a2,0(a5)
     eda:	02059813          	slli	a6,a1,0x20
     ede:	01c85713          	srli	a4,a6,0x1c
     ee2:	9736                	add	a4,a4,a3
     ee4:	02e60563          	beq	a2,a4,f0e <free+0x6a>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
     ee8:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
     eec:	4790                	lw	a2,8(a5)
     eee:	02061593          	slli	a1,a2,0x20
     ef2:	01c5d713          	srli	a4,a1,0x1c
     ef6:	973e                	add	a4,a4,a5
     ef8:	02e68263          	beq	a3,a4,f1c <free+0x78>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
     efc:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
     efe:	00001717          	auipc	a4,0x1
     f02:	10f73123          	sd	a5,258(a4) # 2000 <freep>
}
     f06:	60a2                	ld	ra,8(sp)
     f08:	6402                	ld	s0,0(sp)
     f0a:	0141                	addi	sp,sp,16
     f0c:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
     f0e:	4618                	lw	a4,8(a2)
     f10:	9f2d                	addw	a4,a4,a1
     f12:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
     f16:	6398                	ld	a4,0(a5)
     f18:	6310                	ld	a2,0(a4)
     f1a:	b7f9                	j	ee8 <free+0x44>
    p->s.size += bp->s.size;
     f1c:	ff852703          	lw	a4,-8(a0)
     f20:	9f31                	addw	a4,a4,a2
     f22:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
     f24:	ff053683          	ld	a3,-16(a0)
     f28:	bfd1                	j	efc <free+0x58>

0000000000000f2a <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
     f2a:	7139                	addi	sp,sp,-64
     f2c:	fc06                	sd	ra,56(sp)
     f2e:	f822                	sd	s0,48(sp)
     f30:	f04a                	sd	s2,32(sp)
     f32:	ec4e                	sd	s3,24(sp)
     f34:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
     f36:	02051993          	slli	s3,a0,0x20
     f3a:	0209d993          	srli	s3,s3,0x20
     f3e:	09bd                	addi	s3,s3,15
     f40:	0049d993          	srli	s3,s3,0x4
     f44:	2985                	addiw	s3,s3,1
     f46:	894e                	mv	s2,s3
  if((prevp = freep) == 0){
     f48:	00001517          	auipc	a0,0x1
     f4c:	0b853503          	ld	a0,184(a0) # 2000 <freep>
     f50:	c905                	beqz	a0,f80 <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
     f52:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
     f54:	4798                	lw	a4,8(a5)
     f56:	09377663          	bgeu	a4,s3,fe2 <malloc+0xb8>
     f5a:	f426                	sd	s1,40(sp)
     f5c:	e852                	sd	s4,16(sp)
     f5e:	e456                	sd	s5,8(sp)
     f60:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
     f62:	8a4e                	mv	s4,s3
     f64:	6705                	lui	a4,0x1
     f66:	00e9f363          	bgeu	s3,a4,f6c <malloc+0x42>
     f6a:	6a05                	lui	s4,0x1
     f6c:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
     f70:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
     f74:	00001497          	auipc	s1,0x1
     f78:	08c48493          	addi	s1,s1,140 # 2000 <freep>
  if(p == SBRK_ERROR)
     f7c:	5afd                	li	s5,-1
     f7e:	a83d                	j	fbc <malloc+0x92>
     f80:	f426                	sd	s1,40(sp)
     f82:	e852                	sd	s4,16(sp)
     f84:	e456                	sd	s5,8(sp)
     f86:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
     f88:	00001797          	auipc	a5,0x1
     f8c:	08878793          	addi	a5,a5,136 # 2010 <argv>
     f90:	00001717          	auipc	a4,0x1
     f94:	06f73823          	sd	a5,112(a4) # 2000 <freep>
     f98:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
     f9a:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
     f9e:	b7d1                	j	f62 <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
     fa0:	6398                	ld	a4,0(a5)
     fa2:	e118                	sd	a4,0(a0)
     fa4:	a899                	j	ffa <malloc+0xd0>
  hp->s.size = nu;
     fa6:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
     faa:	0541                	addi	a0,a0,16
     fac:	ef9ff0ef          	jal	ea4 <free>
  return freep;
     fb0:	6088                	ld	a0,0(s1)
      if((p = morecore(nunits)) == 0)
     fb2:	c125                	beqz	a0,1012 <malloc+0xe8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
     fb4:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
     fb6:	4798                	lw	a4,8(a5)
     fb8:	03277163          	bgeu	a4,s2,fda <malloc+0xb0>
    if(p == freep)
     fbc:	6098                	ld	a4,0(s1)
     fbe:	853e                	mv	a0,a5
     fc0:	fef71ae3          	bne	a4,a5,fb4 <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
     fc4:	8552                	mv	a0,s4
     fc6:	e72ff0ef          	jal	638 <sbrk>
  if(p == SBRK_ERROR)
     fca:	fd551ee3          	bne	a0,s5,fa6 <malloc+0x7c>
        return 0;
     fce:	4501                	li	a0,0
     fd0:	74a2                	ld	s1,40(sp)
     fd2:	6a42                	ld	s4,16(sp)
     fd4:	6aa2                	ld	s5,8(sp)
     fd6:	6b02                	ld	s6,0(sp)
     fd8:	a03d                	j	1006 <malloc+0xdc>
     fda:	74a2                	ld	s1,40(sp)
     fdc:	6a42                	ld	s4,16(sp)
     fde:	6aa2                	ld	s5,8(sp)
     fe0:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
     fe2:	fae90fe3          	beq	s2,a4,fa0 <malloc+0x76>
        p->s.size -= nunits;
     fe6:	4137073b          	subw	a4,a4,s3
     fea:	c798                	sw	a4,8(a5)
        p += p->s.size;
     fec:	02071693          	slli	a3,a4,0x20
     ff0:	01c6d713          	srli	a4,a3,0x1c
     ff4:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
     ff6:	0137a423          	sw	s3,8(a5)
      freep = prevp;
     ffa:	00001717          	auipc	a4,0x1
     ffe:	00a73323          	sd	a0,6(a4) # 2000 <freep>
      return (void*)(p + 1);
    1002:	01078513          	addi	a0,a5,16
  }
}
    1006:	70e2                	ld	ra,56(sp)
    1008:	7442                	ld	s0,48(sp)
    100a:	7902                	ld	s2,32(sp)
    100c:	69e2                	ld	s3,24(sp)
    100e:	6121                	addi	sp,sp,64
    1010:	8082                	ret
    1012:	74a2                	ld	s1,40(sp)
    1014:	6a42                	ld	s4,16(sp)
    1016:	6aa2                	ld	s5,8(sp)
    1018:	6b02                	ld	s6,0(sp)
    101a:	b7f5                	j	1006 <malloc+0xdc>
