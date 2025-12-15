
user/_init:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:

char *argv[] = { "sh", 0 };

int
main(void)
{
   0:	1101                	addi	sp,sp,-32
   2:	ec06                	sd	ra,24(sp)
   4:	e822                	sd	s0,16(sp)
   6:	e426                	sd	s1,8(sp)
   8:	e04a                	sd	s2,0(sp)
   a:	1000                	addi	s0,sp,32
  int pid, wpid;

  if(open("console", O_RDWR) < 0){
   c:	4589                	li	a1,2
   e:	00001517          	auipc	a0,0x1
  12:	d2250513          	addi	a0,a0,-734 # d30 <malloc+0xf4>
  16:	3a8000ef          	jal	3be <open>
  1a:	04054b63          	bltz	a0,70 <main+0x70>
    mknod("console", CONSOLE, 0);
    open("console", O_RDWR);
  }
  dup(0);  // stdout
  1e:	4501                	li	a0,0
  20:	3d6000ef          	jal	3f6 <dup>
  dup(0);  // stderr
  24:	4501                	li	a0,0
  26:	3d0000ef          	jal	3f6 <dup>

  printf("!!!now executing init.c!!!\n");
  2a:	00001517          	auipc	a0,0x1
  2e:	d0e50513          	addi	a0,a0,-754 # d38 <malloc+0xfc>
  32:	7d2000ef          	jal	804 <printf>

  for(;;){
    printf("init: starting sh\n");
  36:	00001917          	auipc	s2,0x1
  3a:	d2290913          	addi	s2,s2,-734 # d58 <malloc+0x11c>
  3e:	854a                	mv	a0,s2
  40:	7c4000ef          	jal	804 <printf>
    pid = fork();
  44:	332000ef          	jal	376 <fork>
  48:	84aa                	mv	s1,a0
    if(pid < 0){
  4a:	04054363          	bltz	a0,90 <main+0x90>
      printf("init: fork failed\n");
      exit(1);
    }
    if(pid == 0){
  4e:	c931                	beqz	a0,a2 <main+0xa2>
    }

    for(;;){
      // this call to wait() returns if the shell exits,
      // or if a parentless process exits.
      wpid = wait((int *) 0);
  50:	4501                	li	a0,0
  52:	334000ef          	jal	386 <wait>
      if(wpid == pid){
  56:	fea484e3          	beq	s1,a0,3e <main+0x3e>
        // the shell exited; restart it.
        break;
      } else if(wpid < 0){
  5a:	fe055be3          	bgez	a0,50 <main+0x50>
        printf("init: wait returned an error\n");
  5e:	00001517          	auipc	a0,0x1
  62:	d4a50513          	addi	a0,a0,-694 # da8 <malloc+0x16c>
  66:	79e000ef          	jal	804 <printf>
        exit(1);
  6a:	4505                	li	a0,1
  6c:	312000ef          	jal	37e <exit>
    mknod("console", CONSOLE, 0);
  70:	4601                	li	a2,0
  72:	4585                	li	a1,1
  74:	00001517          	auipc	a0,0x1
  78:	cbc50513          	addi	a0,a0,-836 # d30 <malloc+0xf4>
  7c:	34a000ef          	jal	3c6 <mknod>
    open("console", O_RDWR);
  80:	4589                	li	a1,2
  82:	00001517          	auipc	a0,0x1
  86:	cae50513          	addi	a0,a0,-850 # d30 <malloc+0xf4>
  8a:	334000ef          	jal	3be <open>
  8e:	bf41                	j	1e <main+0x1e>
      printf("init: fork failed\n");
  90:	00001517          	auipc	a0,0x1
  94:	ce050513          	addi	a0,a0,-800 # d70 <malloc+0x134>
  98:	76c000ef          	jal	804 <printf>
      exit(1);
  9c:	4505                	li	a0,1
  9e:	2e0000ef          	jal	37e <exit>
      exec("sh", argv);
  a2:	00001597          	auipc	a1,0x1
  a6:	f5e58593          	addi	a1,a1,-162 # 1000 <argv>
  aa:	00001517          	auipc	a0,0x1
  ae:	cde50513          	addi	a0,a0,-802 # d88 <malloc+0x14c>
  b2:	304000ef          	jal	3b6 <exec>
      printf("init: exec sh failed\n");
  b6:	00001517          	auipc	a0,0x1
  ba:	cda50513          	addi	a0,a0,-806 # d90 <malloc+0x154>
  be:	746000ef          	jal	804 <printf>
      exit(1);
  c2:	4505                	li	a0,1
  c4:	2ba000ef          	jal	37e <exit>

00000000000000c8 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
  c8:	1141                	addi	sp,sp,-16
  ca:	e406                	sd	ra,8(sp)
  cc:	e022                	sd	s0,0(sp)
  ce:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
  d0:	f31ff0ef          	jal	0 <main>
  exit(r);
  d4:	2aa000ef          	jal	37e <exit>

00000000000000d8 <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
  d8:	1141                	addi	sp,sp,-16
  da:	e406                	sd	ra,8(sp)
  dc:	e022                	sd	s0,0(sp)
  de:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
  e0:	87aa                	mv	a5,a0
  e2:	0585                	addi	a1,a1,1
  e4:	0785                	addi	a5,a5,1
  e6:	fff5c703          	lbu	a4,-1(a1)
  ea:	fee78fa3          	sb	a4,-1(a5)
  ee:	fb75                	bnez	a4,e2 <strcpy+0xa>
    ;
  return os;
}
  f0:	60a2                	ld	ra,8(sp)
  f2:	6402                	ld	s0,0(sp)
  f4:	0141                	addi	sp,sp,16
  f6:	8082                	ret

00000000000000f8 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  f8:	1141                	addi	sp,sp,-16
  fa:	e406                	sd	ra,8(sp)
  fc:	e022                	sd	s0,0(sp)
  fe:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
 100:	00054783          	lbu	a5,0(a0)
 104:	cb91                	beqz	a5,118 <strcmp+0x20>
 106:	0005c703          	lbu	a4,0(a1)
 10a:	00f71763          	bne	a4,a5,118 <strcmp+0x20>
    p++, q++;
 10e:	0505                	addi	a0,a0,1
 110:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
 112:	00054783          	lbu	a5,0(a0)
 116:	fbe5                	bnez	a5,106 <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
 118:	0005c503          	lbu	a0,0(a1)
}
 11c:	40a7853b          	subw	a0,a5,a0
 120:	60a2                	ld	ra,8(sp)
 122:	6402                	ld	s0,0(sp)
 124:	0141                	addi	sp,sp,16
 126:	8082                	ret

0000000000000128 <strlen>:

uint
strlen(const char *s)
{
 128:	1141                	addi	sp,sp,-16
 12a:	e406                	sd	ra,8(sp)
 12c:	e022                	sd	s0,0(sp)
 12e:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
 130:	00054783          	lbu	a5,0(a0)
 134:	cf91                	beqz	a5,150 <strlen+0x28>
 136:	00150793          	addi	a5,a0,1
 13a:	86be                	mv	a3,a5
 13c:	0785                	addi	a5,a5,1
 13e:	fff7c703          	lbu	a4,-1(a5)
 142:	ff65                	bnez	a4,13a <strlen+0x12>
 144:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
 148:	60a2                	ld	ra,8(sp)
 14a:	6402                	ld	s0,0(sp)
 14c:	0141                	addi	sp,sp,16
 14e:	8082                	ret
  for(n = 0; s[n]; n++)
 150:	4501                	li	a0,0
 152:	bfdd                	j	148 <strlen+0x20>

0000000000000154 <memset>:

void*
memset(void *dst, int c, uint n)
{
 154:	1141                	addi	sp,sp,-16
 156:	e406                	sd	ra,8(sp)
 158:	e022                	sd	s0,0(sp)
 15a:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
 15c:	ca19                	beqz	a2,172 <memset+0x1e>
 15e:	87aa                	mv	a5,a0
 160:	1602                	slli	a2,a2,0x20
 162:	9201                	srli	a2,a2,0x20
 164:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 168:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
 16c:	0785                	addi	a5,a5,1
 16e:	fee79de3          	bne	a5,a4,168 <memset+0x14>
  }
  return dst;
}
 172:	60a2                	ld	ra,8(sp)
 174:	6402                	ld	s0,0(sp)
 176:	0141                	addi	sp,sp,16
 178:	8082                	ret

000000000000017a <strchr>:

char*
strchr(const char *s, char c)
{
 17a:	1141                	addi	sp,sp,-16
 17c:	e406                	sd	ra,8(sp)
 17e:	e022                	sd	s0,0(sp)
 180:	0800                	addi	s0,sp,16
  for(; *s; s++)
 182:	00054783          	lbu	a5,0(a0)
 186:	cf81                	beqz	a5,19e <strchr+0x24>
    if(*s == c)
 188:	00f58763          	beq	a1,a5,196 <strchr+0x1c>
  for(; *s; s++)
 18c:	0505                	addi	a0,a0,1
 18e:	00054783          	lbu	a5,0(a0)
 192:	fbfd                	bnez	a5,188 <strchr+0xe>
      return (char*)s;
  return 0;
 194:	4501                	li	a0,0
}
 196:	60a2                	ld	ra,8(sp)
 198:	6402                	ld	s0,0(sp)
 19a:	0141                	addi	sp,sp,16
 19c:	8082                	ret
  return 0;
 19e:	4501                	li	a0,0
 1a0:	bfdd                	j	196 <strchr+0x1c>

00000000000001a2 <gets>:

char*
gets(char *buf, int max)
{
 1a2:	711d                	addi	sp,sp,-96
 1a4:	ec86                	sd	ra,88(sp)
 1a6:	e8a2                	sd	s0,80(sp)
 1a8:	e4a6                	sd	s1,72(sp)
 1aa:	e0ca                	sd	s2,64(sp)
 1ac:	fc4e                	sd	s3,56(sp)
 1ae:	f852                	sd	s4,48(sp)
 1b0:	f456                	sd	s5,40(sp)
 1b2:	f05a                	sd	s6,32(sp)
 1b4:	ec5e                	sd	s7,24(sp)
 1b6:	e862                	sd	s8,16(sp)
 1b8:	1080                	addi	s0,sp,96
 1ba:	8baa                	mv	s7,a0
 1bc:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
 1be:	892a                	mv	s2,a0
 1c0:	4481                	li	s1,0
    cc = read(0, &c, 1);
 1c2:	faf40b13          	addi	s6,s0,-81
 1c6:	4a85                	li	s5,1
  for(i=0; i+1 < max; ){
 1c8:	8c26                	mv	s8,s1
 1ca:	0014899b          	addiw	s3,s1,1
 1ce:	84ce                	mv	s1,s3
 1d0:	0349d463          	bge	s3,s4,1f8 <gets+0x56>
    cc = read(0, &c, 1);
 1d4:	8656                	mv	a2,s5
 1d6:	85da                	mv	a1,s6
 1d8:	4501                	li	a0,0
 1da:	1bc000ef          	jal	396 <read>
    if(cc < 1)
 1de:	00a05d63          	blez	a0,1f8 <gets+0x56>
      break;
    buf[i++] = c;
 1e2:	faf44783          	lbu	a5,-81(s0)
 1e6:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
 1ea:	0905                	addi	s2,s2,1
 1ec:	ff678713          	addi	a4,a5,-10
 1f0:	c319                	beqz	a4,1f6 <gets+0x54>
 1f2:	17cd                	addi	a5,a5,-13
 1f4:	fbf1                	bnez	a5,1c8 <gets+0x26>
    buf[i++] = c;
 1f6:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
 1f8:	9c5e                	add	s8,s8,s7
 1fa:	000c0023          	sb	zero,0(s8)
  return buf;
}
 1fe:	855e                	mv	a0,s7
 200:	60e6                	ld	ra,88(sp)
 202:	6446                	ld	s0,80(sp)
 204:	64a6                	ld	s1,72(sp)
 206:	6906                	ld	s2,64(sp)
 208:	79e2                	ld	s3,56(sp)
 20a:	7a42                	ld	s4,48(sp)
 20c:	7aa2                	ld	s5,40(sp)
 20e:	7b02                	ld	s6,32(sp)
 210:	6be2                	ld	s7,24(sp)
 212:	6c42                	ld	s8,16(sp)
 214:	6125                	addi	sp,sp,96
 216:	8082                	ret

0000000000000218 <stat>:

int
stat(const char *n, struct stat *st)
{
 218:	1101                	addi	sp,sp,-32
 21a:	ec06                	sd	ra,24(sp)
 21c:	e822                	sd	s0,16(sp)
 21e:	e04a                	sd	s2,0(sp)
 220:	1000                	addi	s0,sp,32
 222:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 224:	4581                	li	a1,0
 226:	198000ef          	jal	3be <open>
  if(fd < 0)
 22a:	02054263          	bltz	a0,24e <stat+0x36>
 22e:	e426                	sd	s1,8(sp)
 230:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 232:	85ca                	mv	a1,s2
 234:	1a2000ef          	jal	3d6 <fstat>
 238:	892a                	mv	s2,a0
  close(fd);
 23a:	8526                	mv	a0,s1
 23c:	16a000ef          	jal	3a6 <close>
  return r;
 240:	64a2                	ld	s1,8(sp)
}
 242:	854a                	mv	a0,s2
 244:	60e2                	ld	ra,24(sp)
 246:	6442                	ld	s0,16(sp)
 248:	6902                	ld	s2,0(sp)
 24a:	6105                	addi	sp,sp,32
 24c:	8082                	ret
    return -1;
 24e:	57fd                	li	a5,-1
 250:	893e                	mv	s2,a5
 252:	bfc5                	j	242 <stat+0x2a>

0000000000000254 <atoi>:

int
atoi(const char *s)
{
 254:	1141                	addi	sp,sp,-16
 256:	e406                	sd	ra,8(sp)
 258:	e022                	sd	s0,0(sp)
 25a:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 25c:	00054683          	lbu	a3,0(a0)
 260:	fd06879b          	addiw	a5,a3,-48
 264:	0ff7f793          	zext.b	a5,a5
 268:	4625                	li	a2,9
 26a:	02f66963          	bltu	a2,a5,29c <atoi+0x48>
 26e:	872a                	mv	a4,a0
  n = 0;
 270:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
 272:	0705                	addi	a4,a4,1
 274:	0025179b          	slliw	a5,a0,0x2
 278:	9fa9                	addw	a5,a5,a0
 27a:	0017979b          	slliw	a5,a5,0x1
 27e:	9fb5                	addw	a5,a5,a3
 280:	fd07851b          	addiw	a0,a5,-48
  while('0' <= *s && *s <= '9')
 284:	00074683          	lbu	a3,0(a4)
 288:	fd06879b          	addiw	a5,a3,-48
 28c:	0ff7f793          	zext.b	a5,a5
 290:	fef671e3          	bgeu	a2,a5,272 <atoi+0x1e>
  return n;
}
 294:	60a2                	ld	ra,8(sp)
 296:	6402                	ld	s0,0(sp)
 298:	0141                	addi	sp,sp,16
 29a:	8082                	ret
  n = 0;
 29c:	4501                	li	a0,0
 29e:	bfdd                	j	294 <atoi+0x40>

00000000000002a0 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 2a0:	1141                	addi	sp,sp,-16
 2a2:	e406                	sd	ra,8(sp)
 2a4:	e022                	sd	s0,0(sp)
 2a6:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 2a8:	02b57563          	bgeu	a0,a1,2d2 <memmove+0x32>
    while(n-- > 0)
 2ac:	00c05f63          	blez	a2,2ca <memmove+0x2a>
 2b0:	1602                	slli	a2,a2,0x20
 2b2:	9201                	srli	a2,a2,0x20
 2b4:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 2b8:	872a                	mv	a4,a0
      *dst++ = *src++;
 2ba:	0585                	addi	a1,a1,1
 2bc:	0705                	addi	a4,a4,1
 2be:	fff5c683          	lbu	a3,-1(a1)
 2c2:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
 2c6:	fee79ae3          	bne	a5,a4,2ba <memmove+0x1a>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 2ca:	60a2                	ld	ra,8(sp)
 2cc:	6402                	ld	s0,0(sp)
 2ce:	0141                	addi	sp,sp,16
 2d0:	8082                	ret
    while(n-- > 0)
 2d2:	fec05ce3          	blez	a2,2ca <memmove+0x2a>
    dst += n;
 2d6:	00c50733          	add	a4,a0,a2
    src += n;
 2da:	95b2                	add	a1,a1,a2
 2dc:	fff6079b          	addiw	a5,a2,-1
 2e0:	1782                	slli	a5,a5,0x20
 2e2:	9381                	srli	a5,a5,0x20
 2e4:	fff7c793          	not	a5,a5
 2e8:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 2ea:	15fd                	addi	a1,a1,-1
 2ec:	177d                	addi	a4,a4,-1
 2ee:	0005c683          	lbu	a3,0(a1)
 2f2:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
 2f6:	fef71ae3          	bne	a4,a5,2ea <memmove+0x4a>
 2fa:	bfc1                	j	2ca <memmove+0x2a>

00000000000002fc <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 2fc:	1141                	addi	sp,sp,-16
 2fe:	e406                	sd	ra,8(sp)
 300:	e022                	sd	s0,0(sp)
 302:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 304:	c61d                	beqz	a2,332 <memcmp+0x36>
 306:	1602                	slli	a2,a2,0x20
 308:	9201                	srli	a2,a2,0x20
 30a:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
 30e:	00054783          	lbu	a5,0(a0)
 312:	0005c703          	lbu	a4,0(a1)
 316:	00e79863          	bne	a5,a4,326 <memcmp+0x2a>
      return *p1 - *p2;
    }
    p1++;
 31a:	0505                	addi	a0,a0,1
    p2++;
 31c:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 31e:	fed518e3          	bne	a0,a3,30e <memcmp+0x12>
  }
  return 0;
 322:	4501                	li	a0,0
 324:	a019                	j	32a <memcmp+0x2e>
      return *p1 - *p2;
 326:	40e7853b          	subw	a0,a5,a4
}
 32a:	60a2                	ld	ra,8(sp)
 32c:	6402                	ld	s0,0(sp)
 32e:	0141                	addi	sp,sp,16
 330:	8082                	ret
  return 0;
 332:	4501                	li	a0,0
 334:	bfdd                	j	32a <memcmp+0x2e>

0000000000000336 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 336:	1141                	addi	sp,sp,-16
 338:	e406                	sd	ra,8(sp)
 33a:	e022                	sd	s0,0(sp)
 33c:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 33e:	f63ff0ef          	jal	2a0 <memmove>
}
 342:	60a2                	ld	ra,8(sp)
 344:	6402                	ld	s0,0(sp)
 346:	0141                	addi	sp,sp,16
 348:	8082                	ret

000000000000034a <sbrk>:

char *
sbrk(int n) {
 34a:	1141                	addi	sp,sp,-16
 34c:	e406                	sd	ra,8(sp)
 34e:	e022                	sd	s0,0(sp)
 350:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 352:	4585                	li	a1,1
 354:	0b2000ef          	jal	406 <sys_sbrk>
}
 358:	60a2                	ld	ra,8(sp)
 35a:	6402                	ld	s0,0(sp)
 35c:	0141                	addi	sp,sp,16
 35e:	8082                	ret

0000000000000360 <sbrklazy>:

char *
sbrklazy(int n) {
 360:	1141                	addi	sp,sp,-16
 362:	e406                	sd	ra,8(sp)
 364:	e022                	sd	s0,0(sp)
 366:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 368:	4589                	li	a1,2
 36a:	09c000ef          	jal	406 <sys_sbrk>
}
 36e:	60a2                	ld	ra,8(sp)
 370:	6402                	ld	s0,0(sp)
 372:	0141                	addi	sp,sp,16
 374:	8082                	ret

0000000000000376 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 376:	4885                	li	a7,1
 ecall
 378:	00000073          	ecall
 ret
 37c:	8082                	ret

000000000000037e <exit>:
.global exit
exit:
 li a7, SYS_exit
 37e:	4889                	li	a7,2
 ecall
 380:	00000073          	ecall
 ret
 384:	8082                	ret

0000000000000386 <wait>:
.global wait
wait:
 li a7, SYS_wait
 386:	488d                	li	a7,3
 ecall
 388:	00000073          	ecall
 ret
 38c:	8082                	ret

000000000000038e <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 38e:	4891                	li	a7,4
 ecall
 390:	00000073          	ecall
 ret
 394:	8082                	ret

0000000000000396 <read>:
.global read
read:
 li a7, SYS_read
 396:	4895                	li	a7,5
 ecall
 398:	00000073          	ecall
 ret
 39c:	8082                	ret

000000000000039e <write>:
.global write
write:
 li a7, SYS_write
 39e:	48c1                	li	a7,16
 ecall
 3a0:	00000073          	ecall
 ret
 3a4:	8082                	ret

00000000000003a6 <close>:
.global close
close:
 li a7, SYS_close
 3a6:	48d5                	li	a7,21
 ecall
 3a8:	00000073          	ecall
 ret
 3ac:	8082                	ret

00000000000003ae <kill>:
.global kill
kill:
 li a7, SYS_kill
 3ae:	4899                	li	a7,6
 ecall
 3b0:	00000073          	ecall
 ret
 3b4:	8082                	ret

00000000000003b6 <exec>:
.global exec
exec:
 li a7, SYS_exec
 3b6:	489d                	li	a7,7
 ecall
 3b8:	00000073          	ecall
 ret
 3bc:	8082                	ret

00000000000003be <open>:
.global open
open:
 li a7, SYS_open
 3be:	48bd                	li	a7,15
 ecall
 3c0:	00000073          	ecall
 ret
 3c4:	8082                	ret

00000000000003c6 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 3c6:	48c5                	li	a7,17
 ecall
 3c8:	00000073          	ecall
 ret
 3cc:	8082                	ret

00000000000003ce <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 3ce:	48c9                	li	a7,18
 ecall
 3d0:	00000073          	ecall
 ret
 3d4:	8082                	ret

00000000000003d6 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 3d6:	48a1                	li	a7,8
 ecall
 3d8:	00000073          	ecall
 ret
 3dc:	8082                	ret

00000000000003de <link>:
.global link
link:
 li a7, SYS_link
 3de:	48cd                	li	a7,19
 ecall
 3e0:	00000073          	ecall
 ret
 3e4:	8082                	ret

00000000000003e6 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 3e6:	48d1                	li	a7,20
 ecall
 3e8:	00000073          	ecall
 ret
 3ec:	8082                	ret

00000000000003ee <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 3ee:	48a5                	li	a7,9
 ecall
 3f0:	00000073          	ecall
 ret
 3f4:	8082                	ret

00000000000003f6 <dup>:
.global dup
dup:
 li a7, SYS_dup
 3f6:	48a9                	li	a7,10
 ecall
 3f8:	00000073          	ecall
 ret
 3fc:	8082                	ret

00000000000003fe <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 3fe:	48ad                	li	a7,11
 ecall
 400:	00000073          	ecall
 ret
 404:	8082                	ret

0000000000000406 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 406:	48b1                	li	a7,12
 ecall
 408:	00000073          	ecall
 ret
 40c:	8082                	ret

000000000000040e <pause>:
.global pause
pause:
 li a7, SYS_pause
 40e:	48b5                	li	a7,13
 ecall
 410:	00000073          	ecall
 ret
 414:	8082                	ret

0000000000000416 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 416:	48b9                	li	a7,14
 ecall
 418:	00000073          	ecall
 ret
 41c:	8082                	ret

000000000000041e <user_printf>:
.global user_printf
user_printf:
 li a7, SYS_user_printf
 41e:	48d9                	li	a7,22
 ecall
 420:	00000073          	ecall
 ret
 424:	8082                	ret

0000000000000426 <get_time>:
.global get_time
get_time:
 li a7, SYS_get_time
 426:	48dd                	li	a7,23
 ecall
 428:	00000073          	ecall
 ret
 42c:	8082                	ret

000000000000042e <crashlog>:
.global crashlog
crashlog:
 li a7, SYS_crashlog
 42e:	48e1                	li	a7,24
 ecall
 430:	00000073          	ecall
 ret
 434:	8082                	ret

0000000000000436 <sprint_putc>:

// 专用 putc，用于替换原本写入 fd 的 putc。
// 注意：不会写超过 n-1 的部分（留出 '\0'）。
static void
sprint_putc(struct sprintbuf *b, char c)
{
 436:	1141                	addi	sp,sp,-16
 438:	e406                	sd	ra,8(sp)
 43a:	e022                	sd	s0,0(sp)
 43c:	0800                	addi	s0,sp,16
  if(b->i < b->n - 1){
 43e:	4558                	lw	a4,12(a0)
 440:	451c                	lw	a5,8(a0)
 442:	37fd                	addiw	a5,a5,-1
 444:	00f75663          	bge	a4,a5,450 <sprint_putc+0x1a>
    b->buf[b->i] = c;
 448:	611c                	ld	a5,0(a0)
 44a:	97ba                	add	a5,a5,a4
 44c:	00b78023          	sb	a1,0(a5)
  }
  b->i += 1; // 逻辑长度永远会递增（用于返回值）
 450:	455c                	lw	a5,12(a0)
 452:	2785                	addiw	a5,a5,1
 454:	c55c                	sw	a5,12(a0)
}
 456:	60a2                	ld	ra,8(sp)
 458:	6402                	ld	s0,0(sp)
 45a:	0141                	addi	sp,sp,16
 45c:	8082                	ret

000000000000045e <putc>:
{
 45e:	1101                	addi	sp,sp,-32
 460:	ec06                	sd	ra,24(sp)
 462:	e822                	sd	s0,16(sp)
 464:	1000                	addi	s0,sp,32
 466:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 46a:	4605                	li	a2,1
 46c:	fef40593          	addi	a1,s0,-17
 470:	f2fff0ef          	jal	39e <write>
}
 474:	60e2                	ld	ra,24(sp)
 476:	6442                	ld	s0,16(sp)
 478:	6105                	addi	sp,sp,32
 47a:	8082                	ret

000000000000047c <printint>:
{
 47c:	715d                	addi	sp,sp,-80
 47e:	e486                	sd	ra,72(sp)
 480:	e0a2                	sd	s0,64(sp)
 482:	f84a                	sd	s2,48(sp)
 484:	f44e                	sd	s3,40(sp)
 486:	0880                	addi	s0,sp,80
 488:	892a                	mv	s2,a0
  if(sgn && xx < 0){
 48a:	c6d1                	beqz	a3,516 <printint+0x9a>
 48c:	0805d563          	bgez	a1,516 <printint+0x9a>
    x = -xx;
 490:	40b005b3          	neg	a1,a1
    neg = 1;
 494:	4305                	li	t1,1
  i = 0;
 496:	fb840993          	addi	s3,s0,-72
  neg = 0;
 49a:	86ce                	mv	a3,s3
  i = 0;
 49c:	4701                	li	a4,0
    buf[i++] = digits[x % base];
 49e:	00001817          	auipc	a6,0x1
 4a2:	93280813          	addi	a6,a6,-1742 # dd0 <digits>
 4a6:	88ba                	mv	a7,a4
 4a8:	0017051b          	addiw	a0,a4,1
 4ac:	872a                	mv	a4,a0
 4ae:	02c5f7b3          	remu	a5,a1,a2
 4b2:	97c2                	add	a5,a5,a6
 4b4:	0007c783          	lbu	a5,0(a5)
 4b8:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
 4bc:	87ae                	mv	a5,a1
 4be:	02c5d5b3          	divu	a1,a1,a2
 4c2:	0685                	addi	a3,a3,1
 4c4:	fec7f1e3          	bgeu	a5,a2,4a6 <printint+0x2a>
  if(neg)
 4c8:	00030c63          	beqz	t1,4e0 <printint+0x64>
    buf[i++] = '-';
 4cc:	fd050793          	addi	a5,a0,-48
 4d0:	00878533          	add	a0,a5,s0
 4d4:	02d00793          	li	a5,45
 4d8:	fef50423          	sb	a5,-24(a0)
 4dc:	0028871b          	addiw	a4,a7,2
  while(--i >= 0)
 4e0:	02e05563          	blez	a4,50a <printint+0x8e>
 4e4:	fc26                	sd	s1,56(sp)
 4e6:	377d                	addiw	a4,a4,-1
 4e8:	00e984b3          	add	s1,s3,a4
 4ec:	19fd                	addi	s3,s3,-1
 4ee:	99ba                	add	s3,s3,a4
 4f0:	1702                	slli	a4,a4,0x20
 4f2:	9301                	srli	a4,a4,0x20
 4f4:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 4f8:	0004c583          	lbu	a1,0(s1)
 4fc:	854a                	mv	a0,s2
 4fe:	f61ff0ef          	jal	45e <putc>
  while(--i >= 0)
 502:	14fd                	addi	s1,s1,-1
 504:	ff349ae3          	bne	s1,s3,4f8 <printint+0x7c>
 508:	74e2                	ld	s1,56(sp)
}
 50a:	60a6                	ld	ra,72(sp)
 50c:	6406                	ld	s0,64(sp)
 50e:	7942                	ld	s2,48(sp)
 510:	79a2                	ld	s3,40(sp)
 512:	6161                	addi	sp,sp,80
 514:	8082                	ret
  neg = 0;
 516:	4301                	li	t1,0
 518:	bfbd                	j	496 <printint+0x1a>

000000000000051a <vprintf>:
{
 51a:	711d                	addi	sp,sp,-96
 51c:	ec86                	sd	ra,88(sp)
 51e:	e8a2                	sd	s0,80(sp)
 520:	e4a6                	sd	s1,72(sp)
 522:	1080                	addi	s0,sp,96
  for(i = 0; fmt[i]; i++){
 524:	0005c483          	lbu	s1,0(a1)
 528:	22048363          	beqz	s1,74e <vprintf+0x234>
 52c:	e0ca                	sd	s2,64(sp)
 52e:	fc4e                	sd	s3,56(sp)
 530:	f852                	sd	s4,48(sp)
 532:	f456                	sd	s5,40(sp)
 534:	f05a                	sd	s6,32(sp)
 536:	ec5e                	sd	s7,24(sp)
 538:	e862                	sd	s8,16(sp)
 53a:	8b2a                	mv	s6,a0
 53c:	8a2e                	mv	s4,a1
 53e:	8bb2                	mv	s7,a2
  state = 0;
 540:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
 542:	4901                	li	s2,0
 544:	4701                	li	a4,0
    } else if(state == '%'){
 546:	02500a93          	li	s5,37
      if(c0 == 'd'){
 54a:	06400c13          	li	s8,100
 54e:	a00d                	j	570 <vprintf+0x56>
        putc(fd, c0);
 550:	85a6                	mv	a1,s1
 552:	855a                	mv	a0,s6
 554:	f0bff0ef          	jal	45e <putc>
 558:	a019                	j	55e <vprintf+0x44>
    } else if(state == '%'){
 55a:	03598363          	beq	s3,s5,580 <vprintf+0x66>
  for(i = 0; fmt[i]; i++){
 55e:	0019079b          	addiw	a5,s2,1
 562:	893e                	mv	s2,a5
 564:	873e                	mv	a4,a5
 566:	97d2                	add	a5,a5,s4
 568:	0007c483          	lbu	s1,0(a5)
 56c:	1c048a63          	beqz	s1,740 <vprintf+0x226>
    c0 = fmt[i] & 0xff;
 570:	0004879b          	sext.w	a5,s1
    if(state == 0){
 574:	fe0993e3          	bnez	s3,55a <vprintf+0x40>
      if(c0 == '%'){
 578:	fd579ce3          	bne	a5,s5,550 <vprintf+0x36>
        state = '%';
 57c:	89be                	mv	s3,a5
 57e:	b7c5                	j	55e <vprintf+0x44>
      if(c0) c1 = fmt[i+1] & 0xff;
 580:	00ea06b3          	add	a3,s4,a4
 584:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
 588:	1c060863          	beqz	a2,758 <vprintf+0x23e>
      if(c0 == 'd'){
 58c:	03878763          	beq	a5,s8,5ba <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
 590:	f9478693          	addi	a3,a5,-108
 594:	0016b693          	seqz	a3,a3
 598:	f9c60593          	addi	a1,a2,-100
 59c:	e99d                	bnez	a1,5d2 <vprintf+0xb8>
 59e:	ca95                	beqz	a3,5d2 <vprintf+0xb8>
        printint(fd, va_arg(ap, uint64), 10, 1);
 5a0:	008b8493          	addi	s1,s7,8
 5a4:	4685                	li	a3,1
 5a6:	4629                	li	a2,10
 5a8:	000bb583          	ld	a1,0(s7)
 5ac:	855a                	mv	a0,s6
 5ae:	ecfff0ef          	jal	47c <printint>
        i += 1;
 5b2:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 5b4:	8ba6                	mv	s7,s1
      state = 0;
 5b6:	4981                	li	s3,0
 5b8:	b75d                	j	55e <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
 5ba:	008b8493          	addi	s1,s7,8
 5be:	4685                	li	a3,1
 5c0:	4629                	li	a2,10
 5c2:	000ba583          	lw	a1,0(s7)
 5c6:	855a                	mv	a0,s6
 5c8:	eb5ff0ef          	jal	47c <printint>
 5cc:	8ba6                	mv	s7,s1
      state = 0;
 5ce:	4981                	li	s3,0
 5d0:	b779                	j	55e <vprintf+0x44>
      if(c1) c2 = fmt[i+2] & 0xff;
 5d2:	9752                	add	a4,a4,s4
 5d4:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 5d8:	f9460713          	addi	a4,a2,-108
 5dc:	00173713          	seqz	a4,a4
 5e0:	8f75                	and	a4,a4,a3
 5e2:	f9c58513          	addi	a0,a1,-100
 5e6:	18051363          	bnez	a0,76c <vprintf+0x252>
 5ea:	18070163          	beqz	a4,76c <vprintf+0x252>
        printint(fd, va_arg(ap, uint64), 10, 1);
 5ee:	008b8493          	addi	s1,s7,8
 5f2:	4685                	li	a3,1
 5f4:	4629                	li	a2,10
 5f6:	000bb583          	ld	a1,0(s7)
 5fa:	855a                	mv	a0,s6
 5fc:	e81ff0ef          	jal	47c <printint>
        i += 2;
 600:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 602:	8ba6                	mv	s7,s1
      state = 0;
 604:	4981                	li	s3,0
        i += 2;
 606:	bfa1                	j	55e <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
 608:	008b8493          	addi	s1,s7,8
 60c:	4681                	li	a3,0
 60e:	4629                	li	a2,10
 610:	000be583          	lwu	a1,0(s7)
 614:	855a                	mv	a0,s6
 616:	e67ff0ef          	jal	47c <printint>
 61a:	8ba6                	mv	s7,s1
      state = 0;
 61c:	4981                	li	s3,0
 61e:	b781                	j	55e <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 620:	008b8493          	addi	s1,s7,8
 624:	4681                	li	a3,0
 626:	4629                	li	a2,10
 628:	000bb583          	ld	a1,0(s7)
 62c:	855a                	mv	a0,s6
 62e:	e4fff0ef          	jal	47c <printint>
        i += 1;
 632:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 634:	8ba6                	mv	s7,s1
      state = 0;
 636:	4981                	li	s3,0
 638:	b71d                	j	55e <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 63a:	008b8493          	addi	s1,s7,8
 63e:	4681                	li	a3,0
 640:	4629                	li	a2,10
 642:	000bb583          	ld	a1,0(s7)
 646:	855a                	mv	a0,s6
 648:	e35ff0ef          	jal	47c <printint>
        i += 2;
 64c:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 64e:	8ba6                	mv	s7,s1
      state = 0;
 650:	4981                	li	s3,0
        i += 2;
 652:	b731                	j	55e <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
 654:	008b8493          	addi	s1,s7,8
 658:	4681                	li	a3,0
 65a:	4641                	li	a2,16
 65c:	000be583          	lwu	a1,0(s7)
 660:	855a                	mv	a0,s6
 662:	e1bff0ef          	jal	47c <printint>
 666:	8ba6                	mv	s7,s1
      state = 0;
 668:	4981                	li	s3,0
 66a:	bdd5                	j	55e <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 66c:	008b8493          	addi	s1,s7,8
 670:	4681                	li	a3,0
 672:	4641                	li	a2,16
 674:	000bb583          	ld	a1,0(s7)
 678:	855a                	mv	a0,s6
 67a:	e03ff0ef          	jal	47c <printint>
        i += 1;
 67e:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 680:	8ba6                	mv	s7,s1
      state = 0;
 682:	4981                	li	s3,0
 684:	bde9                	j	55e <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 686:	008b8493          	addi	s1,s7,8
 68a:	4681                	li	a3,0
 68c:	4641                	li	a2,16
 68e:	000bb583          	ld	a1,0(s7)
 692:	855a                	mv	a0,s6
 694:	de9ff0ef          	jal	47c <printint>
        i += 2;
 698:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 69a:	8ba6                	mv	s7,s1
      state = 0;
 69c:	4981                	li	s3,0
        i += 2;
 69e:	b5c1                	j	55e <vprintf+0x44>
 6a0:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
 6a2:	008b8793          	addi	a5,s7,8
 6a6:	8cbe                	mv	s9,a5
 6a8:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 6ac:	03000593          	li	a1,48
 6b0:	855a                	mv	a0,s6
 6b2:	dadff0ef          	jal	45e <putc>
  putc(fd, 'x');
 6b6:	07800593          	li	a1,120
 6ba:	855a                	mv	a0,s6
 6bc:	da3ff0ef          	jal	45e <putc>
 6c0:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 6c2:	00000b97          	auipc	s7,0x0
 6c6:	70eb8b93          	addi	s7,s7,1806 # dd0 <digits>
 6ca:	03c9d793          	srli	a5,s3,0x3c
 6ce:	97de                	add	a5,a5,s7
 6d0:	0007c583          	lbu	a1,0(a5)
 6d4:	855a                	mv	a0,s6
 6d6:	d89ff0ef          	jal	45e <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 6da:	0992                	slli	s3,s3,0x4
 6dc:	34fd                	addiw	s1,s1,-1
 6de:	f4f5                	bnez	s1,6ca <vprintf+0x1b0>
        printptr(fd, va_arg(ap, uint64));
 6e0:	8be6                	mv	s7,s9
      state = 0;
 6e2:	4981                	li	s3,0
 6e4:	6ca2                	ld	s9,8(sp)
 6e6:	bda5                	j	55e <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
 6e8:	008b8493          	addi	s1,s7,8
 6ec:	000bc583          	lbu	a1,0(s7)
 6f0:	855a                	mv	a0,s6
 6f2:	d6dff0ef          	jal	45e <putc>
 6f6:	8ba6                	mv	s7,s1
      state = 0;
 6f8:	4981                	li	s3,0
 6fa:	b595                	j	55e <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
 6fc:	008b8993          	addi	s3,s7,8
 700:	000bb483          	ld	s1,0(s7)
 704:	cc91                	beqz	s1,720 <vprintf+0x206>
        for(; *s; s++)
 706:	0004c583          	lbu	a1,0(s1)
 70a:	c985                	beqz	a1,73a <vprintf+0x220>
          putc(fd, *s);
 70c:	855a                	mv	a0,s6
 70e:	d51ff0ef          	jal	45e <putc>
        for(; *s; s++)
 712:	0485                	addi	s1,s1,1
 714:	0004c583          	lbu	a1,0(s1)
 718:	f9f5                	bnez	a1,70c <vprintf+0x1f2>
        if((s = va_arg(ap, char*)) == 0)
 71a:	8bce                	mv	s7,s3
      state = 0;
 71c:	4981                	li	s3,0
 71e:	b581                	j	55e <vprintf+0x44>
          s = "(null)";
 720:	00000497          	auipc	s1,0x0
 724:	6a848493          	addi	s1,s1,1704 # dc8 <malloc+0x18c>
        for(; *s; s++)
 728:	02800593          	li	a1,40
 72c:	b7c5                	j	70c <vprintf+0x1f2>
        putc(fd, '%');
 72e:	85be                	mv	a1,a5
 730:	855a                	mv	a0,s6
 732:	d2dff0ef          	jal	45e <putc>
      state = 0;
 736:	4981                	li	s3,0
 738:	b51d                	j	55e <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
 73a:	8bce                	mv	s7,s3
      state = 0;
 73c:	4981                	li	s3,0
 73e:	b505                	j	55e <vprintf+0x44>
 740:	6906                	ld	s2,64(sp)
 742:	79e2                	ld	s3,56(sp)
 744:	7a42                	ld	s4,48(sp)
 746:	7aa2                	ld	s5,40(sp)
 748:	7b02                	ld	s6,32(sp)
 74a:	6be2                	ld	s7,24(sp)
 74c:	6c42                	ld	s8,16(sp)
}
 74e:	60e6                	ld	ra,88(sp)
 750:	6446                	ld	s0,80(sp)
 752:	64a6                	ld	s1,72(sp)
 754:	6125                	addi	sp,sp,96
 756:	8082                	ret
      if(c0 == 'd'){
 758:	06400713          	li	a4,100
 75c:	e4e78fe3          	beq	a5,a4,5ba <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
 760:	f9478693          	addi	a3,a5,-108
 764:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
 768:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 76a:	4701                	li	a4,0
      } else if(c0 == 'u'){
 76c:	07500513          	li	a0,117
 770:	e8a78ce3          	beq	a5,a0,608 <vprintf+0xee>
      } else if(c0 == 'l' && c1 == 'u'){
 774:	f8b60513          	addi	a0,a2,-117
 778:	e119                	bnez	a0,77e <vprintf+0x264>
 77a:	ea0693e3          	bnez	a3,620 <vprintf+0x106>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 77e:	f8b58513          	addi	a0,a1,-117
 782:	e119                	bnez	a0,788 <vprintf+0x26e>
 784:	ea071be3          	bnez	a4,63a <vprintf+0x120>
      } else if(c0 == 'x'){
 788:	07800513          	li	a0,120
 78c:	eca784e3          	beq	a5,a0,654 <vprintf+0x13a>
      } else if(c0 == 'l' && c1 == 'x'){
 790:	f8860613          	addi	a2,a2,-120
 794:	e219                	bnez	a2,79a <vprintf+0x280>
 796:	ec069be3          	bnez	a3,66c <vprintf+0x152>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 79a:	f8858593          	addi	a1,a1,-120
 79e:	e199                	bnez	a1,7a4 <vprintf+0x28a>
 7a0:	ee0713e3          	bnez	a4,686 <vprintf+0x16c>
      } else if(c0 == 'p'){
 7a4:	07000713          	li	a4,112
 7a8:	eee78ce3          	beq	a5,a4,6a0 <vprintf+0x186>
      } else if(c0 == 'c'){
 7ac:	06300713          	li	a4,99
 7b0:	f2e78ce3          	beq	a5,a4,6e8 <vprintf+0x1ce>
      } else if(c0 == 's'){
 7b4:	07300713          	li	a4,115
 7b8:	f4e782e3          	beq	a5,a4,6fc <vprintf+0x1e2>
      } else if(c0 == '%'){
 7bc:	02500713          	li	a4,37
 7c0:	f6e787e3          	beq	a5,a4,72e <vprintf+0x214>
        putc(fd, '%');
 7c4:	02500593          	li	a1,37
 7c8:	855a                	mv	a0,s6
 7ca:	c95ff0ef          	jal	45e <putc>
        putc(fd, c0);
 7ce:	85a6                	mv	a1,s1
 7d0:	855a                	mv	a0,s6
 7d2:	c8dff0ef          	jal	45e <putc>
      state = 0;
 7d6:	4981                	li	s3,0
 7d8:	b359                	j	55e <vprintf+0x44>

00000000000007da <fprintf>:
{
 7da:	715d                	addi	sp,sp,-80
 7dc:	ec06                	sd	ra,24(sp)
 7de:	e822                	sd	s0,16(sp)
 7e0:	1000                	addi	s0,sp,32
 7e2:	e010                	sd	a2,0(s0)
 7e4:	e414                	sd	a3,8(s0)
 7e6:	e818                	sd	a4,16(s0)
 7e8:	ec1c                	sd	a5,24(s0)
 7ea:	03043023          	sd	a6,32(s0)
 7ee:	03143423          	sd	a7,40(s0)
  va_start(ap, fmt);
 7f2:	8622                	mv	a2,s0
 7f4:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 7f8:	d23ff0ef          	jal	51a <vprintf>
}
 7fc:	60e2                	ld	ra,24(sp)
 7fe:	6442                	ld	s0,16(sp)
 800:	6161                	addi	sp,sp,80
 802:	8082                	ret

0000000000000804 <printf>:
{
 804:	711d                	addi	sp,sp,-96
 806:	ec06                	sd	ra,24(sp)
 808:	e822                	sd	s0,16(sp)
 80a:	1000                	addi	s0,sp,32
 80c:	e40c                	sd	a1,8(s0)
 80e:	e810                	sd	a2,16(s0)
 810:	ec14                	sd	a3,24(s0)
 812:	f018                	sd	a4,32(s0)
 814:	f41c                	sd	a5,40(s0)
 816:	03043823          	sd	a6,48(s0)
 81a:	03143c23          	sd	a7,56(s0)
  va_start(ap, fmt);
 81e:	00840613          	addi	a2,s0,8
 822:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 826:	85aa                	mv	a1,a0
 828:	4505                	li	a0,1
 82a:	cf1ff0ef          	jal	51a <vprintf>
}
 82e:	60e2                	ld	ra,24(sp)
 830:	6442                	ld	s0,16(sp)
 832:	6125                	addi	sp,sp,96
 834:	8082                	ret

0000000000000836 <vsnprintf>:
    }
  }
}
int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
 836:	7159                	addi	sp,sp,-112
 838:	f486                	sd	ra,104(sp)
 83a:	f0a2                	sd	s0,96(sp)
 83c:	e0d2                	sd	s4,64(sp)
 83e:	1880                	addi	s0,sp,112
  struct sprintbuf b;
  b.buf = buf;
 840:	f8a43823          	sd	a0,-112(s0)
  b.n   = n;
 844:	f8b42c23          	sw	a1,-104(s0)
  b.i   = 0;

  if(n <= 0)
    return 0;
 848:	4a01                	li	s4,0
  if(n <= 0)
 84a:	2ab05263          	blez	a1,aee <vsnprintf+0x2b8>
 84e:	e8ca                	sd	s2,80(sp)
 850:	e4ce                	sd	s3,72(sp)
 852:	f062                	sd	s8,32(sp)
 854:	ec66                	sd	s9,24(sp)
 856:	e86a                	sd	s10,16(sp)
 858:	8d2a                	mv	s10,a0
 85a:	89ae                	mv	s3,a1
 85c:	8932                	mv	s2,a2
 85e:	8cb6                	mv	s9,a3
  for(i = 0; fmt[i]; i++){
 860:	00064c03          	lbu	s8,0(a2)
 864:	280c0b63          	beqz	s8,afa <vsnprintf+0x2c4>
 868:	eca6                	sd	s1,88(sp)
 86a:	fc56                	sd	s5,56(sp)
 86c:	f85a                	sd	s6,48(sp)
 86e:	f45e                	sd	s7,40(sp)
  b.i   = 0;
 870:	4a01                	li	s4,0
  for(i = 0; fmt[i]; i++){
 872:	4481                	li	s1,0
 874:	4701                	li	a4,0
  state = 0;
 876:	4b81                	li	s7,0
    } else if(state == '%'){
 878:	02500a93          	li	s5,37
        sprint_putc(b, c0);
 87c:	f9040b13          	addi	s6,s0,-112
 880:	a02d                	j	8aa <vsnprintf+0x74>
 882:	f9442e23          	sw	s4,-100(s0)
 886:	85e2                	mv	a1,s8
 888:	855a                	mv	a0,s6
 88a:	badff0ef          	jal	436 <sprint_putc>
 88e:	f9c42a03          	lw	s4,-100(s0)
 892:	a019                	j	898 <vsnprintf+0x62>
    } else if(state == '%'){
 894:	035b8363          	beq	s7,s5,8ba <vsnprintf+0x84>
  for(i = 0; fmt[i]; i++){
 898:	0014879b          	addiw	a5,s1,1
 89c:	84be                	mv	s1,a5
 89e:	873e                	mv	a4,a5
 8a0:	97ca                	add	a5,a5,s2
 8a2:	0007cc03          	lbu	s8,0(a5)
 8a6:	200c0763          	beqz	s8,ab4 <vsnprintf+0x27e>
    c0 = fmt[i] & 0xff;
 8aa:	000c079b          	sext.w	a5,s8
    if(state == 0){
 8ae:	fe0b93e3          	bnez	s7,894 <vsnprintf+0x5e>
      if(c0 == '%'){
 8b2:	fd5798e3          	bne	a5,s5,882 <vsnprintf+0x4c>
        state = '%';
 8b6:	8bbe                	mv	s7,a5
 8b8:	b7c5                	j	898 <vsnprintf+0x62>
      if(c0) c1 = fmt[i+1] & 0xff;
 8ba:	00e906b3          	add	a3,s2,a4
 8be:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
 8c2:	22060e63          	beqz	a2,afe <vsnprintf+0x2c8>
      if(c0 == 'd'){
 8c6:	06400693          	li	a3,100
 8ca:	02d78763          	beq	a5,a3,8f8 <vsnprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
 8ce:	f9478693          	addi	a3,a5,-108
 8d2:	0016b693          	seqz	a3,a3
 8d6:	f9c60593          	addi	a1,a2,-100
 8da:	e99d                	bnez	a1,910 <vsnprintf+0xda>
 8dc:	ca95                	beqz	a3,910 <vsnprintf+0xda>
        printint(-1, va_arg(ap, uint64), 10, 1); i+=1;
 8de:	008c8b93          	addi	s7,s9,8
 8e2:	4685                	li	a3,1
 8e4:	4629                	li	a2,10
 8e6:	000cb583          	ld	a1,0(s9)
 8ea:	557d                	li	a0,-1
 8ec:	b91ff0ef          	jal	47c <printint>
 8f0:	2485                	addiw	s1,s1,1
 8f2:	8cde                	mv	s9,s7
      state = 0;
 8f4:	4b81                	li	s7,0
 8f6:	b74d                	j	898 <vsnprintf+0x62>
        printint(-1, va_arg(ap, int), 10, 1);
 8f8:	008c8b93          	addi	s7,s9,8
 8fc:	4685                	li	a3,1
 8fe:	4629                	li	a2,10
 900:	000ca583          	lw	a1,0(s9)
 904:	557d                	li	a0,-1
 906:	b77ff0ef          	jal	47c <printint>
 90a:	8cde                	mv	s9,s7
      state = 0;
 90c:	4b81                	li	s7,0
 90e:	b769                	j	898 <vsnprintf+0x62>
      if(c1) c2 = fmt[i+2] & 0xff;
 910:	974a                	add	a4,a4,s2
 912:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 916:	f9460713          	addi	a4,a2,-108
 91a:	00173713          	seqz	a4,a4
 91e:	8f75                	and	a4,a4,a3
 920:	f9c58513          	addi	a0,a1,-100
 924:	1e051763          	bnez	a0,b12 <vsnprintf+0x2dc>
 928:	1e070563          	beqz	a4,b12 <vsnprintf+0x2dc>
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
 92c:	008c8b93          	addi	s7,s9,8
 930:	4685                	li	a3,1
 932:	4629                	li	a2,10
 934:	000cb583          	ld	a1,0(s9)
 938:	557d                	li	a0,-1
 93a:	b43ff0ef          	jal	47c <printint>
 93e:	2489                	addiw	s1,s1,2
 940:	8cde                	mv	s9,s7
      state = 0;
 942:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
 944:	bf91                	j	898 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint32), 10, 0);
 946:	008c8b93          	addi	s7,s9,8
 94a:	4681                	li	a3,0
 94c:	4629                	li	a2,10
 94e:	000ce583          	lwu	a1,0(s9)
 952:	557d                	li	a0,-1
 954:	b29ff0ef          	jal	47c <printint>
 958:	8cde                	mv	s9,s7
      state = 0;
 95a:	4b81                	li	s7,0
 95c:	bf35                	j	898 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 10, 0); i+=1;
 95e:	008c8b93          	addi	s7,s9,8
 962:	4681                	li	a3,0
 964:	4629                	li	a2,10
 966:	000cb583          	ld	a1,0(s9)
 96a:	557d                	li	a0,-1
 96c:	b11ff0ef          	jal	47c <printint>
 970:	2485                	addiw	s1,s1,1
 972:	8cde                	mv	s9,s7
      state = 0;
 974:	4b81                	li	s7,0
 976:	b70d                	j	898 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
 978:	008c8b93          	addi	s7,s9,8
 97c:	4681                	li	a3,0
 97e:	4629                	li	a2,10
 980:	000cb583          	ld	a1,0(s9)
 984:	557d                	li	a0,-1
 986:	af7ff0ef          	jal	47c <printint>
 98a:	2489                	addiw	s1,s1,2
 98c:	8cde                	mv	s9,s7
      state = 0;
 98e:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
 990:	b721                	j	898 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint32), 16, 0);
 992:	008c8b93          	addi	s7,s9,8
 996:	4681                	li	a3,0
 998:	4641                	li	a2,16
 99a:	000ce583          	lwu	a1,0(s9)
 99e:	557d                	li	a0,-1
 9a0:	addff0ef          	jal	47c <printint>
 9a4:	8cde                	mv	s9,s7
      state = 0;
 9a6:	4b81                	li	s7,0
 9a8:	bdc5                	j	898 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 16, 0); i+=1;
 9aa:	008c8b93          	addi	s7,s9,8
 9ae:	4681                	li	a3,0
 9b0:	4641                	li	a2,16
 9b2:	000cb583          	ld	a1,0(s9)
 9b6:	557d                	li	a0,-1
 9b8:	ac5ff0ef          	jal	47c <printint>
 9bc:	2485                	addiw	s1,s1,1
 9be:	8cde                	mv	s9,s7
      state = 0;
 9c0:	4b81                	li	s7,0
 9c2:	bdd9                	j	898 <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
 9c4:	008c8b93          	addi	s7,s9,8
 9c8:	4681                	li	a3,0
 9ca:	4641                	li	a2,16
 9cc:	000cb583          	ld	a1,0(s9)
 9d0:	557d                	li	a0,-1
 9d2:	aabff0ef          	jal	47c <printint>
 9d6:	2489                	addiw	s1,s1,2
 9d8:	8cde                	mv	s9,s7
      state = 0;
 9da:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
 9dc:	bd75                	j	898 <vsnprintf+0x62>
        uint64 x = va_arg(ap, uint64);
 9de:	87e6                	mv	a5,s9
 9e0:	008c8713          	addi	a4,s9,8
 9e4:	8cba                	mv	s9,a4
 9e6:	0007bb83          	ld	s7,0(a5)
        sprint_putc(b, '0');
 9ea:	f9442e23          	sw	s4,-100(s0)
 9ee:	f9040a13          	addi	s4,s0,-112
 9f2:	03000593          	li	a1,48
 9f6:	8552                	mv	a0,s4
 9f8:	a3fff0ef          	jal	436 <sprint_putc>
        sprint_putc(b, 'x');
 9fc:	07800593          	li	a1,120
 a00:	8552                	mv	a0,s4
 a02:	a35ff0ef          	jal	436 <sprint_putc>
 a06:	f9c42a03          	lw	s4,-100(s0)
 a0a:	4c41                	li	s8,16
          sprint_putc(b, digits[x >> (sizeof(uint64)*8 - 4)]);
 a0c:	03cbd793          	srli	a5,s7,0x3c
 a10:	00000717          	auipc	a4,0x0
 a14:	3c070713          	addi	a4,a4,960 # dd0 <digits>
 a18:	97ba                	add	a5,a5,a4
 a1a:	f9442e23          	sw	s4,-100(s0)
 a1e:	0007c583          	lbu	a1,0(a5)
 a22:	f9040513          	addi	a0,s0,-112
 a26:	a11ff0ef          	jal	436 <sprint_putc>
 a2a:	f9c42a03          	lw	s4,-100(s0)
        for(int j = 0; j < (sizeof(uint64)*2); j++, x <<= 4)
 a2e:	0b92                	slli	s7,s7,0x4
 a30:	3c7d                	addiw	s8,s8,-1
 a32:	fc0c1de3          	bnez	s8,a0c <vsnprintf+0x1d6>
      state = 0;
 a36:	4b81                	li	s7,0
 a38:	b585                	j	898 <vsnprintf+0x62>
        sprint_putc(b, va_arg(ap, uint32));
 a3a:	008c8b93          	addi	s7,s9,8
 a3e:	000cc583          	lbu	a1,0(s9)
 a42:	f9442e23          	sw	s4,-100(s0)
 a46:	f9040513          	addi	a0,s0,-112
 a4a:	9edff0ef          	jal	436 <sprint_putc>
 a4e:	f9c42a03          	lw	s4,-100(s0)
 a52:	8cde                	mv	s9,s7
      state = 0;
 a54:	4b81                	li	s7,0
 a56:	b589                	j	898 <vsnprintf+0x62>
        if((s = va_arg(ap, char*)) == 0)
 a58:	87e6                	mv	a5,s9
 a5a:	008c8713          	addi	a4,s9,8
 a5e:	8cba                	mv	s9,a4
 a60:	0007bb83          	ld	s7,0(a5)
 a64:	020b8463          	beqz	s7,a8c <vsnprintf+0x256>
        for(; *s; s++)
 a68:	000bc583          	lbu	a1,0(s7)
 a6c:	c1b1                	beqz	a1,ab0 <vsnprintf+0x27a>
          sprint_putc(b, *s);
 a6e:	f9040c13          	addi	s8,s0,-112
 a72:	f9442e23          	sw	s4,-100(s0)
 a76:	8562                	mv	a0,s8
 a78:	9bfff0ef          	jal	436 <sprint_putc>
 a7c:	f9c42a03          	lw	s4,-100(s0)
        for(; *s; s++)
 a80:	0b85                	addi	s7,s7,1
 a82:	000bc583          	lbu	a1,0(s7)
 a86:	f5f5                	bnez	a1,a72 <vsnprintf+0x23c>
      state = 0;
 a88:	4b81                	li	s7,0
 a8a:	b539                	j	898 <vsnprintf+0x62>
          s = "(null)";
 a8c:	00000b97          	auipc	s7,0x0
 a90:	33cb8b93          	addi	s7,s7,828 # dc8 <malloc+0x18c>
        for(; *s; s++)
 a94:	02800593          	li	a1,40
 a98:	bfd9                	j	a6e <vsnprintf+0x238>
        sprint_putc(b, '%');
 a9a:	f9442e23          	sw	s4,-100(s0)
 a9e:	85be                	mv	a1,a5
 aa0:	f9040513          	addi	a0,s0,-112
 aa4:	993ff0ef          	jal	436 <sprint_putc>
 aa8:	f9c42a03          	lw	s4,-100(s0)
      state = 0;
 aac:	4b81                	li	s7,0
 aae:	b3ed                	j	898 <vsnprintf+0x62>
 ab0:	4b81                	li	s7,0
 ab2:	b3dd                	j	898 <vsnprintf+0x62>

  bvprintf(&b, fmt, ap);

  // 末尾补 '\0'
  if(b.i < n)
 ab4:	033a4063          	blt	s4,s3,ad4 <vsnprintf+0x29e>
    buf[b.i] = '\0';
  else
    buf[n-1] = '\0';
 ab8:	013d07b3          	add	a5,s10,s3
 abc:	fe078fa3          	sb	zero,-1(a5)
 ac0:	64e6                	ld	s1,88(sp)
 ac2:	6946                	ld	s2,80(sp)
 ac4:	69a6                	ld	s3,72(sp)
 ac6:	7ae2                	ld	s5,56(sp)
 ac8:	7b42                	ld	s6,48(sp)
 aca:	7ba2                	ld	s7,40(sp)
 acc:	7c02                	ld	s8,32(sp)
 ace:	6ce2                	ld	s9,24(sp)
 ad0:	6d42                	ld	s10,16(sp)
 ad2:	a831                	j	aee <vsnprintf+0x2b8>
 ad4:	64e6                	ld	s1,88(sp)
 ad6:	7ae2                	ld	s5,56(sp)
 ad8:	7b42                	ld	s6,48(sp)
 ada:	7ba2                	ld	s7,40(sp)
    buf[b.i] = '\0';
 adc:	014d07b3          	add	a5,s10,s4
 ae0:	00078023          	sb	zero,0(a5)
 ae4:	6946                	ld	s2,80(sp)
 ae6:	69a6                	ld	s3,72(sp)
 ae8:	7c02                	ld	s8,32(sp)
 aea:	6ce2                	ld	s9,24(sp)
 aec:	6d42                	ld	s10,16(sp)

  return b.i;   // 返回理论写入长度（不含 '\0'）
}
 aee:	8552                	mv	a0,s4
 af0:	70a6                	ld	ra,104(sp)
 af2:	7406                	ld	s0,96(sp)
 af4:	6a06                	ld	s4,64(sp)
 af6:	6165                	addi	sp,sp,112
 af8:	8082                	ret
  b.i   = 0;
 afa:	4a01                	li	s4,0
 afc:	b7c5                	j	adc <vsnprintf+0x2a6>
      if(c0 == 'd'){
 afe:	06400713          	li	a4,100
 b02:	dee78be3          	beq	a5,a4,8f8 <vsnprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
 b06:	f9478693          	addi	a3,a5,-108
 b0a:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
 b0e:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
 b10:	4701                	li	a4,0
      } else if(c0 == 'u'){
 b12:	07500513          	li	a0,117
 b16:	e2a788e3          	beq	a5,a0,946 <vsnprintf+0x110>
      } else if(c0 == 'l' && c1 == 'u'){
 b1a:	f8b60513          	addi	a0,a2,-117
 b1e:	e119                	bnez	a0,b24 <vsnprintf+0x2ee>
 b20:	e2069fe3          	bnez	a3,95e <vsnprintf+0x128>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
 b24:	f8b58513          	addi	a0,a1,-117
 b28:	e119                	bnez	a0,b2e <vsnprintf+0x2f8>
 b2a:	e40717e3          	bnez	a4,978 <vsnprintf+0x142>
      } else if(c0 == 'x'){
 b2e:	07800513          	li	a0,120
 b32:	e6a780e3          	beq	a5,a0,992 <vsnprintf+0x15c>
      } else if(c0 == 'l' && c1 == 'x'){
 b36:	f8860613          	addi	a2,a2,-120
 b3a:	e219                	bnez	a2,b40 <vsnprintf+0x30a>
 b3c:	e60697e3          	bnez	a3,9aa <vsnprintf+0x174>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
 b40:	f8858593          	addi	a1,a1,-120
 b44:	e199                	bnez	a1,b4a <vsnprintf+0x314>
 b46:	e6071fe3          	bnez	a4,9c4 <vsnprintf+0x18e>
      } else if(c0 == 'p'){
 b4a:	07000713          	li	a4,112
 b4e:	e8e788e3          	beq	a5,a4,9de <vsnprintf+0x1a8>
      } else if(c0 == 'c'){
 b52:	06300713          	li	a4,99
 b56:	eee782e3          	beq	a5,a4,a3a <vsnprintf+0x204>
      } else if(c0 == 's'){
 b5a:	07300713          	li	a4,115
 b5e:	eee78de3          	beq	a5,a4,a58 <vsnprintf+0x222>
      } else if(c0 == '%'){
 b62:	02500713          	li	a4,37
 b66:	f2e78ae3          	beq	a5,a4,a9a <vsnprintf+0x264>
        sprint_putc(b, '%');
 b6a:	f9442e23          	sw	s4,-100(s0)
 b6e:	f9040a13          	addi	s4,s0,-112
 b72:	02500593          	li	a1,37
 b76:	8552                	mv	a0,s4
 b78:	8bfff0ef          	jal	436 <sprint_putc>
        sprint_putc(b, c0);
 b7c:	85e2                	mv	a1,s8
 b7e:	8552                	mv	a0,s4
 b80:	8b7ff0ef          	jal	436 <sprint_putc>
 b84:	f9c42a03          	lw	s4,-100(s0)
      state = 0;
 b88:	4b81                	li	s7,0
 b8a:	b339                	j	898 <vsnprintf+0x62>

0000000000000b8c <snprintf>:
int
snprintf(char *buf, int n, const char *fmt, ...)
{
 b8c:	715d                	addi	sp,sp,-80
 b8e:	ec06                	sd	ra,24(sp)
 b90:	e822                	sd	s0,16(sp)
 b92:	1000                	addi	s0,sp,32
 b94:	e414                	sd	a3,8(s0)
 b96:	e818                	sd	a4,16(s0)
 b98:	ec1c                	sd	a5,24(s0)
 b9a:	03043023          	sd	a6,32(s0)
 b9e:	03143423          	sd	a7,40(s0)
  va_list ap;
  va_start(ap, fmt);
 ba2:	00840693          	addi	a3,s0,8
 ba6:	fed43423          	sd	a3,-24(s0)
  int r = vsnprintf(buf, n, fmt, ap);
 baa:	c8dff0ef          	jal	836 <vsnprintf>
  va_end(ap);
  return r;
}
 bae:	60e2                	ld	ra,24(sp)
 bb0:	6442                	ld	s0,16(sp)
 bb2:	6161                	addi	sp,sp,80
 bb4:	8082                	ret

0000000000000bb6 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 bb6:	1141                	addi	sp,sp,-16
 bb8:	e406                	sd	ra,8(sp)
 bba:	e022                	sd	s0,0(sp)
 bbc:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
 bbe:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 bc2:	00000797          	auipc	a5,0x0
 bc6:	44e7b783          	ld	a5,1102(a5) # 1010 <freep>
 bca:	a039                	j	bd8 <free+0x22>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 bcc:	6398                	ld	a4,0(a5)
 bce:	00e7e463          	bltu	a5,a4,bd6 <free+0x20>
 bd2:	00e6ea63          	bltu	a3,a4,be6 <free+0x30>
{
 bd6:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 bd8:	fed7fae3          	bgeu	a5,a3,bcc <free+0x16>
 bdc:	6398                	ld	a4,0(a5)
 bde:	00e6e463          	bltu	a3,a4,be6 <free+0x30>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 be2:	fee7eae3          	bltu	a5,a4,bd6 <free+0x20>
      break;
  if(bp + bp->s.size == p->s.ptr){
 be6:	ff852583          	lw	a1,-8(a0)
 bea:	6390                	ld	a2,0(a5)
 bec:	02059813          	slli	a6,a1,0x20
 bf0:	01c85713          	srli	a4,a6,0x1c
 bf4:	9736                	add	a4,a4,a3
 bf6:	02e60563          	beq	a2,a4,c20 <free+0x6a>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
 bfa:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
 bfe:	4790                	lw	a2,8(a5)
 c00:	02061593          	slli	a1,a2,0x20
 c04:	01c5d713          	srli	a4,a1,0x1c
 c08:	973e                	add	a4,a4,a5
 c0a:	02e68263          	beq	a3,a4,c2e <free+0x78>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
 c0e:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 c10:	00000717          	auipc	a4,0x0
 c14:	40f73023          	sd	a5,1024(a4) # 1010 <freep>
}
 c18:	60a2                	ld	ra,8(sp)
 c1a:	6402                	ld	s0,0(sp)
 c1c:	0141                	addi	sp,sp,16
 c1e:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
 c20:	4618                	lw	a4,8(a2)
 c22:	9f2d                	addw	a4,a4,a1
 c24:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 c28:	6398                	ld	a4,0(a5)
 c2a:	6310                	ld	a2,0(a4)
 c2c:	b7f9                	j	bfa <free+0x44>
    p->s.size += bp->s.size;
 c2e:	ff852703          	lw	a4,-8(a0)
 c32:	9f31                	addw	a4,a4,a2
 c34:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 c36:	ff053683          	ld	a3,-16(a0)
 c3a:	bfd1                	j	c0e <free+0x58>

0000000000000c3c <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 c3c:	7139                	addi	sp,sp,-64
 c3e:	fc06                	sd	ra,56(sp)
 c40:	f822                	sd	s0,48(sp)
 c42:	f04a                	sd	s2,32(sp)
 c44:	ec4e                	sd	s3,24(sp)
 c46:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 c48:	02051993          	slli	s3,a0,0x20
 c4c:	0209d993          	srli	s3,s3,0x20
 c50:	09bd                	addi	s3,s3,15
 c52:	0049d993          	srli	s3,s3,0x4
 c56:	2985                	addiw	s3,s3,1
 c58:	894e                	mv	s2,s3
  if((prevp = freep) == 0){
 c5a:	00000517          	auipc	a0,0x0
 c5e:	3b653503          	ld	a0,950(a0) # 1010 <freep>
 c62:	c905                	beqz	a0,c92 <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 c64:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 c66:	4798                	lw	a4,8(a5)
 c68:	09377663          	bgeu	a4,s3,cf4 <malloc+0xb8>
 c6c:	f426                	sd	s1,40(sp)
 c6e:	e852                	sd	s4,16(sp)
 c70:	e456                	sd	s5,8(sp)
 c72:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
 c74:	8a4e                	mv	s4,s3
 c76:	6705                	lui	a4,0x1
 c78:	00e9f363          	bgeu	s3,a4,c7e <malloc+0x42>
 c7c:	6a05                	lui	s4,0x1
 c7e:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 c82:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 c86:	00000497          	auipc	s1,0x0
 c8a:	38a48493          	addi	s1,s1,906 # 1010 <freep>
  if(p == SBRK_ERROR)
 c8e:	5afd                	li	s5,-1
 c90:	a83d                	j	cce <malloc+0x92>
 c92:	f426                	sd	s1,40(sp)
 c94:	e852                	sd	s4,16(sp)
 c96:	e456                	sd	s5,8(sp)
 c98:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 c9a:	00000797          	auipc	a5,0x0
 c9e:	38678793          	addi	a5,a5,902 # 1020 <base>
 ca2:	00000717          	auipc	a4,0x0
 ca6:	36f73723          	sd	a5,878(a4) # 1010 <freep>
 caa:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 cac:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
 cb0:	b7d1                	j	c74 <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
 cb2:	6398                	ld	a4,0(a5)
 cb4:	e118                	sd	a4,0(a0)
 cb6:	a899                	j	d0c <malloc+0xd0>
  hp->s.size = nu;
 cb8:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
 cbc:	0541                	addi	a0,a0,16
 cbe:	ef9ff0ef          	jal	bb6 <free>
  return freep;
 cc2:	6088                	ld	a0,0(s1)
      if((p = morecore(nunits)) == 0)
 cc4:	c125                	beqz	a0,d24 <malloc+0xe8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 cc6:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
 cc8:	4798                	lw	a4,8(a5)
 cca:	03277163          	bgeu	a4,s2,cec <malloc+0xb0>
    if(p == freep)
 cce:	6098                	ld	a4,0(s1)
 cd0:	853e                	mv	a0,a5
 cd2:	fef71ae3          	bne	a4,a5,cc6 <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
 cd6:	8552                	mv	a0,s4
 cd8:	e72ff0ef          	jal	34a <sbrk>
  if(p == SBRK_ERROR)
 cdc:	fd551ee3          	bne	a0,s5,cb8 <malloc+0x7c>
        return 0;
 ce0:	4501                	li	a0,0
 ce2:	74a2                	ld	s1,40(sp)
 ce4:	6a42                	ld	s4,16(sp)
 ce6:	6aa2                	ld	s5,8(sp)
 ce8:	6b02                	ld	s6,0(sp)
 cea:	a03d                	j	d18 <malloc+0xdc>
 cec:	74a2                	ld	s1,40(sp)
 cee:	6a42                	ld	s4,16(sp)
 cf0:	6aa2                	ld	s5,8(sp)
 cf2:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
 cf4:	fae90fe3          	beq	s2,a4,cb2 <malloc+0x76>
        p->s.size -= nunits;
 cf8:	4137073b          	subw	a4,a4,s3
 cfc:	c798                	sw	a4,8(a5)
        p += p->s.size;
 cfe:	02071693          	slli	a3,a4,0x20
 d02:	01c6d713          	srli	a4,a3,0x1c
 d06:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 d08:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 d0c:	00000717          	auipc	a4,0x0
 d10:	30a73223          	sd	a0,772(a4) # 1010 <freep>
      return (void*)(p + 1);
 d14:	01078513          	addi	a0,a5,16
  }
}
 d18:	70e2                	ld	ra,56(sp)
 d1a:	7442                	ld	s0,48(sp)
 d1c:	7902                	ld	s2,32(sp)
 d1e:	69e2                	ld	s3,24(sp)
 d20:	6121                	addi	sp,sp,64
 d22:	8082                	ret
 d24:	74a2                	ld	s1,40(sp)
 d26:	6a42                	ld	s4,16(sp)
 d28:	6aa2                	ld	s5,8(sp)
 d2a:	6b02                	ld	s6,0(sp)
 d2c:	b7f5                	j	d18 <malloc+0xdc>
