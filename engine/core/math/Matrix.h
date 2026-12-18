#ifndef MATRIX_H
#define MATRIX_H

#include <cstddef>
#include <stdexcept>
#include "Utils.h"
#include <print>

namespace Math {

template<class T, unsigned char Rows, unsigned char Cols>
class Matrix {
private:
    T data[static_cast<std::size_t>(Rows) * Cols]{};

public:
    Matrix() = default;
    ~Matrix() = default;

    static constexpr unsigned char rows() { return Rows; }
    static constexpr unsigned char cols() { return Cols; }

    T& operator()(unsigned char i, unsigned char j) {
        if (i >= Rows || j >= Cols) throw std::out_of_range("Matrix index out of range");
        return data[i * Cols + j];
    }

    const T& operator()(unsigned char i, unsigned char j) const {
        if (i >= Rows || j >= Cols) throw std::out_of_range("Matrix index out of range");
        return data[i * Cols + j];
    }

    Matrix operator+(const Matrix& other) const {
        Matrix result;
        for (std::size_t i = 0; i < Rows * Cols; ++i) {
            result.data[i] = data[i] + other.data[i];
        }
        return result;
    }
    Matrix& operator+=(const Matrix& other) {
        for (std::size_t i = 0; i < Rows * Cols; ++i) {
            data[i] += other.data[i];
        }
        return *this;
    }
    
    Matrix& operator*(T scalar) const {
        for (std::size_t i = 0; i < Rows * Cols; ++i) {
            data[i] *= scalar;
        }
        return *this;
    }

    Matrix identity() {
        Matrix result;
        for (unsigned char i = 0; i < Rows && i < Cols; ++i)
            result(i, i) = Math::one<T>();
        return result;
    }

    void print() const {
        std::print("[");
        for (std::size_t i = 0; i < static_cast<std::size_t>(Rows) * Cols; ++i) {
            if (i > 0) std::print(", ");
            std::print("{}", data[i]);
            if (i % Cols == 0) {
                std::print("\n");
            }
        }
        std::print("]");
    }
};

using Mat2x2 = Matrix<float, 2, 2>;
using Mat3x3 = Matrix<float, 3, 3>;
using Mat4x4 = Matrix<float, 4, 4>;

Mat4x4 perspective_view_matrix(int fov_degrees, float aspect, float near, float far) {
    float fov = fov_degrees*(std::numbers::pi_v<float>/180);
    float f = 1.0f / tanf(fov * 0.5f);
    Mat4x4 result;
    result(0,0) = f/aspect;
    result(1,1) = f;
    result(2,2) = (far + near) / (near - far);
    result(2,3) = -1.0f;
    result(3,2) = (2.0f * far * near) / (near - far);
    
    return result;
}
}
#endif