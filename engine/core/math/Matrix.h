// Matrix.h
#ifndef MATRIX_H
#define MATRIX_H

#include <cstddef>
#include <stdexcept>

namespace Math {

template<class T, unsigned char Rows, unsigned char Cols>
class Matrix
{
    T data[static_cast<std::size_t>(Rows) * Cols]{};

public:
    Matrix() = default;
    ~Matrix() = default;

    static constexpr unsigned char rows() { return Rows; }
    static constexpr unsigned char cols() { return Cols; }

    T& operator()(unsigned char r, unsigned char c)
    {
        if (r >= Rows || c >= Cols) throw std::out_of_range("Matrix index");
        return data[r * Cols + c];
    }

    const T& operator()(unsigned char r, unsigned char c) const
    {
        if (r >= Rows || c >= Cols) throw std::out_of_range("Matrix index");
        return data[r * Cols + c];
    }
};

using Mat2x2 = Matrix<float, 2, 2>;
using Mat3x3 = Matrix<float, 3, 3>;
using Mat4x4 = Matrix<float, 4, 4>;

} // namespace Math

#endif