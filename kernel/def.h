#include "color.h"

// console.c
void consoleinit(void);
void consoleintr(int);
void consputc(int);
void consputs(char *s);

// printf.c
int printf(char *, ...) __attribute__((format(printf, 1, 2)));
void panic(char *) __attribute__((noreturn));
void printfinit(void);
void printf_color(int color,char *fmt, ...);

void clear_line(void);
void clear_screen(void);

void cursor_goto_xy(int x, int y);

// uart.c
void uartinit(void);
void uartintr(void);
void uartwrite(char[], int);
void uartputc_sync(int);
int uartgetc(void);

void uart_putc(char c);
void uart_puts(const char *s);
