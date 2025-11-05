#define UART0 0x10000000UL

#define LSR_OFFSET 5
#define THR_OFFSET 0

#define LSR_TX_IDLE (1 << 5)

static inline volatile unsigned char *reg(unsigned long base, int offset) {
  return (volatile unsigned char *)(base + offset);
}

void uart_putc(char c) {
  // 等待直到 UART 发送缓冲区空闲
  while ((*reg(UART0, LSR_OFFSET) & LSR_TX_IDLE) == 0)
    ;
  // 将字符写入 UART 发送缓冲区
  *reg(UART0, THR_OFFSET) = c;
}

void uart_puts(const char *s) {
  while (*s) {
    uart_putc(*s++);
  }
}