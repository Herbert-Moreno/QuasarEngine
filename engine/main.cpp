#include <print>
#include "./core/math/Matrix.h"

int main() {
  Math::Mat3x3 m2;
  m2 = m2.identity();

  std::println("Hello Zig");
  m2.print();

  return 0;
}