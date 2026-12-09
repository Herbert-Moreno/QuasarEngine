#ifndef VECTOR_H
#define VECTOR_H

#include <cstddef>
#include <stdexcept>

namespace Math {

template<class T, unsigned char Size>
class Vector {
private:
  T data[static_cast<std::size_t>(Size)]{};

public:
  Vector() = default;
  ~Vector() = default;

  static constexpr unsigned char size() { return Size; }

  T& operator()(unsigned char i) {
    if (i >= Size) throw std::out_of_range("Vector index out of range");
    return data[i];
  }

  const T& operator()(unsigned char i) const {
    if (i >= Size) throw std::out_of_range("Vector index out of range");
    return data[i];
  }

  Vector operator+(const Vector& other) const {
    if (other.size < this->size) throw std::length_error("Vector size mismatch");
    Vector result;
    for (std::size_t i = 0; i < Size; ++i) {
      result.data[i] = data[i] + other.data[i];
    }
    return result;
  }
  Vector& operator+=(const Vector& other) {
    if (other.size < this->size) throw std::length_error("Vector size mismatch");
    for (std::size_t i = 0; i < Size; ++i) {
      data[i] += other.data[i];
    }
    return *this;
  }
  Vector& operator+=(T scalar) {
    for (std::size_t i = 0; i < Size; ++i) {
      data[i] += scalar;
    }
    return *this;
  }

  Vector operator-(const Vector& other) const {
    if (other.size < this->size) throw std::length_error("Vector size mismatch");
    Vector result;
    for (std::size_t i = 0; i < Size; ++i) {
      result.data[i] = data[i] - other.data[i];
    }
    return result;
  }
  Vector& operator-=(const Vector& other) {
    if (other.size < this->size) throw std::length_error("Vector size mismatch");
    for (std::size_t i = 0; i < Size; ++i) {
      data[i] -= other.data[i];
    }
    return *this;
  }
  Vector& operator-=(T scalar) {
    for (std::size_t i = 0; i < Size; ++i) {
      data[i] -= scalar;
    }
    return *this;
  }

  T operator*(const Vector& other) const {
    if (other.size < this->size) throw std::length_error("Vector size mismatch");
    float result;
    for (std::size_t i = 0; i < Size; ++i) {
      result += data[i] * other.data[i];
    }
    return result;
  }
  Vector& operator*(T scalar) const {
    for (std::size_t i = 0; i < Size; ++i) {
      data[i] *= scalar;
    }
    return *this;
  }
  void print() const {
    std::print("[");
    for (std::size_t i = 0; i < static_cast<std::size_t>(size); ++i) {
      if (i > 0) std::print(", ");
      std::print("{}", data[i]);
    }
    std::print("]");
  }

  T& X() requires (Size >= 1) { return data[0]; }
  const T& X() const requires (Size >= 1) { return data[0]; }

  T& Y() requires (Size >= 2) { return data[1]; }
  const T& Y() const requires (Size >= 2) { return data[1]; }

  T& Z() requires (Size >= 3) { return data[2]; }
  const T& Z() const requires (Size >= 3) { return data[2]; }

  T& W() requires (Size >= 4) { return data[3]; }
  const T& W() const requires (Size >= 4) { return data[3]; }
};

using Vec2 = Vector<float, 2>;
using Vec3 = Vector<float, 3>;
using Vec4 = Vector<float, 4>;

} // namespace Math

#endif