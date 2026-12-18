#ifndef MATH_UTILS_H
#define MATH_UTILS_H

#include <type_traits>
#include <numbers>

namespace Math {

template <typename T>
constexpr T one() {
    if constexpr (std::is_floating_point_v<T>) {
        return 1.0f;
    } else if constexpr (std::is_integral_v<T>) {
        return 1;
    }
}
template <typename T>
constexpr T zero() {
    if constexpr (std::is_floating_point_v<T>) {
        return 0.0f;
    } else if constexpr (std::is_integral_v<T>) {
        return 0;
    }
}
}

#endif