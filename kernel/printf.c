// #include "def.h"
// #include "types.h"
// #include <stdarg.h>

// volatile int panicking = 0;
// volatile int panicked = 0;

// static char digits[] = "0123456789abcdef";

// static void printint(long long xx, int base, int sign) {
//   char buf[20];
//   int i;
//   unsigned long long x;

//   if (sign && (sign = xx < 0))
//     x = -xx;
//   else
//     x = xx;

//   i = 0;
//   do {
//     buf[i++] = digits[x % base];
//   } while ((x /= base) != 0);

//   if (sign)
//     buf[i++] = '-';

//   while (--i >= 0)
//     myconsputc(buf[i]);
// }

// static void printptr(uint64 x) {
//   int i;
//   myconsputc('0');
//   myconsputc('x');
//   for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
//     myconsputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
// }

// // Print to the console.
// int printf(char *fmt, ...) {
//   va_list ap;
//   int i, cx, c0, c1, c2;
//   char *s;

//   va_start(ap, fmt);
//   for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
//     if (cx != '%') {
//       myconsputc(cx);
//       continue;
//     }
//     i++;
//     c0 = fmt[i + 0] & 0xff;
//     c1 = c2 = 0;
//     if (c0)
//       c1 = fmt[i + 1] & 0xff;
//     if (c1)
//       c2 = fmt[i + 2] & 0xff;
//     if (c0 == 'd') {
//       printint(va_arg(ap, int), 10, 1);
//     } else if (c0 == 'l' && c1 == 'd') {
//       printint(va_arg(ap, uint64), 10, 1);
//       i += 1;
//     } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
//       printint(va_arg(ap, uint64), 10, 1);
//       i += 2;
//     } else if (c0 == 'u') {
//       printint(va_arg(ap, uint32), 10, 0);
//     } else if (c0 == 'l' && c1 == 'u') {
//       printint(va_arg(ap, uint64), 10, 0);
//       i += 1;
//     } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
//       printint(va_arg(ap, uint64), 10, 0);
//       i += 2;
//     } else if (c0 == 'x') {
//       printint(va_arg(ap, uint32), 16, 0);
//     } else if (c0 == 'l' && c1 == 'x') {
//       printint(va_arg(ap, uint64), 16, 0);
//       i += 1;
//     } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
//       printint(va_arg(ap, uint64), 16, 0);
//       i += 2;
//     } else if (c0 == 'p') {
//       printptr(va_arg(ap, uint64));
//     } else if (c0 == 'c') {
//       myconsputc(va_arg(ap, uint));
//     } else if (c0 == 's') {
//       if ((s = va_arg(ap, char *)) == 0)
//         s = "(null)";
//       for (; *s; s++)
//         myconsputc(*s);
//     } else if (c0 == '%') {
//       myconsputc('%');
//     } else if (c0 == 0) {
//       break;
//     } else {
//       // Print unknown % sequence to draw attention.
//       myconsputc('%');
//       myconsputc(c0);
//     }
//   }
//   va_end(ap);

//   return 0;
// }

// void panic(char *s) {
//   panicking = 1;
//   printf("panic: ");
//   printf("%s\n", s);
//   panicked = 1;
//   for (;;)
//     ;
// }

//
// formatted console output -- printf, panic.
//

#include <stdarg.h>

#include "def.h"

volatile int panicking = 0; // printing a panic message
volatile int panicked = 0; // spinning forever at end of a panic

// lock to avoid interleaving concurrent printf's.
static struct {
  struct spinlock lock;
} pr;

static char digits[] = "0123456789abcdef";

static void
printint(long long xx, int base, int sign)
{
  char buf[20];
  int i;
  unsigned long long x;

  if(sign && (sign = (xx < 0)))
    x = -xx;
  else
    x = xx;

  i = 0;
  do {
    buf[i++] = digits[x % base];
  } while((x /= base) != 0);

  if(sign)
    buf[i++] = '-';

  while(--i >= 0)
    consputc(buf[i]);
}

static void
printptr(uint64 x)
{
  int i;
  consputc('0');
  consputc('x');
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
}

// Print to the console.
int
printf(char *fmt, ...)
{
  va_list ap;
  int i, cx, c0, c1, c2;
  char *s;

  if(panicking == 0)
    acquire(&pr.lock);

  va_start(ap, fmt);
  for(i = 0; (cx = fmt[i] & 0xff) != 0; i++){
    if(cx != '%'){
      consputc(cx);
      continue;
    }
    i++;
    c0 = fmt[i+0] & 0xff;
    c1 = c2 = 0;
    if(c0) c1 = fmt[i+1] & 0xff;
    if(c1) c2 = fmt[i+2] & 0xff;
    if(c0 == 'd'){
      printint(va_arg(ap, int), 10, 1);
    } else if(c0 == 'l' && c1 == 'd'){
      printint(va_arg(ap, uint64), 10, 1);
      i += 1;
    } else if(c0 == 'l' && c1 == 'l' && c2 == 'd'){
      printint(va_arg(ap, uint64), 10, 1);
      i += 2;
    } else if(c0 == 'u'){
      printint(va_arg(ap, uint32), 10, 0);
    } else if(c0 == 'l' && c1 == 'u'){
      printint(va_arg(ap, uint64), 10, 0);
      i += 1;
    } else if(c0 == 'l' && c1 == 'l' && c2 == 'u'){
      printint(va_arg(ap, uint64), 10, 0);
      i += 2;
    } else if(c0 == 'x'){
      printint(va_arg(ap, uint32), 16, 0);
    } else if(c0 == 'l' && c1 == 'x'){
      printint(va_arg(ap, uint64), 16, 0);
      i += 1;
    } else if(c0 == 'l' && c1 == 'l' && c2 == 'x'){
      printint(va_arg(ap, uint64), 16, 0);
      i += 2;
    } else if(c0 == 'p'){
      printptr(va_arg(ap, uint64));
    } else if(c0 == 'c'){
      consputc(va_arg(ap, uint));
    } else if(c0 == 's'){
      if((s = va_arg(ap, char*)) == 0)
        s = "(null)";
      for(; *s; s++)
        consputc(*s);
    } else if(c0 == '%'){
      consputc('%');
    } else if(c0 == 0){
      break;
    } else {
      // Print unknown % sequence to draw attention.
      consputc('%');
      consputc(c0);
    }

  }
  va_end(ap);

  if(panicking == 0)
    release(&pr.lock);

  return 0;
}

void
panic(char *s)
{
  panicking = 1;
  printf("panic: ");
  printf("%s\n", s);
  panicked = 1; // freeze uart output from other CPUs
  for(;;)
    ;
}

void
printfinit(void)
{
  initlock(&pr.lock, "pr");
}


void clear_line(void) { consputs("\033[K"); }

void clear_screen(void) { consputs("\033[2J"); }

void cursor_goto_xy(int x, int y) {
  char buf[16];
  int i = 0;
  buf[i++] = '\033';
  buf[i++] = '[';
  if (y == 0) {
    buf[i++] = '1';
  } else {
    int ty = y;
    char tbuf[8];
    int j = 0;
    while (ty > 0) {
      tbuf[j++] = (ty % 10) + '0';
      ty /= 10;
    }
    while (--j >= 0) {
      buf[i++] = tbuf[j];
    }
  }
  buf[i++] = ';';
  if (x == 0) {
    buf[i++] = '1';
  } else {
    int tx = x;
    char tbuf[8];
    int j = 0;
    while (tx > 0) {
      tbuf[j++] = (tx % 10) + '0';
      tx /= 10;
    }
    while (--j >= 0) {
      buf[i++] = tbuf[j];
    }
  }
  buf[i++] = 'H';
  buf[i] = '\0';
  consputs(buf);
}

void printf_color(int color, char *fmt, ...) {
  char buf[32];
  int i = 0;
  buf[i++] = '\033';
  buf[i++] = '[';
  char tbuf[8];
  int j = 0;
  int tc = color;
  while (tc > 0) {
    tbuf[j++] = (tc % 10) + '0';
    tc /= 10;
  }
  while (--j >= 0) {
    buf[i++] = tbuf[j];
  }
  buf[i++] = 'm';
  buf[i] = '\0';
  consputs(buf);
  va_list ap;
  va_start(ap, fmt);
  for (i = 0; (buf[i] = fmt[i] & 0xff) != 0; i++) {
    if (buf[i] != '%') {
      myconsputc(buf[i]);
      continue;
    }
    i++;
    if (buf[i] == 's') {
      char *s = va_arg(ap, char *);
      for (; *s; s++)
        myconsputc(*s);
    }
  }
  va_end(ap);
  buf[0] = '\033';
  buf[1] = '[';
  buf[2] = '0';
  buf[3] = 'm';
  buf[4] = '\0';
  consputs(buf);
}

