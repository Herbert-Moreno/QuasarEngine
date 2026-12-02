#include <print>
#include "./core/math/Matrix.h"

int main(int argc, char** argv) {
  Math::Mat2x2 m;

  m(0,0) = 2.0f;
  std::println("Hello Zig");
  std::printf("%f", m(0, 1));

  return 0;
}