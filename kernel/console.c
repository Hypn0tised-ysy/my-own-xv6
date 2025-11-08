#include "def.h"
void consoleputc(int) {}

void consputc(int c) { uart_putc(c); }
void consputs(char *s) {uart_puts(s);}