#pragma once
#include "def.h"

void __assert_fail(const char *expr, const char *file, int line,
                   const char *func) {
  printf_color(BLUE, "Assertion failed: (%s), function %s, file %s, line %d.\n",
               expr, func, file, line);
  panic("assertion failed");
}
