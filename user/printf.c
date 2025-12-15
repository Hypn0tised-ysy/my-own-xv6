#include "../kernel/types.h"
#include "../kernel/stat.h"
#include "user.h"

#include <stdarg.h>

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
  write(fd, &c, 1);
}

static void
printint(int fd, long long xx, int base, int sgn)
{
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if(sgn && xx < 0){
    neg = 1;
    x = -xx;
  } else {
    x = xx;
  }

  i = 0;
  do{
    buf[i++] = digits[x % base];
  }while((x /= base) != 0);
  if(neg)
    buf[i++] = '-';

  while(--i >= 0)
    putc(fd, buf[i]);
}

static void
printptr(int fd, uint64 x) {
  int i;
  putc(fd, '0');
  putc(fd, 'x');
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
    c0 = fmt[i] & 0xff;
    if(state == 0){
      if(c0 == '%'){
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if(state == '%'){
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;
      if(c0 == 'd'){
        printint(fd, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if(c0 == 'u'){
        printint(fd, va_arg(ap, uint32), 10, 0);
      } else if(c0 == 'l' && c1 == 'u'){
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if(c0 == 'x'){
        printint(fd, va_arg(ap, uint32), 16, 0);
      } else if(c0 == 'l' && c1 == 'x'){
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if(c0 == 'p'){
        printptr(fd, va_arg(ap, uint64));
      } else if(c0 == 'c'){
        putc(fd, va_arg(ap, uint32));
      } else if(c0 == 's'){
        if((s = va_arg(ap, char*)) == 0)
          s = "(null)";
        for(; *s; s++)
          putc(fd, *s);
      } else if(c0 == '%'){
        putc(fd, '%');
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
        putc(fd, c0);
      }

      state = 0;
    }
  }
}

void
fprintf(int fd, const char *fmt, ...)
{
  va_list ap;

  va_start(ap, fmt);
  vprintf(fd, fmt, ap);
}

void
printf(const char *fmt, ...)
{
  va_list ap;

  va_start(ap, fmt);
  vprintf(1, fmt, ap);
}

// ============= snprintf support ==============

// 这个结构体用来维护 snprintf 写入状态
struct sprintbuf {
  char *buf;   // 写入目标 buffer
  int   n;     // buffer 总大小
  int   i;     // 当前写入到的位置（可能超过 n）
};

// 专用 putc，用于替换原本写入 fd 的 putc。
// 注意：不会写超过 n-1 的部分（留出 '\0'）。
static void
sprint_putc(struct sprintbuf *b, char c)
{
  if(b->i < b->n - 1){
    b->buf[b->i] = c;
  }
  b->i += 1; // 逻辑长度永远会递增（用于返回值）
}
// vprintf 的“buffer 版本”，只用于 snprintf
static void
bvprintf(struct sprintbuf *b, const char *fmt, va_list ap)
{
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for(i = 0; fmt[i]; i++){
    c0 = fmt[i] & 0xff;
    if(state == 0){
      if(c0 == '%'){
        state = '%';
      } else {
        sprint_putc(b, c0);
      }
    } else if(state == '%'){
      c1 = c2 = 0;
      if(c0) c1 = fmt[i+1] & 0xff;
      if(c1) c2 = fmt[i+2] & 0xff;

      if(c0 == 'd'){
        printint(-1, va_arg(ap, int), 10, 1);
      } else if(c0 == 'l' && c1 == 'd'){
        printint(-1, va_arg(ap, uint64), 10, 1); i+=1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
        printint(-1, va_arg(ap, uint64), 10, 1); i+=2;
      } else if(c0 == 'u'){
        printint(-1, va_arg(ap, uint32), 10, 0);
      } else if(c0 == 'l' && c1 == 'u'){
        printint(-1, va_arg(ap, uint64), 10, 0); i+=1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
        printint(-1, va_arg(ap, uint64), 10, 0); i+=2;
      } else if(c0 == 'x'){
        printint(-1, va_arg(ap, uint32), 16, 0);
      } else if(c0 == 'l' && c1 == 'x'){
        printint(-1, va_arg(ap, uint64), 16, 0); i+=1;
      } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
        printint(-1, va_arg(ap, uint64), 16, 0); i+=2;
      } else if(c0 == 'p'){
        // 我们不能直接用 printptr(fd)，因此自己实现 buffer 版本
        uint64 x = va_arg(ap, uint64);
        sprint_putc(b, '0');
        sprint_putc(b, 'x');
        for(int j = 0; j < (sizeof(uint64)*2); j++, x <<= 4)
          sprint_putc(b, digits[x >> (sizeof(uint64)*8 - 4)]);
      } else if(c0 == 'c'){
        sprint_putc(b, va_arg(ap, uint32));
      } else if(c0 == 's'){
        if((s = va_arg(ap, char*)) == 0)
          s = "(null)";
        for(; *s; s++)
          sprint_putc(b, *s);
      } else if(c0 == '%'){
        sprint_putc(b, '%');
      } else {
        sprint_putc(b, '%');
        sprint_putc(b, c0);
      }

      state = 0;
    }
  }
}
int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  struct sprintbuf b;
  b.buf = buf;
  b.n   = n;
  b.i   = 0;

  if(n <= 0)
    return 0;

  bvprintf(&b, fmt, ap);

  // 末尾补 '\0'
  if(b.i < n)
    buf[b.i] = '\0';
  else
    buf[n-1] = '\0';

  return b.i;   // 返回理论写入长度（不含 '\0'）
}
int
snprintf(char *buf, int n, const char *fmt, ...)
{
  va_list ap;
  va_start(ap, fmt);
  int r = vsnprintf(buf, n, fmt, ap);
  va_end(ap);
  return r;
}
