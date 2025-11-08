#include "def.h"

void test_printf_basic() {
  printf("Testing integer: %d\n", 42);
  printf("Testing negative: %d\n", -123);
  printf("Testing zero: %d\n", 0);
  printf("Testing hex: 0x%x\n", 0xABC);
  printf("Testing string: %s\n", "Hello");
  printf("Testing char: %c\n", 'X');
  printf("Testing percent: %%\n");
}
void test_printf_edge_cases() {
  printf("INT_MAX: %d\n", 2147483647);
  printf("INT_MIN: %d\n", -2147483648);
  printf("NULL string: %s\n", (char *)0);
  printf("Empty string: %s\n", "");
}
void test_clear_line() {
  printf("CLEAR_LINE TESTS START:\n");
  printf("This line will be cleared.");
  clear_line();
  printf("Line cleared!\n");
  printf("CLEAR_LINE TESTS END:\n\n");
}
void test_printf_color() {
  printf("PRINTF_COLOR TESTS START:\n");
  printf_color(RED, "This is red text.\n");
  printf_color(GREEN, "This is green text.\n");
  printf_color(BLUE, "This is blue text.\n");
  printf_color(CYAN, "This is cyan text.\n");
  printf("PRINTF_COLOR TESTS END\n\n");
}
void test_clear_screen() {
  printf("CLEAR_SCREEN TESTS START:\n");
  printf("This screen will be cleared in seconds...\n");
  // Simulate delay
  for (volatile int i = 0; i < 1000000000; i++)
    ;
  clear_screen();
  printf("Screen cleared!\n");
  printf("CLEAR_SCREEN TESTS END\n\n");
}
void kernel_main() {
  uart_puts("Hello OS from Hypnotised\n");
  test_printf_basic();
  test_printf_edge_cases();
  test_clear_line();
  test_printf_color();
  test_clear_screen();
}