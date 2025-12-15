
user/_sh:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <getcmd>:
  exit(0);
}

int
getcmd(char *buf, int nbuf)
{
       0:	1101                	addi	sp,sp,-32
       2:	ec06                	sd	ra,24(sp)
       4:	e822                	sd	s0,16(sp)
       6:	e426                	sd	s1,8(sp)
       8:	e04a                	sd	s2,0(sp)
       a:	1000                	addi	s0,sp,32
       c:	84aa                	mv	s1,a0
       e:	892e                	mv	s2,a1
  write(2, "$ ", 2);
      10:	4609                	li	a2,2
      12:	00001597          	auipc	a1,0x1
      16:	63e58593          	addi	a1,a1,1598 # 1650 <malloc+0x100>
      1a:	8532                	mv	a0,a2
      1c:	497000ef          	jal	cb2 <write>
  memset(buf, 0, nbuf);
      20:	864a                	mv	a2,s2
      22:	4581                	li	a1,0
      24:	8526                	mv	a0,s1
      26:	243000ef          	jal	a68 <memset>
  gets(buf, nbuf);
      2a:	85ca                	mv	a1,s2
      2c:	8526                	mv	a0,s1
      2e:	289000ef          	jal	ab6 <gets>
  if(buf[0] == 0) // EOF
      32:	0004c503          	lbu	a0,0(s1)
      36:	00153513          	seqz	a0,a0
    return -1;
  return 0;
}
      3a:	40a0053b          	negw	a0,a0
      3e:	60e2                	ld	ra,24(sp)
      40:	6442                	ld	s0,16(sp)
      42:	64a2                	ld	s1,8(sp)
      44:	6902                	ld	s2,0(sp)
      46:	6105                	addi	sp,sp,32
      48:	8082                	ret

000000000000004a <panic>:
  exit(0);
}

void
panic(char *s)
{
      4a:	1141                	addi	sp,sp,-16
      4c:	e406                	sd	ra,8(sp)
      4e:	e022                	sd	s0,0(sp)
      50:	0800                	addi	s0,sp,16
      52:	862a                	mv	a2,a0
  fprintf(2, "%s\n", s);
      54:	00001597          	auipc	a1,0x1
      58:	60c58593          	addi	a1,a1,1548 # 1660 <malloc+0x110>
      5c:	4509                	li	a0,2
      5e:	090010ef          	jal	10ee <fprintf>
  exit(1);
      62:	4505                	li	a0,1
      64:	42f000ef          	jal	c92 <exit>

0000000000000068 <fork1>:
}

int
fork1(void)
{
      68:	1141                	addi	sp,sp,-16
      6a:	e406                	sd	ra,8(sp)
      6c:	e022                	sd	s0,0(sp)
      6e:	0800                	addi	s0,sp,16
  int pid;

  pid = fork();
      70:	41b000ef          	jal	c8a <fork>
  if(pid == -1)
      74:	57fd                	li	a5,-1
      76:	00f50663          	beq	a0,a5,82 <fork1+0x1a>
    panic("fork");
  return pid;
}
      7a:	60a2                	ld	ra,8(sp)
      7c:	6402                	ld	s0,0(sp)
      7e:	0141                	addi	sp,sp,16
      80:	8082                	ret
    panic("fork");
      82:	00001517          	auipc	a0,0x1
      86:	5e650513          	addi	a0,a0,1510 # 1668 <malloc+0x118>
      8a:	fc1ff0ef          	jal	4a <panic>

000000000000008e <runcmd>:
{
      8e:	7179                	addi	sp,sp,-48
      90:	f406                	sd	ra,40(sp)
      92:	f022                	sd	s0,32(sp)
      94:	1800                	addi	s0,sp,48
  if(cmd == 0)
      96:	c115                	beqz	a0,ba <runcmd+0x2c>
      98:	ec26                	sd	s1,24(sp)
      9a:	84aa                	mv	s1,a0
  switch(cmd->type){
      9c:	4118                	lw	a4,0(a0)
      9e:	4795                	li	a5,5
      a0:	02e7e163          	bltu	a5,a4,c2 <runcmd+0x34>
      a4:	00056783          	lwu	a5,0(a0)
      a8:	078a                	slli	a5,a5,0x2
      aa:	00001717          	auipc	a4,0x1
      ae:	6d670713          	addi	a4,a4,1750 # 1780 <malloc+0x230>
      b2:	97ba                	add	a5,a5,a4
      b4:	439c                	lw	a5,0(a5)
      b6:	97ba                	add	a5,a5,a4
      b8:	8782                	jr	a5
      ba:	ec26                	sd	s1,24(sp)
    exit(1);
      bc:	4505                	li	a0,1
      be:	3d5000ef          	jal	c92 <exit>
    panic("runcmd");
      c2:	00001517          	auipc	a0,0x1
      c6:	5ae50513          	addi	a0,a0,1454 # 1670 <malloc+0x120>
      ca:	f81ff0ef          	jal	4a <panic>
    if(ecmd->argv[0] == 0)
      ce:	6508                	ld	a0,8(a0)
      d0:	c105                	beqz	a0,f0 <runcmd+0x62>
    exec(ecmd->argv[0], ecmd->argv);
      d2:	00848593          	addi	a1,s1,8
      d6:	3f5000ef          	jal	cca <exec>
    fprintf(2, "exec %s failed\n", ecmd->argv[0]);
      da:	6490                	ld	a2,8(s1)
      dc:	00001597          	auipc	a1,0x1
      e0:	59c58593          	addi	a1,a1,1436 # 1678 <malloc+0x128>
      e4:	4509                	li	a0,2
      e6:	008010ef          	jal	10ee <fprintf>
  exit(0);
      ea:	4501                	li	a0,0
      ec:	3a7000ef          	jal	c92 <exit>
      exit(1);
      f0:	4505                	li	a0,1
      f2:	3a1000ef          	jal	c92 <exit>
    close(rcmd->fd);
      f6:	5148                	lw	a0,36(a0)
      f8:	3c3000ef          	jal	cba <close>
    if(open(rcmd->file, rcmd->mode) < 0){
      fc:	508c                	lw	a1,32(s1)
      fe:	6888                	ld	a0,16(s1)
     100:	3d3000ef          	jal	cd2 <open>
     104:	00054563          	bltz	a0,10e <runcmd+0x80>
    runcmd(rcmd->cmd);
     108:	6488                	ld	a0,8(s1)
     10a:	f85ff0ef          	jal	8e <runcmd>
      fprintf(2, "open %s failed\n", rcmd->file);
     10e:	6890                	ld	a2,16(s1)
     110:	00001597          	auipc	a1,0x1
     114:	57858593          	addi	a1,a1,1400 # 1688 <malloc+0x138>
     118:	4509                	li	a0,2
     11a:	7d5000ef          	jal	10ee <fprintf>
      exit(1);
     11e:	4505                	li	a0,1
     120:	373000ef          	jal	c92 <exit>
    if(fork1() == 0)
     124:	f45ff0ef          	jal	68 <fork1>
     128:	e501                	bnez	a0,130 <runcmd+0xa2>
      runcmd(lcmd->left);
     12a:	6488                	ld	a0,8(s1)
     12c:	f63ff0ef          	jal	8e <runcmd>
    wait(0);
     130:	4501                	li	a0,0
     132:	369000ef          	jal	c9a <wait>
    runcmd(lcmd->right);
     136:	6888                	ld	a0,16(s1)
     138:	f57ff0ef          	jal	8e <runcmd>
    if(pipe(p) < 0)
     13c:	fd840513          	addi	a0,s0,-40
     140:	363000ef          	jal	ca2 <pipe>
     144:	02054763          	bltz	a0,172 <runcmd+0xe4>
    if(fork1() == 0){
     148:	f21ff0ef          	jal	68 <fork1>
     14c:	e90d                	bnez	a0,17e <runcmd+0xf0>
      close(1);
     14e:	4505                	li	a0,1
     150:	36b000ef          	jal	cba <close>
      dup(p[1]);
     154:	fdc42503          	lw	a0,-36(s0)
     158:	3b3000ef          	jal	d0a <dup>
      close(p[0]);
     15c:	fd842503          	lw	a0,-40(s0)
     160:	35b000ef          	jal	cba <close>
      close(p[1]);
     164:	fdc42503          	lw	a0,-36(s0)
     168:	353000ef          	jal	cba <close>
      runcmd(pcmd->left);
     16c:	6488                	ld	a0,8(s1)
     16e:	f21ff0ef          	jal	8e <runcmd>
      panic("pipe");
     172:	00001517          	auipc	a0,0x1
     176:	52650513          	addi	a0,a0,1318 # 1698 <malloc+0x148>
     17a:	ed1ff0ef          	jal	4a <panic>
    if(fork1() == 0){
     17e:	eebff0ef          	jal	68 <fork1>
     182:	e115                	bnez	a0,1a6 <runcmd+0x118>
      close(0);
     184:	337000ef          	jal	cba <close>
      dup(p[0]);
     188:	fd842503          	lw	a0,-40(s0)
     18c:	37f000ef          	jal	d0a <dup>
      close(p[0]);
     190:	fd842503          	lw	a0,-40(s0)
     194:	327000ef          	jal	cba <close>
      close(p[1]);
     198:	fdc42503          	lw	a0,-36(s0)
     19c:	31f000ef          	jal	cba <close>
      runcmd(pcmd->right);
     1a0:	6888                	ld	a0,16(s1)
     1a2:	eedff0ef          	jal	8e <runcmd>
    close(p[0]);
     1a6:	fd842503          	lw	a0,-40(s0)
     1aa:	311000ef          	jal	cba <close>
    close(p[1]);
     1ae:	fdc42503          	lw	a0,-36(s0)
     1b2:	309000ef          	jal	cba <close>
    wait(0);
     1b6:	4501                	li	a0,0
     1b8:	2e3000ef          	jal	c9a <wait>
    wait(0);
     1bc:	4501                	li	a0,0
     1be:	2dd000ef          	jal	c9a <wait>
    break;
     1c2:	b725                	j	ea <runcmd+0x5c>
    if(fork1() == 0)
     1c4:	ea5ff0ef          	jal	68 <fork1>
     1c8:	f20511e3          	bnez	a0,ea <runcmd+0x5c>
      runcmd(bcmd->cmd);
     1cc:	6488                	ld	a0,8(s1)
     1ce:	ec1ff0ef          	jal	8e <runcmd>

00000000000001d2 <execcmd>:
//PAGEBREAK!
// Constructors

struct cmd*
execcmd(void)
{
     1d2:	1101                	addi	sp,sp,-32
     1d4:	ec06                	sd	ra,24(sp)
     1d6:	e822                	sd	s0,16(sp)
     1d8:	e426                	sd	s1,8(sp)
     1da:	1000                	addi	s0,sp,32
  struct execcmd *cmd;

  cmd = malloc(sizeof(*cmd));
     1dc:	0a800513          	li	a0,168
     1e0:	370010ef          	jal	1550 <malloc>
     1e4:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     1e6:	0a800613          	li	a2,168
     1ea:	4581                	li	a1,0
     1ec:	07d000ef          	jal	a68 <memset>
  cmd->type = EXEC;
     1f0:	4785                	li	a5,1
     1f2:	c09c                	sw	a5,0(s1)
  return (struct cmd*)cmd;
}
     1f4:	8526                	mv	a0,s1
     1f6:	60e2                	ld	ra,24(sp)
     1f8:	6442                	ld	s0,16(sp)
     1fa:	64a2                	ld	s1,8(sp)
     1fc:	6105                	addi	sp,sp,32
     1fe:	8082                	ret

0000000000000200 <redircmd>:

struct cmd*
redircmd(struct cmd *subcmd, char *file, char *efile, int mode, int fd)
{
     200:	7139                	addi	sp,sp,-64
     202:	fc06                	sd	ra,56(sp)
     204:	f822                	sd	s0,48(sp)
     206:	f426                	sd	s1,40(sp)
     208:	f04a                	sd	s2,32(sp)
     20a:	ec4e                	sd	s3,24(sp)
     20c:	e852                	sd	s4,16(sp)
     20e:	e456                	sd	s5,8(sp)
     210:	e05a                	sd	s6,0(sp)
     212:	0080                	addi	s0,sp,64
     214:	892a                	mv	s2,a0
     216:	89ae                	mv	s3,a1
     218:	8a32                	mv	s4,a2
     21a:	8ab6                	mv	s5,a3
     21c:	8b3a                	mv	s6,a4
  struct redircmd *cmd;

  cmd = malloc(sizeof(*cmd));
     21e:	02800513          	li	a0,40
     222:	32e010ef          	jal	1550 <malloc>
     226:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     228:	02800613          	li	a2,40
     22c:	4581                	li	a1,0
     22e:	03b000ef          	jal	a68 <memset>
  cmd->type = REDIR;
     232:	4789                	li	a5,2
     234:	c09c                	sw	a5,0(s1)
  cmd->cmd = subcmd;
     236:	0124b423          	sd	s2,8(s1)
  cmd->file = file;
     23a:	0134b823          	sd	s3,16(s1)
  cmd->efile = efile;
     23e:	0144bc23          	sd	s4,24(s1)
  cmd->mode = mode;
     242:	0354a023          	sw	s5,32(s1)
  cmd->fd = fd;
     246:	0364a223          	sw	s6,36(s1)
  return (struct cmd*)cmd;
}
     24a:	8526                	mv	a0,s1
     24c:	70e2                	ld	ra,56(sp)
     24e:	7442                	ld	s0,48(sp)
     250:	74a2                	ld	s1,40(sp)
     252:	7902                	ld	s2,32(sp)
     254:	69e2                	ld	s3,24(sp)
     256:	6a42                	ld	s4,16(sp)
     258:	6aa2                	ld	s5,8(sp)
     25a:	6b02                	ld	s6,0(sp)
     25c:	6121                	addi	sp,sp,64
     25e:	8082                	ret

0000000000000260 <pipecmd>:

struct cmd*
pipecmd(struct cmd *left, struct cmd *right)
{
     260:	7179                	addi	sp,sp,-48
     262:	f406                	sd	ra,40(sp)
     264:	f022                	sd	s0,32(sp)
     266:	ec26                	sd	s1,24(sp)
     268:	e84a                	sd	s2,16(sp)
     26a:	e44e                	sd	s3,8(sp)
     26c:	1800                	addi	s0,sp,48
     26e:	892a                	mv	s2,a0
     270:	89ae                	mv	s3,a1
  struct pipecmd *cmd;

  cmd = malloc(sizeof(*cmd));
     272:	4561                	li	a0,24
     274:	2dc010ef          	jal	1550 <malloc>
     278:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     27a:	4661                	li	a2,24
     27c:	4581                	li	a1,0
     27e:	7ea000ef          	jal	a68 <memset>
  cmd->type = PIPE;
     282:	478d                	li	a5,3
     284:	c09c                	sw	a5,0(s1)
  cmd->left = left;
     286:	0124b423          	sd	s2,8(s1)
  cmd->right = right;
     28a:	0134b823          	sd	s3,16(s1)
  return (struct cmd*)cmd;
}
     28e:	8526                	mv	a0,s1
     290:	70a2                	ld	ra,40(sp)
     292:	7402                	ld	s0,32(sp)
     294:	64e2                	ld	s1,24(sp)
     296:	6942                	ld	s2,16(sp)
     298:	69a2                	ld	s3,8(sp)
     29a:	6145                	addi	sp,sp,48
     29c:	8082                	ret

000000000000029e <listcmd>:

struct cmd*
listcmd(struct cmd *left, struct cmd *right)
{
     29e:	7179                	addi	sp,sp,-48
     2a0:	f406                	sd	ra,40(sp)
     2a2:	f022                	sd	s0,32(sp)
     2a4:	ec26                	sd	s1,24(sp)
     2a6:	e84a                	sd	s2,16(sp)
     2a8:	e44e                	sd	s3,8(sp)
     2aa:	1800                	addi	s0,sp,48
     2ac:	892a                	mv	s2,a0
     2ae:	89ae                	mv	s3,a1
  struct listcmd *cmd;

  cmd = malloc(sizeof(*cmd));
     2b0:	4561                	li	a0,24
     2b2:	29e010ef          	jal	1550 <malloc>
     2b6:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     2b8:	4661                	li	a2,24
     2ba:	4581                	li	a1,0
     2bc:	7ac000ef          	jal	a68 <memset>
  cmd->type = LIST;
     2c0:	4791                	li	a5,4
     2c2:	c09c                	sw	a5,0(s1)
  cmd->left = left;
     2c4:	0124b423          	sd	s2,8(s1)
  cmd->right = right;
     2c8:	0134b823          	sd	s3,16(s1)
  return (struct cmd*)cmd;
}
     2cc:	8526                	mv	a0,s1
     2ce:	70a2                	ld	ra,40(sp)
     2d0:	7402                	ld	s0,32(sp)
     2d2:	64e2                	ld	s1,24(sp)
     2d4:	6942                	ld	s2,16(sp)
     2d6:	69a2                	ld	s3,8(sp)
     2d8:	6145                	addi	sp,sp,48
     2da:	8082                	ret

00000000000002dc <backcmd>:

struct cmd*
backcmd(struct cmd *subcmd)
{
     2dc:	1101                	addi	sp,sp,-32
     2de:	ec06                	sd	ra,24(sp)
     2e0:	e822                	sd	s0,16(sp)
     2e2:	e426                	sd	s1,8(sp)
     2e4:	e04a                	sd	s2,0(sp)
     2e6:	1000                	addi	s0,sp,32
     2e8:	892a                	mv	s2,a0
  struct backcmd *cmd;

  cmd = malloc(sizeof(*cmd));
     2ea:	4541                	li	a0,16
     2ec:	264010ef          	jal	1550 <malloc>
     2f0:	84aa                	mv	s1,a0
  memset(cmd, 0, sizeof(*cmd));
     2f2:	4641                	li	a2,16
     2f4:	4581                	li	a1,0
     2f6:	772000ef          	jal	a68 <memset>
  cmd->type = BACK;
     2fa:	4795                	li	a5,5
     2fc:	c09c                	sw	a5,0(s1)
  cmd->cmd = subcmd;
     2fe:	0124b423          	sd	s2,8(s1)
  return (struct cmd*)cmd;
}
     302:	8526                	mv	a0,s1
     304:	60e2                	ld	ra,24(sp)
     306:	6442                	ld	s0,16(sp)
     308:	64a2                	ld	s1,8(sp)
     30a:	6902                	ld	s2,0(sp)
     30c:	6105                	addi	sp,sp,32
     30e:	8082                	ret

0000000000000310 <gettoken>:
char whitespace[] = " \t\r\n\v";
char symbols[] = "<|>&;()";

int
gettoken(char **ps, char *es, char **q, char **eq)
{
     310:	7139                	addi	sp,sp,-64
     312:	fc06                	sd	ra,56(sp)
     314:	f822                	sd	s0,48(sp)
     316:	f426                	sd	s1,40(sp)
     318:	f04a                	sd	s2,32(sp)
     31a:	ec4e                	sd	s3,24(sp)
     31c:	e852                	sd	s4,16(sp)
     31e:	e456                	sd	s5,8(sp)
     320:	e05a                	sd	s6,0(sp)
     322:	0080                	addi	s0,sp,64
     324:	8a2a                	mv	s4,a0
     326:	892e                	mv	s2,a1
     328:	8ab2                	mv	s5,a2
     32a:	8b36                	mv	s6,a3
  char *s;
  int ret;

  s = *ps;
     32c:	6104                	ld	s1,0(a0)
  while(s < es && strchr(whitespace, *s))
     32e:	00002997          	auipc	s3,0x2
     332:	cda98993          	addi	s3,s3,-806 # 2008 <whitespace>
     336:	00b4fc63          	bgeu	s1,a1,34e <gettoken+0x3e>
     33a:	0004c583          	lbu	a1,0(s1)
     33e:	854e                	mv	a0,s3
     340:	74e000ef          	jal	a8e <strchr>
     344:	c509                	beqz	a0,34e <gettoken+0x3e>
    s++;
     346:	0485                	addi	s1,s1,1
  while(s < es && strchr(whitespace, *s))
     348:	fe9919e3          	bne	s2,s1,33a <gettoken+0x2a>
     34c:	84ca                	mv	s1,s2
  if(q)
     34e:	000a8463          	beqz	s5,356 <gettoken+0x46>
    *q = s;
     352:	009ab023          	sd	s1,0(s5)
  ret = *s;
     356:	0004c783          	lbu	a5,0(s1)
     35a:	00078a9b          	sext.w	s5,a5
  switch(*s){
     35e:	03c00713          	li	a4,60
     362:	06f76463          	bltu	a4,a5,3ca <gettoken+0xba>
     366:	03a00713          	li	a4,58
     36a:	00f76e63          	bltu	a4,a5,386 <gettoken+0x76>
     36e:	cf89                	beqz	a5,388 <gettoken+0x78>
     370:	02600713          	li	a4,38
     374:	00e78963          	beq	a5,a4,386 <gettoken+0x76>
     378:	fd87879b          	addiw	a5,a5,-40
     37c:	0ff7f793          	zext.b	a5,a5
     380:	4705                	li	a4,1
     382:	06f76563          	bltu	a4,a5,3ec <gettoken+0xdc>
  case '(':
  case ')':
  case ';':
  case '&':
  case '<':
    s++;
     386:	0485                	addi	s1,s1,1
    ret = 'a';
    while(s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
      s++;
    break;
  }
  if(eq)
     388:	000b0463          	beqz	s6,390 <gettoken+0x80>
    *eq = s;
     38c:	009b3023          	sd	s1,0(s6)

  while(s < es && strchr(whitespace, *s))
     390:	00002997          	auipc	s3,0x2
     394:	c7898993          	addi	s3,s3,-904 # 2008 <whitespace>
     398:	0124fc63          	bgeu	s1,s2,3b0 <gettoken+0xa0>
     39c:	0004c583          	lbu	a1,0(s1)
     3a0:	854e                	mv	a0,s3
     3a2:	6ec000ef          	jal	a8e <strchr>
     3a6:	c509                	beqz	a0,3b0 <gettoken+0xa0>
    s++;
     3a8:	0485                	addi	s1,s1,1
  while(s < es && strchr(whitespace, *s))
     3aa:	fe9919e3          	bne	s2,s1,39c <gettoken+0x8c>
     3ae:	84ca                	mv	s1,s2
  *ps = s;
     3b0:	009a3023          	sd	s1,0(s4)
  return ret;
}
     3b4:	8556                	mv	a0,s5
     3b6:	70e2                	ld	ra,56(sp)
     3b8:	7442                	ld	s0,48(sp)
     3ba:	74a2                	ld	s1,40(sp)
     3bc:	7902                	ld	s2,32(sp)
     3be:	69e2                	ld	s3,24(sp)
     3c0:	6a42                	ld	s4,16(sp)
     3c2:	6aa2                	ld	s5,8(sp)
     3c4:	6b02                	ld	s6,0(sp)
     3c6:	6121                	addi	sp,sp,64
     3c8:	8082                	ret
  switch(*s){
     3ca:	03e00713          	li	a4,62
     3ce:	00e79b63          	bne	a5,a4,3e4 <gettoken+0xd4>
    if(*s == '>'){
     3d2:	0014c703          	lbu	a4,1(s1)
     3d6:	03e00793          	li	a5,62
     3da:	04f70863          	beq	a4,a5,42a <gettoken+0x11a>
    s++;
     3de:	0485                	addi	s1,s1,1
  ret = *s;
     3e0:	8abe                	mv	s5,a5
     3e2:	b75d                	j	388 <gettoken+0x78>
  switch(*s){
     3e4:	07c00713          	li	a4,124
     3e8:	f8e78fe3          	beq	a5,a4,386 <gettoken+0x76>
    while(s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
     3ec:	00002997          	auipc	s3,0x2
     3f0:	c1c98993          	addi	s3,s3,-996 # 2008 <whitespace>
     3f4:	00002a97          	auipc	s5,0x2
     3f8:	c0ca8a93          	addi	s5,s5,-1012 # 2000 <symbols>
     3fc:	0524f163          	bgeu	s1,s2,43e <gettoken+0x12e>
     400:	0004c583          	lbu	a1,0(s1)
     404:	854e                	mv	a0,s3
     406:	688000ef          	jal	a8e <strchr>
     40a:	e51d                	bnez	a0,438 <gettoken+0x128>
     40c:	0004c583          	lbu	a1,0(s1)
     410:	8556                	mv	a0,s5
     412:	67c000ef          	jal	a8e <strchr>
     416:	ed11                	bnez	a0,432 <gettoken+0x122>
      s++;
     418:	0485                	addi	s1,s1,1
    while(s < es && !strchr(whitespace, *s) && !strchr(symbols, *s))
     41a:	fe9913e3          	bne	s2,s1,400 <gettoken+0xf0>
  if(eq)
     41e:	84ca                	mv	s1,s2
    ret = 'a';
     420:	06100a93          	li	s5,97
  if(eq)
     424:	f60b14e3          	bnez	s6,38c <gettoken+0x7c>
     428:	b761                	j	3b0 <gettoken+0xa0>
      s++;
     42a:	0489                	addi	s1,s1,2
      ret = '+';
     42c:	02b00a93          	li	s5,43
     430:	bfa1                	j	388 <gettoken+0x78>
    ret = 'a';
     432:	06100a93          	li	s5,97
     436:	bf89                	j	388 <gettoken+0x78>
     438:	06100a93          	li	s5,97
     43c:	b7b1                	j	388 <gettoken+0x78>
     43e:	06100a93          	li	s5,97
  if(eq)
     442:	f40b15e3          	bnez	s6,38c <gettoken+0x7c>
     446:	b7ad                	j	3b0 <gettoken+0xa0>

0000000000000448 <peek>:

int
peek(char **ps, char *es, char *toks)
{
     448:	7139                	addi	sp,sp,-64
     44a:	fc06                	sd	ra,56(sp)
     44c:	f822                	sd	s0,48(sp)
     44e:	f426                	sd	s1,40(sp)
     450:	f04a                	sd	s2,32(sp)
     452:	ec4e                	sd	s3,24(sp)
     454:	e852                	sd	s4,16(sp)
     456:	e456                	sd	s5,8(sp)
     458:	0080                	addi	s0,sp,64
     45a:	8a2a                	mv	s4,a0
     45c:	892e                	mv	s2,a1
     45e:	8ab2                	mv	s5,a2
  char *s;

  s = *ps;
     460:	6104                	ld	s1,0(a0)
  while(s < es && strchr(whitespace, *s))
     462:	00002997          	auipc	s3,0x2
     466:	ba698993          	addi	s3,s3,-1114 # 2008 <whitespace>
     46a:	00b4fc63          	bgeu	s1,a1,482 <peek+0x3a>
     46e:	0004c583          	lbu	a1,0(s1)
     472:	854e                	mv	a0,s3
     474:	61a000ef          	jal	a8e <strchr>
     478:	c509                	beqz	a0,482 <peek+0x3a>
    s++;
     47a:	0485                	addi	s1,s1,1
  while(s < es && strchr(whitespace, *s))
     47c:	fe9919e3          	bne	s2,s1,46e <peek+0x26>
     480:	84ca                	mv	s1,s2
  *ps = s;
     482:	009a3023          	sd	s1,0(s4)
  return *s && strchr(toks, *s);
     486:	0004c583          	lbu	a1,0(s1)
     48a:	4501                	li	a0,0
     48c:	e991                	bnez	a1,4a0 <peek+0x58>
}
     48e:	70e2                	ld	ra,56(sp)
     490:	7442                	ld	s0,48(sp)
     492:	74a2                	ld	s1,40(sp)
     494:	7902                	ld	s2,32(sp)
     496:	69e2                	ld	s3,24(sp)
     498:	6a42                	ld	s4,16(sp)
     49a:	6aa2                	ld	s5,8(sp)
     49c:	6121                	addi	sp,sp,64
     49e:	8082                	ret
  return *s && strchr(toks, *s);
     4a0:	8556                	mv	a0,s5
     4a2:	5ec000ef          	jal	a8e <strchr>
     4a6:	00a03533          	snez	a0,a0
     4aa:	b7d5                	j	48e <peek+0x46>

00000000000004ac <parseredirs>:
  return cmd;
}

struct cmd*
parseredirs(struct cmd *cmd, char **ps, char *es)
{
     4ac:	7159                	addi	sp,sp,-112
     4ae:	f486                	sd	ra,104(sp)
     4b0:	f0a2                	sd	s0,96(sp)
     4b2:	eca6                	sd	s1,88(sp)
     4b4:	e8ca                	sd	s2,80(sp)
     4b6:	e4ce                	sd	s3,72(sp)
     4b8:	e0d2                	sd	s4,64(sp)
     4ba:	fc56                	sd	s5,56(sp)
     4bc:	f85a                	sd	s6,48(sp)
     4be:	f45e                	sd	s7,40(sp)
     4c0:	f062                	sd	s8,32(sp)
     4c2:	ec66                	sd	s9,24(sp)
     4c4:	1880                	addi	s0,sp,112
     4c6:	8a2a                	mv	s4,a0
     4c8:	89ae                	mv	s3,a1
     4ca:	8932                	mv	s2,a2
  int tok;
  char *q, *eq;

  while(peek(ps, es, "<>")){
     4cc:	00001b17          	auipc	s6,0x1
     4d0:	1f4b0b13          	addi	s6,s6,500 # 16c0 <malloc+0x170>
    tok = gettoken(ps, es, 0, 0);
    if(gettoken(ps, es, &q, &eq) != 'a')
     4d4:	f9040c93          	addi	s9,s0,-112
     4d8:	f9840c13          	addi	s8,s0,-104
     4dc:	06100b93          	li	s7,97
  while(peek(ps, es, "<>")){
     4e0:	a00d                	j	502 <parseredirs+0x56>
      panic("missing file for redirection");
     4e2:	00001517          	auipc	a0,0x1
     4e6:	1be50513          	addi	a0,a0,446 # 16a0 <malloc+0x150>
     4ea:	b61ff0ef          	jal	4a <panic>
    switch(tok){
    case '<':
      cmd = redircmd(cmd, q, eq, O_RDONLY, 0);
     4ee:	4701                	li	a4,0
     4f0:	4681                	li	a3,0
     4f2:	f9043603          	ld	a2,-112(s0)
     4f6:	f9843583          	ld	a1,-104(s0)
     4fa:	8552                	mv	a0,s4
     4fc:	d05ff0ef          	jal	200 <redircmd>
     500:	8a2a                	mv	s4,a0
    switch(tok){
     502:	03c00a93          	li	s5,60
  while(peek(ps, es, "<>")){
     506:	865a                	mv	a2,s6
     508:	85ca                	mv	a1,s2
     50a:	854e                	mv	a0,s3
     50c:	f3dff0ef          	jal	448 <peek>
     510:	c135                	beqz	a0,574 <parseredirs+0xc8>
    tok = gettoken(ps, es, 0, 0);
     512:	4681                	li	a3,0
     514:	4601                	li	a2,0
     516:	85ca                	mv	a1,s2
     518:	854e                	mv	a0,s3
     51a:	df7ff0ef          	jal	310 <gettoken>
     51e:	84aa                	mv	s1,a0
    if(gettoken(ps, es, &q, &eq) != 'a')
     520:	86e6                	mv	a3,s9
     522:	8662                	mv	a2,s8
     524:	85ca                	mv	a1,s2
     526:	854e                	mv	a0,s3
     528:	de9ff0ef          	jal	310 <gettoken>
     52c:	fb751be3          	bne	a0,s7,4e2 <parseredirs+0x36>
    switch(tok){
     530:	fb548fe3          	beq	s1,s5,4ee <parseredirs+0x42>
     534:	03e00793          	li	a5,62
     538:	02f48263          	beq	s1,a5,55c <parseredirs+0xb0>
     53c:	02b00793          	li	a5,43
     540:	fcf493e3          	bne	s1,a5,506 <parseredirs+0x5a>
      break;
    case '>':
      cmd = redircmd(cmd, q, eq, O_WRONLY|O_CREATE|O_TRUNC, 1);
      break;
    case '+':  // >>
      cmd = redircmd(cmd, q, eq, O_WRONLY|O_CREATE, 1);
     544:	4705                	li	a4,1
     546:	20100693          	li	a3,513
     54a:	f9043603          	ld	a2,-112(s0)
     54e:	f9843583          	ld	a1,-104(s0)
     552:	8552                	mv	a0,s4
     554:	cadff0ef          	jal	200 <redircmd>
     558:	8a2a                	mv	s4,a0
      break;
     55a:	b765                	j	502 <parseredirs+0x56>
      cmd = redircmd(cmd, q, eq, O_WRONLY|O_CREATE|O_TRUNC, 1);
     55c:	4705                	li	a4,1
     55e:	60100693          	li	a3,1537
     562:	f9043603          	ld	a2,-112(s0)
     566:	f9843583          	ld	a1,-104(s0)
     56a:	8552                	mv	a0,s4
     56c:	c95ff0ef          	jal	200 <redircmd>
     570:	8a2a                	mv	s4,a0
      break;
     572:	bf41                	j	502 <parseredirs+0x56>
    }
  }
  return cmd;
}
     574:	8552                	mv	a0,s4
     576:	70a6                	ld	ra,104(sp)
     578:	7406                	ld	s0,96(sp)
     57a:	64e6                	ld	s1,88(sp)
     57c:	6946                	ld	s2,80(sp)
     57e:	69a6                	ld	s3,72(sp)
     580:	6a06                	ld	s4,64(sp)
     582:	7ae2                	ld	s5,56(sp)
     584:	7b42                	ld	s6,48(sp)
     586:	7ba2                	ld	s7,40(sp)
     588:	7c02                	ld	s8,32(sp)
     58a:	6ce2                	ld	s9,24(sp)
     58c:	6165                	addi	sp,sp,112
     58e:	8082                	ret

0000000000000590 <parseexec>:
  return cmd;
}

struct cmd*
parseexec(char **ps, char *es)
{
     590:	7119                	addi	sp,sp,-128
     592:	fc86                	sd	ra,120(sp)
     594:	f8a2                	sd	s0,112(sp)
     596:	f4a6                	sd	s1,104(sp)
     598:	e8d2                	sd	s4,80(sp)
     59a:	e4d6                	sd	s5,72(sp)
     59c:	0100                	addi	s0,sp,128
     59e:	8a2a                	mv	s4,a0
     5a0:	8aae                	mv	s5,a1
  char *q, *eq;
  int tok, argc;
  struct execcmd *cmd;
  struct cmd *ret;

  if(peek(ps, es, "("))
     5a2:	00001617          	auipc	a2,0x1
     5a6:	12660613          	addi	a2,a2,294 # 16c8 <malloc+0x178>
     5aa:	e9fff0ef          	jal	448 <peek>
     5ae:	e121                	bnez	a0,5ee <parseexec+0x5e>
     5b0:	f0ca                	sd	s2,96(sp)
     5b2:	ecce                	sd	s3,88(sp)
     5b4:	e0da                	sd	s6,64(sp)
     5b6:	fc5e                	sd	s7,56(sp)
     5b8:	f862                	sd	s8,48(sp)
     5ba:	f466                	sd	s9,40(sp)
     5bc:	f06a                	sd	s10,32(sp)
     5be:	ec6e                	sd	s11,24(sp)
     5c0:	892a                	mv	s2,a0
    return parseblock(ps, es);

  ret = execcmd();
     5c2:	c11ff0ef          	jal	1d2 <execcmd>
     5c6:	89aa                	mv	s3,a0
     5c8:	8daa                	mv	s11,a0
  cmd = (struct execcmd*)ret;

  argc = 0;
  ret = parseredirs(ret, ps, es);
     5ca:	8656                	mv	a2,s5
     5cc:	85d2                	mv	a1,s4
     5ce:	edfff0ef          	jal	4ac <parseredirs>
     5d2:	84aa                	mv	s1,a0
  while(!peek(ps, es, "|)&;")){
     5d4:	09a1                	addi	s3,s3,8
     5d6:	00001b17          	auipc	s6,0x1
     5da:	112b0b13          	addi	s6,s6,274 # 16e8 <malloc+0x198>
    if((tok=gettoken(ps, es, &q, &eq)) == 0)
     5de:	f8040c13          	addi	s8,s0,-128
     5e2:	f8840b93          	addi	s7,s0,-120
      break;
    if(tok != 'a')
     5e6:	06100d13          	li	s10,97
      panic("syntax");
    cmd->argv[argc] = q;
    cmd->eargv[argc] = eq;
    argc++;
    if(argc >= MAXARGS)
     5ea:	4ca9                	li	s9,10
  while(!peek(ps, es, "|)&;")){
     5ec:	a81d                	j	622 <parseexec+0x92>
    return parseblock(ps, es);
     5ee:	85d6                	mv	a1,s5
     5f0:	8552                	mv	a0,s4
     5f2:	178000ef          	jal	76a <parseblock>
     5f6:	84aa                	mv	s1,a0
    ret = parseredirs(ret, ps, es);
  }
  cmd->argv[argc] = 0;
  cmd->eargv[argc] = 0;
  return ret;
}
     5f8:	8526                	mv	a0,s1
     5fa:	70e6                	ld	ra,120(sp)
     5fc:	7446                	ld	s0,112(sp)
     5fe:	74a6                	ld	s1,104(sp)
     600:	6a46                	ld	s4,80(sp)
     602:	6aa6                	ld	s5,72(sp)
     604:	6109                	addi	sp,sp,128
     606:	8082                	ret
      panic("syntax");
     608:	00001517          	auipc	a0,0x1
     60c:	0c850513          	addi	a0,a0,200 # 16d0 <malloc+0x180>
     610:	a3bff0ef          	jal	4a <panic>
    if(argc >= MAXARGS)
     614:	09a1                	addi	s3,s3,8
    ret = parseredirs(ret, ps, es);
     616:	8656                	mv	a2,s5
     618:	85d2                	mv	a1,s4
     61a:	8526                	mv	a0,s1
     61c:	e91ff0ef          	jal	4ac <parseredirs>
     620:	84aa                	mv	s1,a0
  while(!peek(ps, es, "|)&;")){
     622:	865a                	mv	a2,s6
     624:	85d6                	mv	a1,s5
     626:	8552                	mv	a0,s4
     628:	e21ff0ef          	jal	448 <peek>
     62c:	e91d                	bnez	a0,662 <parseexec+0xd2>
    if((tok=gettoken(ps, es, &q, &eq)) == 0)
     62e:	86e2                	mv	a3,s8
     630:	865e                	mv	a2,s7
     632:	85d6                	mv	a1,s5
     634:	8552                	mv	a0,s4
     636:	cdbff0ef          	jal	310 <gettoken>
     63a:	c505                	beqz	a0,662 <parseexec+0xd2>
    if(tok != 'a')
     63c:	fda516e3          	bne	a0,s10,608 <parseexec+0x78>
    cmd->argv[argc] = q;
     640:	f8843783          	ld	a5,-120(s0)
     644:	00f9b023          	sd	a5,0(s3)
    cmd->eargv[argc] = eq;
     648:	f8043783          	ld	a5,-128(s0)
     64c:	04f9b823          	sd	a5,80(s3)
    argc++;
     650:	2905                	addiw	s2,s2,1
    if(argc >= MAXARGS)
     652:	fd9911e3          	bne	s2,s9,614 <parseexec+0x84>
      panic("too many args");
     656:	00001517          	auipc	a0,0x1
     65a:	08250513          	addi	a0,a0,130 # 16d8 <malloc+0x188>
     65e:	9edff0ef          	jal	4a <panic>
  cmd->argv[argc] = 0;
     662:	090e                	slli	s2,s2,0x3
     664:	012d87b3          	add	a5,s11,s2
     668:	0007b423          	sd	zero,8(a5)
  cmd->eargv[argc] = 0;
     66c:	0407bc23          	sd	zero,88(a5)
     670:	7906                	ld	s2,96(sp)
     672:	69e6                	ld	s3,88(sp)
     674:	6b06                	ld	s6,64(sp)
     676:	7be2                	ld	s7,56(sp)
     678:	7c42                	ld	s8,48(sp)
     67a:	7ca2                	ld	s9,40(sp)
     67c:	7d02                	ld	s10,32(sp)
     67e:	6de2                	ld	s11,24(sp)
  return ret;
     680:	bfa5                	j	5f8 <parseexec+0x68>

0000000000000682 <parsepipe>:
{
     682:	7179                	addi	sp,sp,-48
     684:	f406                	sd	ra,40(sp)
     686:	f022                	sd	s0,32(sp)
     688:	ec26                	sd	s1,24(sp)
     68a:	e84a                	sd	s2,16(sp)
     68c:	e44e                	sd	s3,8(sp)
     68e:	e052                	sd	s4,0(sp)
     690:	1800                	addi	s0,sp,48
     692:	892a                	mv	s2,a0
     694:	8a2a                	mv	s4,a0
     696:	84ae                	mv	s1,a1
  cmd = parseexec(ps, es);
     698:	ef9ff0ef          	jal	590 <parseexec>
     69c:	89aa                	mv	s3,a0
  if(peek(ps, es, "|")){
     69e:	00001617          	auipc	a2,0x1
     6a2:	05260613          	addi	a2,a2,82 # 16f0 <malloc+0x1a0>
     6a6:	85a6                	mv	a1,s1
     6a8:	854a                	mv	a0,s2
     6aa:	d9fff0ef          	jal	448 <peek>
     6ae:	e911                	bnez	a0,6c2 <parsepipe+0x40>
}
     6b0:	854e                	mv	a0,s3
     6b2:	70a2                	ld	ra,40(sp)
     6b4:	7402                	ld	s0,32(sp)
     6b6:	64e2                	ld	s1,24(sp)
     6b8:	6942                	ld	s2,16(sp)
     6ba:	69a2                	ld	s3,8(sp)
     6bc:	6a02                	ld	s4,0(sp)
     6be:	6145                	addi	sp,sp,48
     6c0:	8082                	ret
    gettoken(ps, es, 0, 0);
     6c2:	4681                	li	a3,0
     6c4:	4601                	li	a2,0
     6c6:	85a6                	mv	a1,s1
     6c8:	8552                	mv	a0,s4
     6ca:	c47ff0ef          	jal	310 <gettoken>
    cmd = pipecmd(cmd, parsepipe(ps, es));
     6ce:	85a6                	mv	a1,s1
     6d0:	8552                	mv	a0,s4
     6d2:	fb1ff0ef          	jal	682 <parsepipe>
     6d6:	85aa                	mv	a1,a0
     6d8:	854e                	mv	a0,s3
     6da:	b87ff0ef          	jal	260 <pipecmd>
     6de:	89aa                	mv	s3,a0
  return cmd;
     6e0:	bfc1                	j	6b0 <parsepipe+0x2e>

00000000000006e2 <parseline>:
{
     6e2:	7179                	addi	sp,sp,-48
     6e4:	f406                	sd	ra,40(sp)
     6e6:	f022                	sd	s0,32(sp)
     6e8:	ec26                	sd	s1,24(sp)
     6ea:	e84a                	sd	s2,16(sp)
     6ec:	e44e                	sd	s3,8(sp)
     6ee:	e052                	sd	s4,0(sp)
     6f0:	1800                	addi	s0,sp,48
     6f2:	892a                	mv	s2,a0
     6f4:	89ae                	mv	s3,a1
  cmd = parsepipe(ps, es);
     6f6:	f8dff0ef          	jal	682 <parsepipe>
     6fa:	84aa                	mv	s1,a0
  while(peek(ps, es, "&")){
     6fc:	00001a17          	auipc	s4,0x1
     700:	ffca0a13          	addi	s4,s4,-4 # 16f8 <malloc+0x1a8>
     704:	a819                	j	71a <parseline+0x38>
    gettoken(ps, es, 0, 0);
     706:	4681                	li	a3,0
     708:	4601                	li	a2,0
     70a:	85ce                	mv	a1,s3
     70c:	854a                	mv	a0,s2
     70e:	c03ff0ef          	jal	310 <gettoken>
    cmd = backcmd(cmd);
     712:	8526                	mv	a0,s1
     714:	bc9ff0ef          	jal	2dc <backcmd>
     718:	84aa                	mv	s1,a0
  while(peek(ps, es, "&")){
     71a:	8652                	mv	a2,s4
     71c:	85ce                	mv	a1,s3
     71e:	854a                	mv	a0,s2
     720:	d29ff0ef          	jal	448 <peek>
     724:	f16d                	bnez	a0,706 <parseline+0x24>
  if(peek(ps, es, ";")){
     726:	00001617          	auipc	a2,0x1
     72a:	fda60613          	addi	a2,a2,-38 # 1700 <malloc+0x1b0>
     72e:	85ce                	mv	a1,s3
     730:	854a                	mv	a0,s2
     732:	d17ff0ef          	jal	448 <peek>
     736:	e911                	bnez	a0,74a <parseline+0x68>
}
     738:	8526                	mv	a0,s1
     73a:	70a2                	ld	ra,40(sp)
     73c:	7402                	ld	s0,32(sp)
     73e:	64e2                	ld	s1,24(sp)
     740:	6942                	ld	s2,16(sp)
     742:	69a2                	ld	s3,8(sp)
     744:	6a02                	ld	s4,0(sp)
     746:	6145                	addi	sp,sp,48
     748:	8082                	ret
    gettoken(ps, es, 0, 0);
     74a:	4681                	li	a3,0
     74c:	4601                	li	a2,0
     74e:	85ce                	mv	a1,s3
     750:	854a                	mv	a0,s2
     752:	bbfff0ef          	jal	310 <gettoken>
    cmd = listcmd(cmd, parseline(ps, es));
     756:	85ce                	mv	a1,s3
     758:	854a                	mv	a0,s2
     75a:	f89ff0ef          	jal	6e2 <parseline>
     75e:	85aa                	mv	a1,a0
     760:	8526                	mv	a0,s1
     762:	b3dff0ef          	jal	29e <listcmd>
     766:	84aa                	mv	s1,a0
  return cmd;
     768:	bfc1                	j	738 <parseline+0x56>

000000000000076a <parseblock>:
{
     76a:	7179                	addi	sp,sp,-48
     76c:	f406                	sd	ra,40(sp)
     76e:	f022                	sd	s0,32(sp)
     770:	ec26                	sd	s1,24(sp)
     772:	e84a                	sd	s2,16(sp)
     774:	e44e                	sd	s3,8(sp)
     776:	1800                	addi	s0,sp,48
     778:	84aa                	mv	s1,a0
     77a:	892e                	mv	s2,a1
  if(!peek(ps, es, "("))
     77c:	00001617          	auipc	a2,0x1
     780:	f4c60613          	addi	a2,a2,-180 # 16c8 <malloc+0x178>
     784:	cc5ff0ef          	jal	448 <peek>
     788:	c539                	beqz	a0,7d6 <parseblock+0x6c>
  gettoken(ps, es, 0, 0);
     78a:	4681                	li	a3,0
     78c:	4601                	li	a2,0
     78e:	85ca                	mv	a1,s2
     790:	8526                	mv	a0,s1
     792:	b7fff0ef          	jal	310 <gettoken>
  cmd = parseline(ps, es);
     796:	85ca                	mv	a1,s2
     798:	8526                	mv	a0,s1
     79a:	f49ff0ef          	jal	6e2 <parseline>
     79e:	89aa                	mv	s3,a0
  if(!peek(ps, es, ")"))
     7a0:	00001617          	auipc	a2,0x1
     7a4:	f7860613          	addi	a2,a2,-136 # 1718 <malloc+0x1c8>
     7a8:	85ca                	mv	a1,s2
     7aa:	8526                	mv	a0,s1
     7ac:	c9dff0ef          	jal	448 <peek>
     7b0:	c90d                	beqz	a0,7e2 <parseblock+0x78>
  gettoken(ps, es, 0, 0);
     7b2:	4681                	li	a3,0
     7b4:	4601                	li	a2,0
     7b6:	85ca                	mv	a1,s2
     7b8:	8526                	mv	a0,s1
     7ba:	b57ff0ef          	jal	310 <gettoken>
  cmd = parseredirs(cmd, ps, es);
     7be:	864a                	mv	a2,s2
     7c0:	85a6                	mv	a1,s1
     7c2:	854e                	mv	a0,s3
     7c4:	ce9ff0ef          	jal	4ac <parseredirs>
}
     7c8:	70a2                	ld	ra,40(sp)
     7ca:	7402                	ld	s0,32(sp)
     7cc:	64e2                	ld	s1,24(sp)
     7ce:	6942                	ld	s2,16(sp)
     7d0:	69a2                	ld	s3,8(sp)
     7d2:	6145                	addi	sp,sp,48
     7d4:	8082                	ret
    panic("parseblock");
     7d6:	00001517          	auipc	a0,0x1
     7da:	f3250513          	addi	a0,a0,-206 # 1708 <malloc+0x1b8>
     7de:	86dff0ef          	jal	4a <panic>
    panic("syntax - missing )");
     7e2:	00001517          	auipc	a0,0x1
     7e6:	f3e50513          	addi	a0,a0,-194 # 1720 <malloc+0x1d0>
     7ea:	861ff0ef          	jal	4a <panic>

00000000000007ee <nulterminate>:

// NUL-terminate all the counted strings.
struct cmd*
nulterminate(struct cmd *cmd)
{
     7ee:	1101                	addi	sp,sp,-32
     7f0:	ec06                	sd	ra,24(sp)
     7f2:	e822                	sd	s0,16(sp)
     7f4:	e426                	sd	s1,8(sp)
     7f6:	1000                	addi	s0,sp,32
     7f8:	84aa                	mv	s1,a0
  struct execcmd *ecmd;
  struct listcmd *lcmd;
  struct pipecmd *pcmd;
  struct redircmd *rcmd;

  if(cmd == 0)
     7fa:	c131                	beqz	a0,83e <nulterminate+0x50>
    return 0;

  switch(cmd->type){
     7fc:	4118                	lw	a4,0(a0)
     7fe:	4795                	li	a5,5
     800:	02e7ef63          	bltu	a5,a4,83e <nulterminate+0x50>
     804:	00056783          	lwu	a5,0(a0)
     808:	078a                	slli	a5,a5,0x2
     80a:	00001717          	auipc	a4,0x1
     80e:	f8e70713          	addi	a4,a4,-114 # 1798 <malloc+0x248>
     812:	97ba                	add	a5,a5,a4
     814:	439c                	lw	a5,0(a5)
     816:	97ba                	add	a5,a5,a4
     818:	8782                	jr	a5
  case EXEC:
    ecmd = (struct execcmd*)cmd;
    for(i=0; ecmd->argv[i]; i++)
     81a:	651c                	ld	a5,8(a0)
     81c:	c38d                	beqz	a5,83e <nulterminate+0x50>
     81e:	01050793          	addi	a5,a0,16
      *ecmd->eargv[i] = 0;
     822:	67b8                	ld	a4,72(a5)
     824:	00070023          	sb	zero,0(a4)
    for(i=0; ecmd->argv[i]; i++)
     828:	07a1                	addi	a5,a5,8
     82a:	ff87b703          	ld	a4,-8(a5)
     82e:	fb75                	bnez	a4,822 <nulterminate+0x34>
     830:	a039                	j	83e <nulterminate+0x50>
    break;

  case REDIR:
    rcmd = (struct redircmd*)cmd;
    nulterminate(rcmd->cmd);
     832:	6508                	ld	a0,8(a0)
     834:	fbbff0ef          	jal	7ee <nulterminate>
    *rcmd->efile = 0;
     838:	6c9c                	ld	a5,24(s1)
     83a:	00078023          	sb	zero,0(a5)
    bcmd = (struct backcmd*)cmd;
    nulterminate(bcmd->cmd);
    break;
  }
  return cmd;
}
     83e:	8526                	mv	a0,s1
     840:	60e2                	ld	ra,24(sp)
     842:	6442                	ld	s0,16(sp)
     844:	64a2                	ld	s1,8(sp)
     846:	6105                	addi	sp,sp,32
     848:	8082                	ret
    nulterminate(pcmd->left);
     84a:	6508                	ld	a0,8(a0)
     84c:	fa3ff0ef          	jal	7ee <nulterminate>
    nulterminate(pcmd->right);
     850:	6888                	ld	a0,16(s1)
     852:	f9dff0ef          	jal	7ee <nulterminate>
    break;
     856:	b7e5                	j	83e <nulterminate+0x50>
    nulterminate(lcmd->left);
     858:	6508                	ld	a0,8(a0)
     85a:	f95ff0ef          	jal	7ee <nulterminate>
    nulterminate(lcmd->right);
     85e:	6888                	ld	a0,16(s1)
     860:	f8fff0ef          	jal	7ee <nulterminate>
    break;
     864:	bfe9                	j	83e <nulterminate+0x50>
    nulterminate(bcmd->cmd);
     866:	6508                	ld	a0,8(a0)
     868:	f87ff0ef          	jal	7ee <nulterminate>
    break;
     86c:	bfc9                	j	83e <nulterminate+0x50>

000000000000086e <parsecmd>:
{
     86e:	7139                	addi	sp,sp,-64
     870:	fc06                	sd	ra,56(sp)
     872:	f822                	sd	s0,48(sp)
     874:	f426                	sd	s1,40(sp)
     876:	f04a                	sd	s2,32(sp)
     878:	ec4e                	sd	s3,24(sp)
     87a:	0080                	addi	s0,sp,64
     87c:	fca43423          	sd	a0,-56(s0)
  es = s + strlen(s);
     880:	84aa                	mv	s1,a0
     882:	1ba000ef          	jal	a3c <strlen>
     886:	1502                	slli	a0,a0,0x20
     888:	9101                	srli	a0,a0,0x20
     88a:	94aa                	add	s1,s1,a0
  cmd = parseline(&s, es);
     88c:	fc840913          	addi	s2,s0,-56
     890:	85a6                	mv	a1,s1
     892:	854a                	mv	a0,s2
     894:	e4fff0ef          	jal	6e2 <parseline>
     898:	89aa                	mv	s3,a0
  peek(&s, es, "");
     89a:	00001617          	auipc	a2,0x1
     89e:	dbe60613          	addi	a2,a2,-578 # 1658 <malloc+0x108>
     8a2:	85a6                	mv	a1,s1
     8a4:	854a                	mv	a0,s2
     8a6:	ba3ff0ef          	jal	448 <peek>
  if(s != es){
     8aa:	fc843603          	ld	a2,-56(s0)
     8ae:	00961d63          	bne	a2,s1,8c8 <parsecmd+0x5a>
  nulterminate(cmd);
     8b2:	854e                	mv	a0,s3
     8b4:	f3bff0ef          	jal	7ee <nulterminate>
}
     8b8:	854e                	mv	a0,s3
     8ba:	70e2                	ld	ra,56(sp)
     8bc:	7442                	ld	s0,48(sp)
     8be:	74a2                	ld	s1,40(sp)
     8c0:	7902                	ld	s2,32(sp)
     8c2:	69e2                	ld	s3,24(sp)
     8c4:	6121                	addi	sp,sp,64
     8c6:	8082                	ret
    fprintf(2, "leftovers: %s\n", s);
     8c8:	00001597          	auipc	a1,0x1
     8cc:	e7058593          	addi	a1,a1,-400 # 1738 <malloc+0x1e8>
     8d0:	4509                	li	a0,2
     8d2:	01d000ef          	jal	10ee <fprintf>
    panic("syntax");
     8d6:	00001517          	auipc	a0,0x1
     8da:	dfa50513          	addi	a0,a0,-518 # 16d0 <malloc+0x180>
     8de:	f6cff0ef          	jal	4a <panic>

00000000000008e2 <main>:
{
     8e2:	7139                	addi	sp,sp,-64
     8e4:	fc06                	sd	ra,56(sp)
     8e6:	f822                	sd	s0,48(sp)
     8e8:	f426                	sd	s1,40(sp)
     8ea:	f04a                	sd	s2,32(sp)
     8ec:	ec4e                	sd	s3,24(sp)
     8ee:	e852                	sd	s4,16(sp)
     8f0:	e456                	sd	s5,8(sp)
     8f2:	e05a                	sd	s6,0(sp)
     8f4:	0080                	addi	s0,sp,64
  printf("sh start executing!\n");
     8f6:	00001517          	auipc	a0,0x1
     8fa:	e5250513          	addi	a0,a0,-430 # 1748 <malloc+0x1f8>
     8fe:	01b000ef          	jal	1118 <printf>
  while((fd = open("console", O_RDWR)) >= 0){
     902:	4489                	li	s1,2
     904:	00001917          	auipc	s2,0x1
     908:	e5c90913          	addi	s2,s2,-420 # 1760 <malloc+0x210>
     90c:	85a6                	mv	a1,s1
     90e:	854a                	mv	a0,s2
     910:	3c2000ef          	jal	cd2 <open>
     914:	00054663          	bltz	a0,920 <main+0x3e>
    if(fd >= 3){
     918:	fea4dae3          	bge	s1,a0,90c <main+0x2a>
      close(fd);
     91c:	39e000ef          	jal	cba <close>
  while(getcmd(buf, sizeof(buf)) >= 0){
     920:	06400993          	li	s3,100
     924:	00001917          	auipc	s2,0x1
     928:	6fc90913          	addi	s2,s2,1788 # 2020 <buf.0>
    if (*cmd == '\n') // is a blank command
     92c:	4a29                	li	s4,10
    if(cmd[0] == 'c' && cmd[1] == 'd' && cmd[2] == ' '){
     92e:	06300a93          	li	s5,99
     932:	02000b13          	li	s6,32
     936:	a039                	j	944 <main+0x62>
      if(fork1() == 0)
     938:	f30ff0ef          	jal	68 <fork1>
     93c:	c941                	beqz	a0,9cc <main+0xea>
      wait(0);
     93e:	4501                	li	a0,0
     940:	35a000ef          	jal	c9a <wait>
  while(getcmd(buf, sizeof(buf)) >= 0){
     944:	85ce                	mv	a1,s3
     946:	854a                	mv	a0,s2
     948:	eb8ff0ef          	jal	0 <getcmd>
     94c:	08054563          	bltz	a0,9d6 <main+0xf4>
    while (*cmd == ' ' || *cmd == '\t')
     950:	00094783          	lbu	a5,0(s2)
     954:	fe078713          	addi	a4,a5,-32
     958:	cb01                	beqz	a4,968 <main+0x86>
     95a:	ff778713          	addi	a4,a5,-9
    char *cmd = buf;
     95e:	00001497          	auipc	s1,0x1
     962:	6c248493          	addi	s1,s1,1730 # 2020 <buf.0>
    while (*cmd == ' ' || *cmd == '\t')
     966:	ef11                	bnez	a4,982 <main+0xa0>
    char *cmd = buf;
     968:	00001497          	auipc	s1,0x1
     96c:	6b848493          	addi	s1,s1,1720 # 2020 <buf.0>
      cmd++;
     970:	0485                	addi	s1,s1,1
    while (*cmd == ' ' || *cmd == '\t')
     972:	0004c783          	lbu	a5,0(s1)
     976:	fe078713          	addi	a4,a5,-32
     97a:	db7d                	beqz	a4,970 <main+0x8e>
     97c:	ff778713          	addi	a4,a5,-9
     980:	db65                	beqz	a4,970 <main+0x8e>
    if (*cmd == '\n') // is a blank command
     982:	fd4781e3          	beq	a5,s4,944 <main+0x62>
    if(cmd[0] == 'c' && cmd[1] == 'd' && cmd[2] == ' '){
     986:	fb5799e3          	bne	a5,s5,938 <main+0x56>
     98a:	0014c783          	lbu	a5,1(s1)
     98e:	fb3795e3          	bne	a5,s3,938 <main+0x56>
     992:	0024c783          	lbu	a5,2(s1)
     996:	fb6791e3          	bne	a5,s6,938 <main+0x56>
      cmd[strlen(cmd)-1] = 0;  // chop \n
     99a:	8526                	mv	a0,s1
     99c:	0a0000ef          	jal	a3c <strlen>
     9a0:	fff5079b          	addiw	a5,a0,-1
     9a4:	1782                	slli	a5,a5,0x20
     9a6:	9381                	srli	a5,a5,0x20
     9a8:	97a6                	add	a5,a5,s1
     9aa:	00078023          	sb	zero,0(a5)
      if(chdir(cmd+3) < 0)
     9ae:	048d                	addi	s1,s1,3
     9b0:	8526                	mv	a0,s1
     9b2:	350000ef          	jal	d02 <chdir>
     9b6:	f80557e3          	bgez	a0,944 <main+0x62>
        fprintf(2, "cannot cd %s\n", cmd+3);
     9ba:	8626                	mv	a2,s1
     9bc:	00001597          	auipc	a1,0x1
     9c0:	dac58593          	addi	a1,a1,-596 # 1768 <malloc+0x218>
     9c4:	4509                	li	a0,2
     9c6:	728000ef          	jal	10ee <fprintf>
     9ca:	bfad                	j	944 <main+0x62>
        runcmd(parsecmd(cmd));
     9cc:	8526                	mv	a0,s1
     9ce:	ea1ff0ef          	jal	86e <parsecmd>
     9d2:	ebcff0ef          	jal	8e <runcmd>
  exit(0);
     9d6:	4501                	li	a0,0
     9d8:	2ba000ef          	jal	c92 <exit>

00000000000009dc <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
     9dc:	1141                	addi	sp,sp,-16
     9de:	e406                	sd	ra,8(sp)
     9e0:	e022                	sd	s0,0(sp)
     9e2:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
     9e4:	effff0ef          	jal	8e2 <main>
  exit(r);
     9e8:	2aa000ef          	jal	c92 <exit>

00000000000009ec <strcpy>:
}

char*
strcpy(char *s, const char *t)
{
     9ec:	1141                	addi	sp,sp,-16
     9ee:	e406                	sd	ra,8(sp)
     9f0:	e022                	sd	s0,0(sp)
     9f2:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
     9f4:	87aa                	mv	a5,a0
     9f6:	0585                	addi	a1,a1,1
     9f8:	0785                	addi	a5,a5,1
     9fa:	fff5c703          	lbu	a4,-1(a1)
     9fe:	fee78fa3          	sb	a4,-1(a5)
     a02:	fb75                	bnez	a4,9f6 <strcpy+0xa>
    ;
  return os;
}
     a04:	60a2                	ld	ra,8(sp)
     a06:	6402                	ld	s0,0(sp)
     a08:	0141                	addi	sp,sp,16
     a0a:	8082                	ret

0000000000000a0c <strcmp>:

int
strcmp(const char *p, const char *q)
{
     a0c:	1141                	addi	sp,sp,-16
     a0e:	e406                	sd	ra,8(sp)
     a10:	e022                	sd	s0,0(sp)
     a12:	0800                	addi	s0,sp,16
  while(*p && *p == *q)
     a14:	00054783          	lbu	a5,0(a0)
     a18:	cb91                	beqz	a5,a2c <strcmp+0x20>
     a1a:	0005c703          	lbu	a4,0(a1)
     a1e:	00f71763          	bne	a4,a5,a2c <strcmp+0x20>
    p++, q++;
     a22:	0505                	addi	a0,a0,1
     a24:	0585                	addi	a1,a1,1
  while(*p && *p == *q)
     a26:	00054783          	lbu	a5,0(a0)
     a2a:	fbe5                	bnez	a5,a1a <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
     a2c:	0005c503          	lbu	a0,0(a1)
}
     a30:	40a7853b          	subw	a0,a5,a0
     a34:	60a2                	ld	ra,8(sp)
     a36:	6402                	ld	s0,0(sp)
     a38:	0141                	addi	sp,sp,16
     a3a:	8082                	ret

0000000000000a3c <strlen>:

uint
strlen(const char *s)
{
     a3c:	1141                	addi	sp,sp,-16
     a3e:	e406                	sd	ra,8(sp)
     a40:	e022                	sd	s0,0(sp)
     a42:	0800                	addi	s0,sp,16
  int n;

  for(n = 0; s[n]; n++)
     a44:	00054783          	lbu	a5,0(a0)
     a48:	cf91                	beqz	a5,a64 <strlen+0x28>
     a4a:	00150793          	addi	a5,a0,1
     a4e:	86be                	mv	a3,a5
     a50:	0785                	addi	a5,a5,1
     a52:	fff7c703          	lbu	a4,-1(a5)
     a56:	ff65                	bnez	a4,a4e <strlen+0x12>
     a58:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
     a5c:	60a2                	ld	ra,8(sp)
     a5e:	6402                	ld	s0,0(sp)
     a60:	0141                	addi	sp,sp,16
     a62:	8082                	ret
  for(n = 0; s[n]; n++)
     a64:	4501                	li	a0,0
     a66:	bfdd                	j	a5c <strlen+0x20>

0000000000000a68 <memset>:

void*
memset(void *dst, int c, uint n)
{
     a68:	1141                	addi	sp,sp,-16
     a6a:	e406                	sd	ra,8(sp)
     a6c:	e022                	sd	s0,0(sp)
     a6e:	0800                	addi	s0,sp,16
  char *cdst = (char *) dst;
  int i;
  for(i = 0; i < n; i++){
     a70:	ca19                	beqz	a2,a86 <memset+0x1e>
     a72:	87aa                	mv	a5,a0
     a74:	1602                	slli	a2,a2,0x20
     a76:	9201                	srli	a2,a2,0x20
     a78:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
     a7c:	00b78023          	sb	a1,0(a5)
  for(i = 0; i < n; i++){
     a80:	0785                	addi	a5,a5,1
     a82:	fee79de3          	bne	a5,a4,a7c <memset+0x14>
  }
  return dst;
}
     a86:	60a2                	ld	ra,8(sp)
     a88:	6402                	ld	s0,0(sp)
     a8a:	0141                	addi	sp,sp,16
     a8c:	8082                	ret

0000000000000a8e <strchr>:

char*
strchr(const char *s, char c)
{
     a8e:	1141                	addi	sp,sp,-16
     a90:	e406                	sd	ra,8(sp)
     a92:	e022                	sd	s0,0(sp)
     a94:	0800                	addi	s0,sp,16
  for(; *s; s++)
     a96:	00054783          	lbu	a5,0(a0)
     a9a:	cf81                	beqz	a5,ab2 <strchr+0x24>
    if(*s == c)
     a9c:	00f58763          	beq	a1,a5,aaa <strchr+0x1c>
  for(; *s; s++)
     aa0:	0505                	addi	a0,a0,1
     aa2:	00054783          	lbu	a5,0(a0)
     aa6:	fbfd                	bnez	a5,a9c <strchr+0xe>
      return (char*)s;
  return 0;
     aa8:	4501                	li	a0,0
}
     aaa:	60a2                	ld	ra,8(sp)
     aac:	6402                	ld	s0,0(sp)
     aae:	0141                	addi	sp,sp,16
     ab0:	8082                	ret
  return 0;
     ab2:	4501                	li	a0,0
     ab4:	bfdd                	j	aaa <strchr+0x1c>

0000000000000ab6 <gets>:

char*
gets(char *buf, int max)
{
     ab6:	711d                	addi	sp,sp,-96
     ab8:	ec86                	sd	ra,88(sp)
     aba:	e8a2                	sd	s0,80(sp)
     abc:	e4a6                	sd	s1,72(sp)
     abe:	e0ca                	sd	s2,64(sp)
     ac0:	fc4e                	sd	s3,56(sp)
     ac2:	f852                	sd	s4,48(sp)
     ac4:	f456                	sd	s5,40(sp)
     ac6:	f05a                	sd	s6,32(sp)
     ac8:	ec5e                	sd	s7,24(sp)
     aca:	e862                	sd	s8,16(sp)
     acc:	1080                	addi	s0,sp,96
     ace:	8baa                	mv	s7,a0
     ad0:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
     ad2:	892a                	mv	s2,a0
     ad4:	4481                	li	s1,0
    cc = read(0, &c, 1);
     ad6:	faf40b13          	addi	s6,s0,-81
     ada:	4a85                	li	s5,1
  for(i=0; i+1 < max; ){
     adc:	8c26                	mv	s8,s1
     ade:	0014899b          	addiw	s3,s1,1
     ae2:	84ce                	mv	s1,s3
     ae4:	0349d463          	bge	s3,s4,b0c <gets+0x56>
    cc = read(0, &c, 1);
     ae8:	8656                	mv	a2,s5
     aea:	85da                	mv	a1,s6
     aec:	4501                	li	a0,0
     aee:	1bc000ef          	jal	caa <read>
    if(cc < 1)
     af2:	00a05d63          	blez	a0,b0c <gets+0x56>
      break;
    buf[i++] = c;
     af6:	faf44783          	lbu	a5,-81(s0)
     afa:	00f90023          	sb	a5,0(s2)
    if(c == '\n' || c == '\r')
     afe:	0905                	addi	s2,s2,1
     b00:	ff678713          	addi	a4,a5,-10
     b04:	c319                	beqz	a4,b0a <gets+0x54>
     b06:	17cd                	addi	a5,a5,-13
     b08:	fbf1                	bnez	a5,adc <gets+0x26>
    buf[i++] = c;
     b0a:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
     b0c:	9c5e                	add	s8,s8,s7
     b0e:	000c0023          	sb	zero,0(s8)
  return buf;
}
     b12:	855e                	mv	a0,s7
     b14:	60e6                	ld	ra,88(sp)
     b16:	6446                	ld	s0,80(sp)
     b18:	64a6                	ld	s1,72(sp)
     b1a:	6906                	ld	s2,64(sp)
     b1c:	79e2                	ld	s3,56(sp)
     b1e:	7a42                	ld	s4,48(sp)
     b20:	7aa2                	ld	s5,40(sp)
     b22:	7b02                	ld	s6,32(sp)
     b24:	6be2                	ld	s7,24(sp)
     b26:	6c42                	ld	s8,16(sp)
     b28:	6125                	addi	sp,sp,96
     b2a:	8082                	ret

0000000000000b2c <stat>:

int
stat(const char *n, struct stat *st)
{
     b2c:	1101                	addi	sp,sp,-32
     b2e:	ec06                	sd	ra,24(sp)
     b30:	e822                	sd	s0,16(sp)
     b32:	e04a                	sd	s2,0(sp)
     b34:	1000                	addi	s0,sp,32
     b36:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
     b38:	4581                	li	a1,0
     b3a:	198000ef          	jal	cd2 <open>
  if(fd < 0)
     b3e:	02054263          	bltz	a0,b62 <stat+0x36>
     b42:	e426                	sd	s1,8(sp)
     b44:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
     b46:	85ca                	mv	a1,s2
     b48:	1a2000ef          	jal	cea <fstat>
     b4c:	892a                	mv	s2,a0
  close(fd);
     b4e:	8526                	mv	a0,s1
     b50:	16a000ef          	jal	cba <close>
  return r;
     b54:	64a2                	ld	s1,8(sp)
}
     b56:	854a                	mv	a0,s2
     b58:	60e2                	ld	ra,24(sp)
     b5a:	6442                	ld	s0,16(sp)
     b5c:	6902                	ld	s2,0(sp)
     b5e:	6105                	addi	sp,sp,32
     b60:	8082                	ret
    return -1;
     b62:	57fd                	li	a5,-1
     b64:	893e                	mv	s2,a5
     b66:	bfc5                	j	b56 <stat+0x2a>

0000000000000b68 <atoi>:

int
atoi(const char *s)
{
     b68:	1141                	addi	sp,sp,-16
     b6a:	e406                	sd	ra,8(sp)
     b6c:	e022                	sd	s0,0(sp)
     b6e:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
     b70:	00054683          	lbu	a3,0(a0)
     b74:	fd06879b          	addiw	a5,a3,-48
     b78:	0ff7f793          	zext.b	a5,a5
     b7c:	4625                	li	a2,9
     b7e:	02f66963          	bltu	a2,a5,bb0 <atoi+0x48>
     b82:	872a                	mv	a4,a0
  n = 0;
     b84:	4501                	li	a0,0
    n = n*10 + *s++ - '0';
     b86:	0705                	addi	a4,a4,1
     b88:	0025179b          	slliw	a5,a0,0x2
     b8c:	9fa9                	addw	a5,a5,a0
     b8e:	0017979b          	slliw	a5,a5,0x1
     b92:	9fb5                	addw	a5,a5,a3
     b94:	fd07851b          	addiw	a0,a5,-48
  while('0' <= *s && *s <= '9')
     b98:	00074683          	lbu	a3,0(a4)
     b9c:	fd06879b          	addiw	a5,a3,-48
     ba0:	0ff7f793          	zext.b	a5,a5
     ba4:	fef671e3          	bgeu	a2,a5,b86 <atoi+0x1e>
  return n;
}
     ba8:	60a2                	ld	ra,8(sp)
     baa:	6402                	ld	s0,0(sp)
     bac:	0141                	addi	sp,sp,16
     bae:	8082                	ret
  n = 0;
     bb0:	4501                	li	a0,0
     bb2:	bfdd                	j	ba8 <atoi+0x40>

0000000000000bb4 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
     bb4:	1141                	addi	sp,sp,-16
     bb6:	e406                	sd	ra,8(sp)
     bb8:	e022                	sd	s0,0(sp)
     bba:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
     bbc:	02b57563          	bgeu	a0,a1,be6 <memmove+0x32>
    while(n-- > 0)
     bc0:	00c05f63          	blez	a2,bde <memmove+0x2a>
     bc4:	1602                	slli	a2,a2,0x20
     bc6:	9201                	srli	a2,a2,0x20
     bc8:	00c507b3          	add	a5,a0,a2
  dst = vdst;
     bcc:	872a                	mv	a4,a0
      *dst++ = *src++;
     bce:	0585                	addi	a1,a1,1
     bd0:	0705                	addi	a4,a4,1
     bd2:	fff5c683          	lbu	a3,-1(a1)
     bd6:	fed70fa3          	sb	a3,-1(a4)
    while(n-- > 0)
     bda:	fee79ae3          	bne	a5,a4,bce <memmove+0x1a>
    src += n;
    while(n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
     bde:	60a2                	ld	ra,8(sp)
     be0:	6402                	ld	s0,0(sp)
     be2:	0141                	addi	sp,sp,16
     be4:	8082                	ret
    while(n-- > 0)
     be6:	fec05ce3          	blez	a2,bde <memmove+0x2a>
    dst += n;
     bea:	00c50733          	add	a4,a0,a2
    src += n;
     bee:	95b2                	add	a1,a1,a2
     bf0:	fff6079b          	addiw	a5,a2,-1
     bf4:	1782                	slli	a5,a5,0x20
     bf6:	9381                	srli	a5,a5,0x20
     bf8:	fff7c793          	not	a5,a5
     bfc:	97ba                	add	a5,a5,a4
      *--dst = *--src;
     bfe:	15fd                	addi	a1,a1,-1
     c00:	177d                	addi	a4,a4,-1
     c02:	0005c683          	lbu	a3,0(a1)
     c06:	00d70023          	sb	a3,0(a4)
    while(n-- > 0)
     c0a:	fef71ae3          	bne	a4,a5,bfe <memmove+0x4a>
     c0e:	bfc1                	j	bde <memmove+0x2a>

0000000000000c10 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
     c10:	1141                	addi	sp,sp,-16
     c12:	e406                	sd	ra,8(sp)
     c14:	e022                	sd	s0,0(sp)
     c16:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
     c18:	c61d                	beqz	a2,c46 <memcmp+0x36>
     c1a:	1602                	slli	a2,a2,0x20
     c1c:	9201                	srli	a2,a2,0x20
     c1e:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
     c22:	00054783          	lbu	a5,0(a0)
     c26:	0005c703          	lbu	a4,0(a1)
     c2a:	00e79863          	bne	a5,a4,c3a <memcmp+0x2a>
      return *p1 - *p2;
    }
    p1++;
     c2e:	0505                	addi	a0,a0,1
    p2++;
     c30:	0585                	addi	a1,a1,1
  while (n-- > 0) {
     c32:	fed518e3          	bne	a0,a3,c22 <memcmp+0x12>
  }
  return 0;
     c36:	4501                	li	a0,0
     c38:	a019                	j	c3e <memcmp+0x2e>
      return *p1 - *p2;
     c3a:	40e7853b          	subw	a0,a5,a4
}
     c3e:	60a2                	ld	ra,8(sp)
     c40:	6402                	ld	s0,0(sp)
     c42:	0141                	addi	sp,sp,16
     c44:	8082                	ret
  return 0;
     c46:	4501                	li	a0,0
     c48:	bfdd                	j	c3e <memcmp+0x2e>

0000000000000c4a <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
     c4a:	1141                	addi	sp,sp,-16
     c4c:	e406                	sd	ra,8(sp)
     c4e:	e022                	sd	s0,0(sp)
     c50:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
     c52:	f63ff0ef          	jal	bb4 <memmove>
}
     c56:	60a2                	ld	ra,8(sp)
     c58:	6402                	ld	s0,0(sp)
     c5a:	0141                	addi	sp,sp,16
     c5c:	8082                	ret

0000000000000c5e <sbrk>:

char *
sbrk(int n) {
     c5e:	1141                	addi	sp,sp,-16
     c60:	e406                	sd	ra,8(sp)
     c62:	e022                	sd	s0,0(sp)
     c64:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
     c66:	4585                	li	a1,1
     c68:	0b2000ef          	jal	d1a <sys_sbrk>
}
     c6c:	60a2                	ld	ra,8(sp)
     c6e:	6402                	ld	s0,0(sp)
     c70:	0141                	addi	sp,sp,16
     c72:	8082                	ret

0000000000000c74 <sbrklazy>:

char *
sbrklazy(int n) {
     c74:	1141                	addi	sp,sp,-16
     c76:	e406                	sd	ra,8(sp)
     c78:	e022                	sd	s0,0(sp)
     c7a:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
     c7c:	4589                	li	a1,2
     c7e:	09c000ef          	jal	d1a <sys_sbrk>
}
     c82:	60a2                	ld	ra,8(sp)
     c84:	6402                	ld	s0,0(sp)
     c86:	0141                	addi	sp,sp,16
     c88:	8082                	ret

0000000000000c8a <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
     c8a:	4885                	li	a7,1
 ecall
     c8c:	00000073          	ecall
 ret
     c90:	8082                	ret

0000000000000c92 <exit>:
.global exit
exit:
 li a7, SYS_exit
     c92:	4889                	li	a7,2
 ecall
     c94:	00000073          	ecall
 ret
     c98:	8082                	ret

0000000000000c9a <wait>:
.global wait
wait:
 li a7, SYS_wait
     c9a:	488d                	li	a7,3
 ecall
     c9c:	00000073          	ecall
 ret
     ca0:	8082                	ret

0000000000000ca2 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
     ca2:	4891                	li	a7,4
 ecall
     ca4:	00000073          	ecall
 ret
     ca8:	8082                	ret

0000000000000caa <read>:
.global read
read:
 li a7, SYS_read
     caa:	4895                	li	a7,5
 ecall
     cac:	00000073          	ecall
 ret
     cb0:	8082                	ret

0000000000000cb2 <write>:
.global write
write:
 li a7, SYS_write
     cb2:	48c1                	li	a7,16
 ecall
     cb4:	00000073          	ecall
 ret
     cb8:	8082                	ret

0000000000000cba <close>:
.global close
close:
 li a7, SYS_close
     cba:	48d5                	li	a7,21
 ecall
     cbc:	00000073          	ecall
 ret
     cc0:	8082                	ret

0000000000000cc2 <kill>:
.global kill
kill:
 li a7, SYS_kill
     cc2:	4899                	li	a7,6
 ecall
     cc4:	00000073          	ecall
 ret
     cc8:	8082                	ret

0000000000000cca <exec>:
.global exec
exec:
 li a7, SYS_exec
     cca:	489d                	li	a7,7
 ecall
     ccc:	00000073          	ecall
 ret
     cd0:	8082                	ret

0000000000000cd2 <open>:
.global open
open:
 li a7, SYS_open
     cd2:	48bd                	li	a7,15
 ecall
     cd4:	00000073          	ecall
 ret
     cd8:	8082                	ret

0000000000000cda <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
     cda:	48c5                	li	a7,17
 ecall
     cdc:	00000073          	ecall
 ret
     ce0:	8082                	ret

0000000000000ce2 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
     ce2:	48c9                	li	a7,18
 ecall
     ce4:	00000073          	ecall
 ret
     ce8:	8082                	ret

0000000000000cea <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
     cea:	48a1                	li	a7,8
 ecall
     cec:	00000073          	ecall
 ret
     cf0:	8082                	ret

0000000000000cf2 <link>:
.global link
link:
 li a7, SYS_link
     cf2:	48cd                	li	a7,19
 ecall
     cf4:	00000073          	ecall
 ret
     cf8:	8082                	ret

0000000000000cfa <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
     cfa:	48d1                	li	a7,20
 ecall
     cfc:	00000073          	ecall
 ret
     d00:	8082                	ret

0000000000000d02 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
     d02:	48a5                	li	a7,9
 ecall
     d04:	00000073          	ecall
 ret
     d08:	8082                	ret

0000000000000d0a <dup>:
.global dup
dup:
 li a7, SYS_dup
     d0a:	48a9                	li	a7,10
 ecall
     d0c:	00000073          	ecall
 ret
     d10:	8082                	ret

0000000000000d12 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
     d12:	48ad                	li	a7,11
 ecall
     d14:	00000073          	ecall
 ret
     d18:	8082                	ret

0000000000000d1a <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
     d1a:	48b1                	li	a7,12
 ecall
     d1c:	00000073          	ecall
 ret
     d20:	8082                	ret

0000000000000d22 <pause>:
.global pause
pause:
 li a7, SYS_pause
     d22:	48b5                	li	a7,13
 ecall
     d24:	00000073          	ecall
 ret
     d28:	8082                	ret

0000000000000d2a <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
     d2a:	48b9                	li	a7,14
 ecall
     d2c:	00000073          	ecall
 ret
     d30:	8082                	ret

0000000000000d32 <user_printf>:
.global user_printf
user_printf:
 li a7, SYS_user_printf
     d32:	48d9                	li	a7,22
 ecall
     d34:	00000073          	ecall
 ret
     d38:	8082                	ret

0000000000000d3a <get_time>:
.global get_time
get_time:
 li a7, SYS_get_time
     d3a:	48dd                	li	a7,23
 ecall
     d3c:	00000073          	ecall
 ret
     d40:	8082                	ret

0000000000000d42 <crashlog>:
.global crashlog
crashlog:
 li a7, SYS_crashlog
     d42:	48e1                	li	a7,24
 ecall
     d44:	00000073          	ecall
 ret
     d48:	8082                	ret

0000000000000d4a <sprint_putc>:

// 专用 putc，用于替换原本写入 fd 的 putc。
// 注意：不会写超过 n-1 的部分（留出 '\0'）。
static void
sprint_putc(struct sprintbuf *b, char c)
{
     d4a:	1141                	addi	sp,sp,-16
     d4c:	e406                	sd	ra,8(sp)
     d4e:	e022                	sd	s0,0(sp)
     d50:	0800                	addi	s0,sp,16
  if(b->i < b->n - 1){
     d52:	4558                	lw	a4,12(a0)
     d54:	451c                	lw	a5,8(a0)
     d56:	37fd                	addiw	a5,a5,-1
     d58:	00f75663          	bge	a4,a5,d64 <sprint_putc+0x1a>
    b->buf[b->i] = c;
     d5c:	611c                	ld	a5,0(a0)
     d5e:	97ba                	add	a5,a5,a4
     d60:	00b78023          	sb	a1,0(a5)
  }
  b->i += 1; // 逻辑长度永远会递增（用于返回值）
     d64:	455c                	lw	a5,12(a0)
     d66:	2785                	addiw	a5,a5,1
     d68:	c55c                	sw	a5,12(a0)
}
     d6a:	60a2                	ld	ra,8(sp)
     d6c:	6402                	ld	s0,0(sp)
     d6e:	0141                	addi	sp,sp,16
     d70:	8082                	ret

0000000000000d72 <putc>:
{
     d72:	1101                	addi	sp,sp,-32
     d74:	ec06                	sd	ra,24(sp)
     d76:	e822                	sd	s0,16(sp)
     d78:	1000                	addi	s0,sp,32
     d7a:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
     d7e:	4605                	li	a2,1
     d80:	fef40593          	addi	a1,s0,-17
     d84:	f2fff0ef          	jal	cb2 <write>
}
     d88:	60e2                	ld	ra,24(sp)
     d8a:	6442                	ld	s0,16(sp)
     d8c:	6105                	addi	sp,sp,32
     d8e:	8082                	ret

0000000000000d90 <printint>:
{
     d90:	715d                	addi	sp,sp,-80
     d92:	e486                	sd	ra,72(sp)
     d94:	e0a2                	sd	s0,64(sp)
     d96:	f84a                	sd	s2,48(sp)
     d98:	f44e                	sd	s3,40(sp)
     d9a:	0880                	addi	s0,sp,80
     d9c:	892a                	mv	s2,a0
  if(sgn && xx < 0){
     d9e:	c6d1                	beqz	a3,e2a <printint+0x9a>
     da0:	0805d563          	bgez	a1,e2a <printint+0x9a>
    x = -xx;
     da4:	40b005b3          	neg	a1,a1
    neg = 1;
     da8:	4305                	li	t1,1
  i = 0;
     daa:	fb840993          	addi	s3,s0,-72
  neg = 0;
     dae:	86ce                	mv	a3,s3
  i = 0;
     db0:	4701                	li	a4,0
    buf[i++] = digits[x % base];
     db2:	00001817          	auipc	a6,0x1
     db6:	9fe80813          	addi	a6,a6,-1538 # 17b0 <digits>
     dba:	88ba                	mv	a7,a4
     dbc:	0017051b          	addiw	a0,a4,1
     dc0:	872a                	mv	a4,a0
     dc2:	02c5f7b3          	remu	a5,a1,a2
     dc6:	97c2                	add	a5,a5,a6
     dc8:	0007c783          	lbu	a5,0(a5)
     dcc:	00f68023          	sb	a5,0(a3)
  }while((x /= base) != 0);
     dd0:	87ae                	mv	a5,a1
     dd2:	02c5d5b3          	divu	a1,a1,a2
     dd6:	0685                	addi	a3,a3,1
     dd8:	fec7f1e3          	bgeu	a5,a2,dba <printint+0x2a>
  if(neg)
     ddc:	00030c63          	beqz	t1,df4 <printint+0x64>
    buf[i++] = '-';
     de0:	fd050793          	addi	a5,a0,-48
     de4:	00878533          	add	a0,a5,s0
     de8:	02d00793          	li	a5,45
     dec:	fef50423          	sb	a5,-24(a0)
     df0:	0028871b          	addiw	a4,a7,2
  while(--i >= 0)
     df4:	02e05563          	blez	a4,e1e <printint+0x8e>
     df8:	fc26                	sd	s1,56(sp)
     dfa:	377d                	addiw	a4,a4,-1
     dfc:	00e984b3          	add	s1,s3,a4
     e00:	19fd                	addi	s3,s3,-1
     e02:	99ba                	add	s3,s3,a4
     e04:	1702                	slli	a4,a4,0x20
     e06:	9301                	srli	a4,a4,0x20
     e08:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
     e0c:	0004c583          	lbu	a1,0(s1)
     e10:	854a                	mv	a0,s2
     e12:	f61ff0ef          	jal	d72 <putc>
  while(--i >= 0)
     e16:	14fd                	addi	s1,s1,-1
     e18:	ff349ae3          	bne	s1,s3,e0c <printint+0x7c>
     e1c:	74e2                	ld	s1,56(sp)
}
     e1e:	60a6                	ld	ra,72(sp)
     e20:	6406                	ld	s0,64(sp)
     e22:	7942                	ld	s2,48(sp)
     e24:	79a2                	ld	s3,40(sp)
     e26:	6161                	addi	sp,sp,80
     e28:	8082                	ret
  neg = 0;
     e2a:	4301                	li	t1,0
     e2c:	bfbd                	j	daa <printint+0x1a>

0000000000000e2e <vprintf>:
{
     e2e:	711d                	addi	sp,sp,-96
     e30:	ec86                	sd	ra,88(sp)
     e32:	e8a2                	sd	s0,80(sp)
     e34:	e4a6                	sd	s1,72(sp)
     e36:	1080                	addi	s0,sp,96
  for(i = 0; fmt[i]; i++){
     e38:	0005c483          	lbu	s1,0(a1)
     e3c:	22048363          	beqz	s1,1062 <vprintf+0x234>
     e40:	e0ca                	sd	s2,64(sp)
     e42:	fc4e                	sd	s3,56(sp)
     e44:	f852                	sd	s4,48(sp)
     e46:	f456                	sd	s5,40(sp)
     e48:	f05a                	sd	s6,32(sp)
     e4a:	ec5e                	sd	s7,24(sp)
     e4c:	e862                	sd	s8,16(sp)
     e4e:	8b2a                	mv	s6,a0
     e50:	8a2e                	mv	s4,a1
     e52:	8bb2                	mv	s7,a2
  state = 0;
     e54:	4981                	li	s3,0
  for(i = 0; fmt[i]; i++){
     e56:	4901                	li	s2,0
     e58:	4701                	li	a4,0
    } else if(state == '%'){
     e5a:	02500a93          	li	s5,37
      if(c0 == 'd'){
     e5e:	06400c13          	li	s8,100
     e62:	a00d                	j	e84 <vprintf+0x56>
        putc(fd, c0);
     e64:	85a6                	mv	a1,s1
     e66:	855a                	mv	a0,s6
     e68:	f0bff0ef          	jal	d72 <putc>
     e6c:	a019                	j	e72 <vprintf+0x44>
    } else if(state == '%'){
     e6e:	03598363          	beq	s3,s5,e94 <vprintf+0x66>
  for(i = 0; fmt[i]; i++){
     e72:	0019079b          	addiw	a5,s2,1
     e76:	893e                	mv	s2,a5
     e78:	873e                	mv	a4,a5
     e7a:	97d2                	add	a5,a5,s4
     e7c:	0007c483          	lbu	s1,0(a5)
     e80:	1c048a63          	beqz	s1,1054 <vprintf+0x226>
    c0 = fmt[i] & 0xff;
     e84:	0004879b          	sext.w	a5,s1
    if(state == 0){
     e88:	fe0993e3          	bnez	s3,e6e <vprintf+0x40>
      if(c0 == '%'){
     e8c:	fd579ce3          	bne	a5,s5,e64 <vprintf+0x36>
        state = '%';
     e90:	89be                	mv	s3,a5
     e92:	b7c5                	j	e72 <vprintf+0x44>
      if(c0) c1 = fmt[i+1] & 0xff;
     e94:	00ea06b3          	add	a3,s4,a4
     e98:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
     e9c:	1c060863          	beqz	a2,106c <vprintf+0x23e>
      if(c0 == 'd'){
     ea0:	03878763          	beq	a5,s8,ece <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
     ea4:	f9478693          	addi	a3,a5,-108
     ea8:	0016b693          	seqz	a3,a3
     eac:	f9c60593          	addi	a1,a2,-100
     eb0:	e99d                	bnez	a1,ee6 <vprintf+0xb8>
     eb2:	ca95                	beqz	a3,ee6 <vprintf+0xb8>
        printint(fd, va_arg(ap, uint64), 10, 1);
     eb4:	008b8493          	addi	s1,s7,8
     eb8:	4685                	li	a3,1
     eba:	4629                	li	a2,10
     ebc:	000bb583          	ld	a1,0(s7)
     ec0:	855a                	mv	a0,s6
     ec2:	ecfff0ef          	jal	d90 <printint>
        i += 1;
     ec6:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
     ec8:	8ba6                	mv	s7,s1
      state = 0;
     eca:	4981                	li	s3,0
     ecc:	b75d                	j	e72 <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
     ece:	008b8493          	addi	s1,s7,8
     ed2:	4685                	li	a3,1
     ed4:	4629                	li	a2,10
     ed6:	000ba583          	lw	a1,0(s7)
     eda:	855a                	mv	a0,s6
     edc:	eb5ff0ef          	jal	d90 <printint>
     ee0:	8ba6                	mv	s7,s1
      state = 0;
     ee2:	4981                	li	s3,0
     ee4:	b779                	j	e72 <vprintf+0x44>
      if(c1) c2 = fmt[i+2] & 0xff;
     ee6:	9752                	add	a4,a4,s4
     ee8:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
     eec:	f9460713          	addi	a4,a2,-108
     ef0:	00173713          	seqz	a4,a4
     ef4:	8f75                	and	a4,a4,a3
     ef6:	f9c58513          	addi	a0,a1,-100
     efa:	18051363          	bnez	a0,1080 <vprintf+0x252>
     efe:	18070163          	beqz	a4,1080 <vprintf+0x252>
        printint(fd, va_arg(ap, uint64), 10, 1);
     f02:	008b8493          	addi	s1,s7,8
     f06:	4685                	li	a3,1
     f08:	4629                	li	a2,10
     f0a:	000bb583          	ld	a1,0(s7)
     f0e:	855a                	mv	a0,s6
     f10:	e81ff0ef          	jal	d90 <printint>
        i += 2;
     f14:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
     f16:	8ba6                	mv	s7,s1
      state = 0;
     f18:	4981                	li	s3,0
        i += 2;
     f1a:	bfa1                	j	e72 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
     f1c:	008b8493          	addi	s1,s7,8
     f20:	4681                	li	a3,0
     f22:	4629                	li	a2,10
     f24:	000be583          	lwu	a1,0(s7)
     f28:	855a                	mv	a0,s6
     f2a:	e67ff0ef          	jal	d90 <printint>
     f2e:	8ba6                	mv	s7,s1
      state = 0;
     f30:	4981                	li	s3,0
     f32:	b781                	j	e72 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
     f34:	008b8493          	addi	s1,s7,8
     f38:	4681                	li	a3,0
     f3a:	4629                	li	a2,10
     f3c:	000bb583          	ld	a1,0(s7)
     f40:	855a                	mv	a0,s6
     f42:	e4fff0ef          	jal	d90 <printint>
        i += 1;
     f46:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
     f48:	8ba6                	mv	s7,s1
      state = 0;
     f4a:	4981                	li	s3,0
     f4c:	b71d                	j	e72 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
     f4e:	008b8493          	addi	s1,s7,8
     f52:	4681                	li	a3,0
     f54:	4629                	li	a2,10
     f56:	000bb583          	ld	a1,0(s7)
     f5a:	855a                	mv	a0,s6
     f5c:	e35ff0ef          	jal	d90 <printint>
        i += 2;
     f60:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
     f62:	8ba6                	mv	s7,s1
      state = 0;
     f64:	4981                	li	s3,0
        i += 2;
     f66:	b731                	j	e72 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
     f68:	008b8493          	addi	s1,s7,8
     f6c:	4681                	li	a3,0
     f6e:	4641                	li	a2,16
     f70:	000be583          	lwu	a1,0(s7)
     f74:	855a                	mv	a0,s6
     f76:	e1bff0ef          	jal	d90 <printint>
     f7a:	8ba6                	mv	s7,s1
      state = 0;
     f7c:	4981                	li	s3,0
     f7e:	bdd5                	j	e72 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
     f80:	008b8493          	addi	s1,s7,8
     f84:	4681                	li	a3,0
     f86:	4641                	li	a2,16
     f88:	000bb583          	ld	a1,0(s7)
     f8c:	855a                	mv	a0,s6
     f8e:	e03ff0ef          	jal	d90 <printint>
        i += 1;
     f92:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
     f94:	8ba6                	mv	s7,s1
      state = 0;
     f96:	4981                	li	s3,0
     f98:	bde9                	j	e72 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
     f9a:	008b8493          	addi	s1,s7,8
     f9e:	4681                	li	a3,0
     fa0:	4641                	li	a2,16
     fa2:	000bb583          	ld	a1,0(s7)
     fa6:	855a                	mv	a0,s6
     fa8:	de9ff0ef          	jal	d90 <printint>
        i += 2;
     fac:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
     fae:	8ba6                	mv	s7,s1
      state = 0;
     fb0:	4981                	li	s3,0
        i += 2;
     fb2:	b5c1                	j	e72 <vprintf+0x44>
     fb4:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
     fb6:	008b8793          	addi	a5,s7,8
     fba:	8cbe                	mv	s9,a5
     fbc:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
     fc0:	03000593          	li	a1,48
     fc4:	855a                	mv	a0,s6
     fc6:	dadff0ef          	jal	d72 <putc>
  putc(fd, 'x');
     fca:	07800593          	li	a1,120
     fce:	855a                	mv	a0,s6
     fd0:	da3ff0ef          	jal	d72 <putc>
     fd4:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
     fd6:	00000b97          	auipc	s7,0x0
     fda:	7dab8b93          	addi	s7,s7,2010 # 17b0 <digits>
     fde:	03c9d793          	srli	a5,s3,0x3c
     fe2:	97de                	add	a5,a5,s7
     fe4:	0007c583          	lbu	a1,0(a5)
     fe8:	855a                	mv	a0,s6
     fea:	d89ff0ef          	jal	d72 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
     fee:	0992                	slli	s3,s3,0x4
     ff0:	34fd                	addiw	s1,s1,-1
     ff2:	f4f5                	bnez	s1,fde <vprintf+0x1b0>
        printptr(fd, va_arg(ap, uint64));
     ff4:	8be6                	mv	s7,s9
      state = 0;
     ff6:	4981                	li	s3,0
     ff8:	6ca2                	ld	s9,8(sp)
     ffa:	bda5                	j	e72 <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
     ffc:	008b8493          	addi	s1,s7,8
    1000:	000bc583          	lbu	a1,0(s7)
    1004:	855a                	mv	a0,s6
    1006:	d6dff0ef          	jal	d72 <putc>
    100a:	8ba6                	mv	s7,s1
      state = 0;
    100c:	4981                	li	s3,0
    100e:	b595                	j	e72 <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
    1010:	008b8993          	addi	s3,s7,8
    1014:	000bb483          	ld	s1,0(s7)
    1018:	cc91                	beqz	s1,1034 <vprintf+0x206>
        for(; *s; s++)
    101a:	0004c583          	lbu	a1,0(s1)
    101e:	c985                	beqz	a1,104e <vprintf+0x220>
          putc(fd, *s);
    1020:	855a                	mv	a0,s6
    1022:	d51ff0ef          	jal	d72 <putc>
        for(; *s; s++)
    1026:	0485                	addi	s1,s1,1
    1028:	0004c583          	lbu	a1,0(s1)
    102c:	f9f5                	bnez	a1,1020 <vprintf+0x1f2>
        if((s = va_arg(ap, char*)) == 0)
    102e:	8bce                	mv	s7,s3
      state = 0;
    1030:	4981                	li	s3,0
    1032:	b581                	j	e72 <vprintf+0x44>
          s = "(null)";
    1034:	00000497          	auipc	s1,0x0
    1038:	74448493          	addi	s1,s1,1860 # 1778 <malloc+0x228>
        for(; *s; s++)
    103c:	02800593          	li	a1,40
    1040:	b7c5                	j	1020 <vprintf+0x1f2>
        putc(fd, '%');
    1042:	85be                	mv	a1,a5
    1044:	855a                	mv	a0,s6
    1046:	d2dff0ef          	jal	d72 <putc>
      state = 0;
    104a:	4981                	li	s3,0
    104c:	b51d                	j	e72 <vprintf+0x44>
        if((s = va_arg(ap, char*)) == 0)
    104e:	8bce                	mv	s7,s3
      state = 0;
    1050:	4981                	li	s3,0
    1052:	b505                	j	e72 <vprintf+0x44>
    1054:	6906                	ld	s2,64(sp)
    1056:	79e2                	ld	s3,56(sp)
    1058:	7a42                	ld	s4,48(sp)
    105a:	7aa2                	ld	s5,40(sp)
    105c:	7b02                	ld	s6,32(sp)
    105e:	6be2                	ld	s7,24(sp)
    1060:	6c42                	ld	s8,16(sp)
}
    1062:	60e6                	ld	ra,88(sp)
    1064:	6446                	ld	s0,80(sp)
    1066:	64a6                	ld	s1,72(sp)
    1068:	6125                	addi	sp,sp,96
    106a:	8082                	ret
      if(c0 == 'd'){
    106c:	06400713          	li	a4,100
    1070:	e4e78fe3          	beq	a5,a4,ece <vprintf+0xa0>
      } else if(c0 == 'l' && c1 == 'd'){
    1074:	f9478693          	addi	a3,a5,-108
    1078:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
    107c:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
    107e:	4701                	li	a4,0
      } else if(c0 == 'u'){
    1080:	07500513          	li	a0,117
    1084:	e8a78ce3          	beq	a5,a0,f1c <vprintf+0xee>
      } else if(c0 == 'l' && c1 == 'u'){
    1088:	f8b60513          	addi	a0,a2,-117
    108c:	e119                	bnez	a0,1092 <vprintf+0x264>
    108e:	ea0693e3          	bnez	a3,f34 <vprintf+0x106>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
    1092:	f8b58513          	addi	a0,a1,-117
    1096:	e119                	bnez	a0,109c <vprintf+0x26e>
    1098:	ea071be3          	bnez	a4,f4e <vprintf+0x120>
      } else if(c0 == 'x'){
    109c:	07800513          	li	a0,120
    10a0:	eca784e3          	beq	a5,a0,f68 <vprintf+0x13a>
      } else if(c0 == 'l' && c1 == 'x'){
    10a4:	f8860613          	addi	a2,a2,-120
    10a8:	e219                	bnez	a2,10ae <vprintf+0x280>
    10aa:	ec069be3          	bnez	a3,f80 <vprintf+0x152>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
    10ae:	f8858593          	addi	a1,a1,-120
    10b2:	e199                	bnez	a1,10b8 <vprintf+0x28a>
    10b4:	ee0713e3          	bnez	a4,f9a <vprintf+0x16c>
      } else if(c0 == 'p'){
    10b8:	07000713          	li	a4,112
    10bc:	eee78ce3          	beq	a5,a4,fb4 <vprintf+0x186>
      } else if(c0 == 'c'){
    10c0:	06300713          	li	a4,99
    10c4:	f2e78ce3          	beq	a5,a4,ffc <vprintf+0x1ce>
      } else if(c0 == 's'){
    10c8:	07300713          	li	a4,115
    10cc:	f4e782e3          	beq	a5,a4,1010 <vprintf+0x1e2>
      } else if(c0 == '%'){
    10d0:	02500713          	li	a4,37
    10d4:	f6e787e3          	beq	a5,a4,1042 <vprintf+0x214>
        putc(fd, '%');
    10d8:	02500593          	li	a1,37
    10dc:	855a                	mv	a0,s6
    10de:	c95ff0ef          	jal	d72 <putc>
        putc(fd, c0);
    10e2:	85a6                	mv	a1,s1
    10e4:	855a                	mv	a0,s6
    10e6:	c8dff0ef          	jal	d72 <putc>
      state = 0;
    10ea:	4981                	li	s3,0
    10ec:	b359                	j	e72 <vprintf+0x44>

00000000000010ee <fprintf>:
{
    10ee:	715d                	addi	sp,sp,-80
    10f0:	ec06                	sd	ra,24(sp)
    10f2:	e822                	sd	s0,16(sp)
    10f4:	1000                	addi	s0,sp,32
    10f6:	e010                	sd	a2,0(s0)
    10f8:	e414                	sd	a3,8(s0)
    10fa:	e818                	sd	a4,16(s0)
    10fc:	ec1c                	sd	a5,24(s0)
    10fe:	03043023          	sd	a6,32(s0)
    1102:	03143423          	sd	a7,40(s0)
  va_start(ap, fmt);
    1106:	8622                	mv	a2,s0
    1108:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
    110c:	d23ff0ef          	jal	e2e <vprintf>
}
    1110:	60e2                	ld	ra,24(sp)
    1112:	6442                	ld	s0,16(sp)
    1114:	6161                	addi	sp,sp,80
    1116:	8082                	ret

0000000000001118 <printf>:
{
    1118:	711d                	addi	sp,sp,-96
    111a:	ec06                	sd	ra,24(sp)
    111c:	e822                	sd	s0,16(sp)
    111e:	1000                	addi	s0,sp,32
    1120:	e40c                	sd	a1,8(s0)
    1122:	e810                	sd	a2,16(s0)
    1124:	ec14                	sd	a3,24(s0)
    1126:	f018                	sd	a4,32(s0)
    1128:	f41c                	sd	a5,40(s0)
    112a:	03043823          	sd	a6,48(s0)
    112e:	03143c23          	sd	a7,56(s0)
  va_start(ap, fmt);
    1132:	00840613          	addi	a2,s0,8
    1136:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
    113a:	85aa                	mv	a1,a0
    113c:	4505                	li	a0,1
    113e:	cf1ff0ef          	jal	e2e <vprintf>
}
    1142:	60e2                	ld	ra,24(sp)
    1144:	6442                	ld	s0,16(sp)
    1146:	6125                	addi	sp,sp,96
    1148:	8082                	ret

000000000000114a <vsnprintf>:
    }
  }
}
int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
    114a:	7159                	addi	sp,sp,-112
    114c:	f486                	sd	ra,104(sp)
    114e:	f0a2                	sd	s0,96(sp)
    1150:	e0d2                	sd	s4,64(sp)
    1152:	1880                	addi	s0,sp,112
  struct sprintbuf b;
  b.buf = buf;
    1154:	f8a43823          	sd	a0,-112(s0)
  b.n   = n;
    1158:	f8b42c23          	sw	a1,-104(s0)
  b.i   = 0;

  if(n <= 0)
    return 0;
    115c:	4a01                	li	s4,0
  if(n <= 0)
    115e:	2ab05263          	blez	a1,1402 <vsnprintf+0x2b8>
    1162:	e8ca                	sd	s2,80(sp)
    1164:	e4ce                	sd	s3,72(sp)
    1166:	f062                	sd	s8,32(sp)
    1168:	ec66                	sd	s9,24(sp)
    116a:	e86a                	sd	s10,16(sp)
    116c:	8d2a                	mv	s10,a0
    116e:	89ae                	mv	s3,a1
    1170:	8932                	mv	s2,a2
    1172:	8cb6                	mv	s9,a3
  for(i = 0; fmt[i]; i++){
    1174:	00064c03          	lbu	s8,0(a2)
    1178:	280c0b63          	beqz	s8,140e <vsnprintf+0x2c4>
    117c:	eca6                	sd	s1,88(sp)
    117e:	fc56                	sd	s5,56(sp)
    1180:	f85a                	sd	s6,48(sp)
    1182:	f45e                	sd	s7,40(sp)
  b.i   = 0;
    1184:	4a01                	li	s4,0
  for(i = 0; fmt[i]; i++){
    1186:	4481                	li	s1,0
    1188:	4701                	li	a4,0
  state = 0;
    118a:	4b81                	li	s7,0
    } else if(state == '%'){
    118c:	02500a93          	li	s5,37
        sprint_putc(b, c0);
    1190:	f9040b13          	addi	s6,s0,-112
    1194:	a02d                	j	11be <vsnprintf+0x74>
    1196:	f9442e23          	sw	s4,-100(s0)
    119a:	85e2                	mv	a1,s8
    119c:	855a                	mv	a0,s6
    119e:	badff0ef          	jal	d4a <sprint_putc>
    11a2:	f9c42a03          	lw	s4,-100(s0)
    11a6:	a019                	j	11ac <vsnprintf+0x62>
    } else if(state == '%'){
    11a8:	035b8363          	beq	s7,s5,11ce <vsnprintf+0x84>
  for(i = 0; fmt[i]; i++){
    11ac:	0014879b          	addiw	a5,s1,1
    11b0:	84be                	mv	s1,a5
    11b2:	873e                	mv	a4,a5
    11b4:	97ca                	add	a5,a5,s2
    11b6:	0007cc03          	lbu	s8,0(a5)
    11ba:	200c0763          	beqz	s8,13c8 <vsnprintf+0x27e>
    c0 = fmt[i] & 0xff;
    11be:	000c079b          	sext.w	a5,s8
    if(state == 0){
    11c2:	fe0b93e3          	bnez	s7,11a8 <vsnprintf+0x5e>
      if(c0 == '%'){
    11c6:	fd5798e3          	bne	a5,s5,1196 <vsnprintf+0x4c>
        state = '%';
    11ca:	8bbe                	mv	s7,a5
    11cc:	b7c5                	j	11ac <vsnprintf+0x62>
      if(c0) c1 = fmt[i+1] & 0xff;
    11ce:	00e906b3          	add	a3,s2,a4
    11d2:	0016c603          	lbu	a2,1(a3)
      if(c1) c2 = fmt[i+2] & 0xff;
    11d6:	22060e63          	beqz	a2,1412 <vsnprintf+0x2c8>
      if(c0 == 'd'){
    11da:	06400693          	li	a3,100
    11de:	02d78763          	beq	a5,a3,120c <vsnprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
    11e2:	f9478693          	addi	a3,a5,-108
    11e6:	0016b693          	seqz	a3,a3
    11ea:	f9c60593          	addi	a1,a2,-100
    11ee:	e99d                	bnez	a1,1224 <vsnprintf+0xda>
    11f0:	ca95                	beqz	a3,1224 <vsnprintf+0xda>
        printint(-1, va_arg(ap, uint64), 10, 1); i+=1;
    11f2:	008c8b93          	addi	s7,s9,8
    11f6:	4685                	li	a3,1
    11f8:	4629                	li	a2,10
    11fa:	000cb583          	ld	a1,0(s9)
    11fe:	557d                	li	a0,-1
    1200:	b91ff0ef          	jal	d90 <printint>
    1204:	2485                	addiw	s1,s1,1
    1206:	8cde                	mv	s9,s7
      state = 0;
    1208:	4b81                	li	s7,0
    120a:	b74d                	j	11ac <vsnprintf+0x62>
        printint(-1, va_arg(ap, int), 10, 1);
    120c:	008c8b93          	addi	s7,s9,8
    1210:	4685                	li	a3,1
    1212:	4629                	li	a2,10
    1214:	000ca583          	lw	a1,0(s9)
    1218:	557d                	li	a0,-1
    121a:	b77ff0ef          	jal	d90 <printint>
    121e:	8cde                	mv	s9,s7
      state = 0;
    1220:	4b81                	li	s7,0
    1222:	b769                	j	11ac <vsnprintf+0x62>
      if(c1) c2 = fmt[i+2] & 0xff;
    1224:	974a                	add	a4,a4,s2
    1226:	00274583          	lbu	a1,2(a4)
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
    122a:	f9460713          	addi	a4,a2,-108
    122e:	00173713          	seqz	a4,a4
    1232:	8f75                	and	a4,a4,a3
    1234:	f9c58513          	addi	a0,a1,-100
    1238:	1e051763          	bnez	a0,1426 <vsnprintf+0x2dc>
    123c:	1e070563          	beqz	a4,1426 <vsnprintf+0x2dc>
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
    1240:	008c8b93          	addi	s7,s9,8
    1244:	4685                	li	a3,1
    1246:	4629                	li	a2,10
    1248:	000cb583          	ld	a1,0(s9)
    124c:	557d                	li	a0,-1
    124e:	b43ff0ef          	jal	d90 <printint>
    1252:	2489                	addiw	s1,s1,2
    1254:	8cde                	mv	s9,s7
      state = 0;
    1256:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
    1258:	bf91                	j	11ac <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint32), 10, 0);
    125a:	008c8b93          	addi	s7,s9,8
    125e:	4681                	li	a3,0
    1260:	4629                	li	a2,10
    1262:	000ce583          	lwu	a1,0(s9)
    1266:	557d                	li	a0,-1
    1268:	b29ff0ef          	jal	d90 <printint>
    126c:	8cde                	mv	s9,s7
      state = 0;
    126e:	4b81                	li	s7,0
    1270:	bf35                	j	11ac <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 10, 0); i+=1;
    1272:	008c8b93          	addi	s7,s9,8
    1276:	4681                	li	a3,0
    1278:	4629                	li	a2,10
    127a:	000cb583          	ld	a1,0(s9)
    127e:	557d                	li	a0,-1
    1280:	b11ff0ef          	jal	d90 <printint>
    1284:	2485                	addiw	s1,s1,1
    1286:	8cde                	mv	s9,s7
      state = 0;
    1288:	4b81                	li	s7,0
    128a:	b70d                	j	11ac <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
    128c:	008c8b93          	addi	s7,s9,8
    1290:	4681                	li	a3,0
    1292:	4629                	li	a2,10
    1294:	000cb583          	ld	a1,0(s9)
    1298:	557d                	li	a0,-1
    129a:	af7ff0ef          	jal	d90 <printint>
    129e:	2489                	addiw	s1,s1,2
    12a0:	8cde                	mv	s9,s7
      state = 0;
    12a2:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
    12a4:	b721                	j	11ac <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint32), 16, 0);
    12a6:	008c8b93          	addi	s7,s9,8
    12aa:	4681                	li	a3,0
    12ac:	4641                	li	a2,16
    12ae:	000ce583          	lwu	a1,0(s9)
    12b2:	557d                	li	a0,-1
    12b4:	addff0ef          	jal	d90 <printint>
    12b8:	8cde                	mv	s9,s7
      state = 0;
    12ba:	4b81                	li	s7,0
    12bc:	bdc5                	j	11ac <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 16, 0); i+=1;
    12be:	008c8b93          	addi	s7,s9,8
    12c2:	4681                	li	a3,0
    12c4:	4641                	li	a2,16
    12c6:	000cb583          	ld	a1,0(s9)
    12ca:	557d                	li	a0,-1
    12cc:	ac5ff0ef          	jal	d90 <printint>
    12d0:	2485                	addiw	s1,s1,1
    12d2:	8cde                	mv	s9,s7
      state = 0;
    12d4:	4b81                	li	s7,0
    12d6:	bdd9                	j	11ac <vsnprintf+0x62>
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
    12d8:	008c8b93          	addi	s7,s9,8
    12dc:	4681                	li	a3,0
    12de:	4641                	li	a2,16
    12e0:	000cb583          	ld	a1,0(s9)
    12e4:	557d                	li	a0,-1
    12e6:	aabff0ef          	jal	d90 <printint>
    12ea:	2489                	addiw	s1,s1,2
    12ec:	8cde                	mv	s9,s7
      state = 0;
    12ee:	4b81                	li	s7,0
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
    12f0:	bd75                	j	11ac <vsnprintf+0x62>
        uint64 x = va_arg(ap, uint64);
    12f2:	87e6                	mv	a5,s9
    12f4:	008c8713          	addi	a4,s9,8
    12f8:	8cba                	mv	s9,a4
    12fa:	0007bb83          	ld	s7,0(a5)
        sprint_putc(b, '0');
    12fe:	f9442e23          	sw	s4,-100(s0)
    1302:	f9040a13          	addi	s4,s0,-112
    1306:	03000593          	li	a1,48
    130a:	8552                	mv	a0,s4
    130c:	a3fff0ef          	jal	d4a <sprint_putc>
        sprint_putc(b, 'x');
    1310:	07800593          	li	a1,120
    1314:	8552                	mv	a0,s4
    1316:	a35ff0ef          	jal	d4a <sprint_putc>
    131a:	f9c42a03          	lw	s4,-100(s0)
    131e:	4c41                	li	s8,16
          sprint_putc(b, digits[x >> (sizeof(uint64)*8 - 4)]);
    1320:	03cbd793          	srli	a5,s7,0x3c
    1324:	00000717          	auipc	a4,0x0
    1328:	48c70713          	addi	a4,a4,1164 # 17b0 <digits>
    132c:	97ba                	add	a5,a5,a4
    132e:	f9442e23          	sw	s4,-100(s0)
    1332:	0007c583          	lbu	a1,0(a5)
    1336:	f9040513          	addi	a0,s0,-112
    133a:	a11ff0ef          	jal	d4a <sprint_putc>
    133e:	f9c42a03          	lw	s4,-100(s0)
        for(int j = 0; j < (sizeof(uint64)*2); j++, x <<= 4)
    1342:	0b92                	slli	s7,s7,0x4
    1344:	3c7d                	addiw	s8,s8,-1
    1346:	fc0c1de3          	bnez	s8,1320 <vsnprintf+0x1d6>
      state = 0;
    134a:	4b81                	li	s7,0
    134c:	b585                	j	11ac <vsnprintf+0x62>
        sprint_putc(b, va_arg(ap, uint32));
    134e:	008c8b93          	addi	s7,s9,8
    1352:	000cc583          	lbu	a1,0(s9)
    1356:	f9442e23          	sw	s4,-100(s0)
    135a:	f9040513          	addi	a0,s0,-112
    135e:	9edff0ef          	jal	d4a <sprint_putc>
    1362:	f9c42a03          	lw	s4,-100(s0)
    1366:	8cde                	mv	s9,s7
      state = 0;
    1368:	4b81                	li	s7,0
    136a:	b589                	j	11ac <vsnprintf+0x62>
        if((s = va_arg(ap, char*)) == 0)
    136c:	87e6                	mv	a5,s9
    136e:	008c8713          	addi	a4,s9,8
    1372:	8cba                	mv	s9,a4
    1374:	0007bb83          	ld	s7,0(a5)
    1378:	020b8463          	beqz	s7,13a0 <vsnprintf+0x256>
        for(; *s; s++)
    137c:	000bc583          	lbu	a1,0(s7)
    1380:	c1b1                	beqz	a1,13c4 <vsnprintf+0x27a>
          sprint_putc(b, *s);
    1382:	f9040c13          	addi	s8,s0,-112
    1386:	f9442e23          	sw	s4,-100(s0)
    138a:	8562                	mv	a0,s8
    138c:	9bfff0ef          	jal	d4a <sprint_putc>
    1390:	f9c42a03          	lw	s4,-100(s0)
        for(; *s; s++)
    1394:	0b85                	addi	s7,s7,1
    1396:	000bc583          	lbu	a1,0(s7)
    139a:	f5f5                	bnez	a1,1386 <vsnprintf+0x23c>
      state = 0;
    139c:	4b81                	li	s7,0
    139e:	b539                	j	11ac <vsnprintf+0x62>
          s = "(null)";
    13a0:	00000b97          	auipc	s7,0x0
    13a4:	3d8b8b93          	addi	s7,s7,984 # 1778 <malloc+0x228>
        for(; *s; s++)
    13a8:	02800593          	li	a1,40
    13ac:	bfd9                	j	1382 <vsnprintf+0x238>
        sprint_putc(b, '%');
    13ae:	f9442e23          	sw	s4,-100(s0)
    13b2:	85be                	mv	a1,a5
    13b4:	f9040513          	addi	a0,s0,-112
    13b8:	993ff0ef          	jal	d4a <sprint_putc>
    13bc:	f9c42a03          	lw	s4,-100(s0)
      state = 0;
    13c0:	4b81                	li	s7,0
    13c2:	b3ed                	j	11ac <vsnprintf+0x62>
    13c4:	4b81                	li	s7,0
    13c6:	b3dd                	j	11ac <vsnprintf+0x62>

  bvprintf(&b, fmt, ap);

  // 末尾补 '\0'
  if(b.i < n)
    13c8:	033a4063          	blt	s4,s3,13e8 <vsnprintf+0x29e>
    buf[b.i] = '\0';
  else
    buf[n-1] = '\0';
    13cc:	013d07b3          	add	a5,s10,s3
    13d0:	fe078fa3          	sb	zero,-1(a5)
    13d4:	64e6                	ld	s1,88(sp)
    13d6:	6946                	ld	s2,80(sp)
    13d8:	69a6                	ld	s3,72(sp)
    13da:	7ae2                	ld	s5,56(sp)
    13dc:	7b42                	ld	s6,48(sp)
    13de:	7ba2                	ld	s7,40(sp)
    13e0:	7c02                	ld	s8,32(sp)
    13e2:	6ce2                	ld	s9,24(sp)
    13e4:	6d42                	ld	s10,16(sp)
    13e6:	a831                	j	1402 <vsnprintf+0x2b8>
    13e8:	64e6                	ld	s1,88(sp)
    13ea:	7ae2                	ld	s5,56(sp)
    13ec:	7b42                	ld	s6,48(sp)
    13ee:	7ba2                	ld	s7,40(sp)
    buf[b.i] = '\0';
    13f0:	014d07b3          	add	a5,s10,s4
    13f4:	00078023          	sb	zero,0(a5)
    13f8:	6946                	ld	s2,80(sp)
    13fa:	69a6                	ld	s3,72(sp)
    13fc:	7c02                	ld	s8,32(sp)
    13fe:	6ce2                	ld	s9,24(sp)
    1400:	6d42                	ld	s10,16(sp)

  return b.i;   // 返回理论写入长度（不含 '\0'）
}
    1402:	8552                	mv	a0,s4
    1404:	70a6                	ld	ra,104(sp)
    1406:	7406                	ld	s0,96(sp)
    1408:	6a06                	ld	s4,64(sp)
    140a:	6165                	addi	sp,sp,112
    140c:	8082                	ret
  b.i   = 0;
    140e:	4a01                	li	s4,0
    1410:	b7c5                	j	13f0 <vsnprintf+0x2a6>
      if(c0 == 'd'){
    1412:	06400713          	li	a4,100
    1416:	dee78be3          	beq	a5,a4,120c <vsnprintf+0xc2>
      } else if(c0 == 'l' && c1 == 'd'){
    141a:	f9478693          	addi	a3,a5,-108
    141e:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
    1422:	85b2                	mv	a1,a2
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
    1424:	4701                	li	a4,0
      } else if(c0 == 'u'){
    1426:	07500513          	li	a0,117
    142a:	e2a788e3          	beq	a5,a0,125a <vsnprintf+0x110>
      } else if(c0 == 'l' && c1 == 'u'){
    142e:	f8b60513          	addi	a0,a2,-117
    1432:	e119                	bnez	a0,1438 <vsnprintf+0x2ee>
    1434:	e2069fe3          	bnez	a3,1272 <vsnprintf+0x128>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
    1438:	f8b58513          	addi	a0,a1,-117
    143c:	e119                	bnez	a0,1442 <vsnprintf+0x2f8>
    143e:	e40717e3          	bnez	a4,128c <vsnprintf+0x142>
      } else if(c0 == 'x'){
    1442:	07800513          	li	a0,120
    1446:	e6a780e3          	beq	a5,a0,12a6 <vsnprintf+0x15c>
      } else if(c0 == 'l' && c1 == 'x'){
    144a:	f8860613          	addi	a2,a2,-120
    144e:	e219                	bnez	a2,1454 <vsnprintf+0x30a>
    1450:	e60697e3          	bnez	a3,12be <vsnprintf+0x174>
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
    1454:	f8858593          	addi	a1,a1,-120
    1458:	e199                	bnez	a1,145e <vsnprintf+0x314>
    145a:	e6071fe3          	bnez	a4,12d8 <vsnprintf+0x18e>
      } else if(c0 == 'p'){
    145e:	07000713          	li	a4,112
    1462:	e8e788e3          	beq	a5,a4,12f2 <vsnprintf+0x1a8>
      } else if(c0 == 'c'){
    1466:	06300713          	li	a4,99
    146a:	eee782e3          	beq	a5,a4,134e <vsnprintf+0x204>
      } else if(c0 == 's'){
    146e:	07300713          	li	a4,115
    1472:	eee78de3          	beq	a5,a4,136c <vsnprintf+0x222>
      } else if(c0 == '%'){
    1476:	02500713          	li	a4,37
    147a:	f2e78ae3          	beq	a5,a4,13ae <vsnprintf+0x264>
        sprint_putc(b, '%');
    147e:	f9442e23          	sw	s4,-100(s0)
    1482:	f9040a13          	addi	s4,s0,-112
    1486:	02500593          	li	a1,37
    148a:	8552                	mv	a0,s4
    148c:	8bfff0ef          	jal	d4a <sprint_putc>
        sprint_putc(b, c0);
    1490:	85e2                	mv	a1,s8
    1492:	8552                	mv	a0,s4
    1494:	8b7ff0ef          	jal	d4a <sprint_putc>
    1498:	f9c42a03          	lw	s4,-100(s0)
      state = 0;
    149c:	4b81                	li	s7,0
    149e:	b339                	j	11ac <vsnprintf+0x62>

00000000000014a0 <snprintf>:
int
snprintf(char *buf, int n, const char *fmt, ...)
{
    14a0:	715d                	addi	sp,sp,-80
    14a2:	ec06                	sd	ra,24(sp)
    14a4:	e822                	sd	s0,16(sp)
    14a6:	1000                	addi	s0,sp,32
    14a8:	e414                	sd	a3,8(s0)
    14aa:	e818                	sd	a4,16(s0)
    14ac:	ec1c                	sd	a5,24(s0)
    14ae:	03043023          	sd	a6,32(s0)
    14b2:	03143423          	sd	a7,40(s0)
  va_list ap;
  va_start(ap, fmt);
    14b6:	00840693          	addi	a3,s0,8
    14ba:	fed43423          	sd	a3,-24(s0)
  int r = vsnprintf(buf, n, fmt, ap);
    14be:	c8dff0ef          	jal	114a <vsnprintf>
  va_end(ap);
  return r;
}
    14c2:	60e2                	ld	ra,24(sp)
    14c4:	6442                	ld	s0,16(sp)
    14c6:	6161                	addi	sp,sp,80
    14c8:	8082                	ret

00000000000014ca <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
    14ca:	1141                	addi	sp,sp,-16
    14cc:	e406                	sd	ra,8(sp)
    14ce:	e022                	sd	s0,0(sp)
    14d0:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header*)ap - 1;
    14d2:	ff050693          	addi	a3,a0,-16
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    14d6:	00001797          	auipc	a5,0x1
    14da:	b3a7b783          	ld	a5,-1222(a5) # 2010 <freep>
    14de:	a039                	j	14ec <free+0x22>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    14e0:	6398                	ld	a4,0(a5)
    14e2:	00e7e463          	bltu	a5,a4,14ea <free+0x20>
    14e6:	00e6ea63          	bltu	a3,a4,14fa <free+0x30>
{
    14ea:	87ba                	mv	a5,a4
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    14ec:	fed7fae3          	bgeu	a5,a3,14e0 <free+0x16>
    14f0:	6398                	ld	a4,0(a5)
    14f2:	00e6e463          	bltu	a3,a4,14fa <free+0x30>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    14f6:	fee7eae3          	bltu	a5,a4,14ea <free+0x20>
      break;
  if(bp + bp->s.size == p->s.ptr){
    14fa:	ff852583          	lw	a1,-8(a0)
    14fe:	6390                	ld	a2,0(a5)
    1500:	02059813          	slli	a6,a1,0x20
    1504:	01c85713          	srli	a4,a6,0x1c
    1508:	9736                	add	a4,a4,a3
    150a:	02e60563          	beq	a2,a4,1534 <free+0x6a>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
    150e:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    1512:	4790                	lw	a2,8(a5)
    1514:	02061593          	slli	a1,a2,0x20
    1518:	01c5d713          	srli	a4,a1,0x1c
    151c:	973e                	add	a4,a4,a5
    151e:	02e68263          	beq	a3,a4,1542 <free+0x78>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
    1522:	e394                	sd	a3,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
    1524:	00001717          	auipc	a4,0x1
    1528:	aef73623          	sd	a5,-1300(a4) # 2010 <freep>
}
    152c:	60a2                	ld	ra,8(sp)
    152e:	6402                	ld	s0,0(sp)
    1530:	0141                	addi	sp,sp,16
    1532:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
    1534:	4618                	lw	a4,8(a2)
    1536:	9f2d                	addw	a4,a4,a1
    1538:	fee52c23          	sw	a4,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
    153c:	6398                	ld	a4,0(a5)
    153e:	6310                	ld	a2,0(a4)
    1540:	b7f9                	j	150e <free+0x44>
    p->s.size += bp->s.size;
    1542:	ff852703          	lw	a4,-8(a0)
    1546:	9f31                	addw	a4,a4,a2
    1548:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
    154a:	ff053683          	ld	a3,-16(a0)
    154e:	bfd1                	j	1522 <free+0x58>

0000000000001550 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
    1550:	7139                	addi	sp,sp,-64
    1552:	fc06                	sd	ra,56(sp)
    1554:	f822                	sd	s0,48(sp)
    1556:	f04a                	sd	s2,32(sp)
    1558:	ec4e                	sd	s3,24(sp)
    155a:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
    155c:	02051993          	slli	s3,a0,0x20
    1560:	0209d993          	srli	s3,s3,0x20
    1564:	09bd                	addi	s3,s3,15
    1566:	0049d993          	srli	s3,s3,0x4
    156a:	2985                	addiw	s3,s3,1
    156c:	894e                	mv	s2,s3
  if((prevp = freep) == 0){
    156e:	00001517          	auipc	a0,0x1
    1572:	aa253503          	ld	a0,-1374(a0) # 2010 <freep>
    1576:	c905                	beqz	a0,15a6 <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    1578:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    157a:	4798                	lw	a4,8(a5)
    157c:	09377663          	bgeu	a4,s3,1608 <malloc+0xb8>
    1580:	f426                	sd	s1,40(sp)
    1582:	e852                	sd	s4,16(sp)
    1584:	e456                	sd	s5,8(sp)
    1586:	e05a                	sd	s6,0(sp)
  if(nu < 4096)
    1588:	8a4e                	mv	s4,s3
    158a:	6705                	lui	a4,0x1
    158c:	00e9f363          	bgeu	s3,a4,1592 <malloc+0x42>
    1590:	6a05                	lui	s4,0x1
    1592:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
    1596:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
    159a:	00001497          	auipc	s1,0x1
    159e:	a7648493          	addi	s1,s1,-1418 # 2010 <freep>
  if(p == SBRK_ERROR)
    15a2:	5afd                	li	s5,-1
    15a4:	a83d                	j	15e2 <malloc+0x92>
    15a6:	f426                	sd	s1,40(sp)
    15a8:	e852                	sd	s4,16(sp)
    15aa:	e456                	sd	s5,8(sp)
    15ac:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
    15ae:	00001797          	auipc	a5,0x1
    15b2:	ada78793          	addi	a5,a5,-1318 # 2088 <base>
    15b6:	00001717          	auipc	a4,0x1
    15ba:	a4f73d23          	sd	a5,-1446(a4) # 2010 <freep>
    15be:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
    15c0:	0007a423          	sw	zero,8(a5)
    if(p->s.size >= nunits){
    15c4:	b7d1                	j	1588 <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
    15c6:	6398                	ld	a4,0(a5)
    15c8:	e118                	sd	a4,0(a0)
    15ca:	a899                	j	1620 <malloc+0xd0>
  hp->s.size = nu;
    15cc:	01652423          	sw	s6,8(a0)
  free((void*)(hp + 1));
    15d0:	0541                	addi	a0,a0,16
    15d2:	ef9ff0ef          	jal	14ca <free>
  return freep;
    15d6:	6088                	ld	a0,0(s1)
      if((p = morecore(nunits)) == 0)
    15d8:	c125                	beqz	a0,1638 <malloc+0xe8>
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    15da:	611c                	ld	a5,0(a0)
    if(p->s.size >= nunits){
    15dc:	4798                	lw	a4,8(a5)
    15de:	03277163          	bgeu	a4,s2,1600 <malloc+0xb0>
    if(p == freep)
    15e2:	6098                	ld	a4,0(s1)
    15e4:	853e                	mv	a0,a5
    15e6:	fef71ae3          	bne	a4,a5,15da <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
    15ea:	8552                	mv	a0,s4
    15ec:	e72ff0ef          	jal	c5e <sbrk>
  if(p == SBRK_ERROR)
    15f0:	fd551ee3          	bne	a0,s5,15cc <malloc+0x7c>
        return 0;
    15f4:	4501                	li	a0,0
    15f6:	74a2                	ld	s1,40(sp)
    15f8:	6a42                	ld	s4,16(sp)
    15fa:	6aa2                	ld	s5,8(sp)
    15fc:	6b02                	ld	s6,0(sp)
    15fe:	a03d                	j	162c <malloc+0xdc>
    1600:	74a2                	ld	s1,40(sp)
    1602:	6a42                	ld	s4,16(sp)
    1604:	6aa2                	ld	s5,8(sp)
    1606:	6b02                	ld	s6,0(sp)
      if(p->s.size == nunits)
    1608:	fae90fe3          	beq	s2,a4,15c6 <malloc+0x76>
        p->s.size -= nunits;
    160c:	4137073b          	subw	a4,a4,s3
    1610:	c798                	sw	a4,8(a5)
        p += p->s.size;
    1612:	02071693          	slli	a3,a4,0x20
    1616:	01c6d713          	srli	a4,a3,0x1c
    161a:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
    161c:	0137a423          	sw	s3,8(a5)
      freep = prevp;
    1620:	00001717          	auipc	a4,0x1
    1624:	9ea73823          	sd	a0,-1552(a4) # 2010 <freep>
      return (void*)(p + 1);
    1628:	01078513          	addi	a0,a5,16
  }
}
    162c:	70e2                	ld	ra,56(sp)
    162e:	7442                	ld	s0,48(sp)
    1630:	7902                	ld	s2,32(sp)
    1632:	69e2                	ld	s3,24(sp)
    1634:	6121                	addi	sp,sp,64
    1636:	8082                	ret
    1638:	74a2                	ld	s1,40(sp)
    163a:	6a42                	ld	s4,16(sp)
    163c:	6aa2                	ld	s5,8(sp)
    163e:	6b02                	ld	s6,0(sp)
    1640:	b7f5                	j	162c <malloc+0xdc>
