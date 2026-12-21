pub const Matrix = @This();

pub fn create(comptime T : type, rows : usize, cols : usize) type {
    return struct {
        data : [rows * cols]T,

        const Self = @This();

        pub fn zero() Self {
            return .{
                .data = std.mem.zeroes([rows * cols]T),
            };
        }
        pub fn one() Self {
            const data : [rows * cols]T = undefined;
            @memset(&data, 1);
            return .{
                .data = data,
            };
        }
        
        pub fn getRows() usize {return rows;}
        pub fn getCols() usize {return cols;}

        pub fn get(self : *const Self, i : usize, j : usize) *T {
            return &self.data[i * cols + j];
        }
        pub fn getCopy(self : *const Self, i : usize, j : usize) T {
            return self.data[i * cols + j];
        }

        pub fn set(self : *Self, i : usize, j : usize, v : T) void {
            self.data[i * cols + j] = v;
        }

        pub fn identity() Self {
            var result : Self = zero();
            for (0..result.data.len) |i| {
                if (i < cols and i < rows) result.set(i, i, 1);
            }
            return result;
        }

        pub const ops = struct {
            pub fn add(a : Self, b : Self) Self {
                var result : Self = undefined;
                for (0..rows*cols) |i| {
                    result.data[i] = a.data[i] + b.data[i];
                }
                return result;
            }
            pub fn sub(a : Self, b : Self) Self {
                var result : Self = undefined;
                for (0..rows*cols) |i| {
                    result.data[i] = a.data[i] - b.data[i];
                }
                return result;
            }
            pub fn scalar(self : *Self, s : T) void {
                for (0..rows*cols) |i| {
                    self.data[i] = self.data[i]*s;
                }
            }
        };
    };
}

pub const Mat2x2 = create(f32, 2, 2);
pub const Mat3x3 = create(f32, 3, 3);
pub const Mat4x4 = create(f32, 4, 4);


pub const vec_mat_ops = struct {
    pub fn mult_mat2x2_vec2x2(mat : Mat2x2, vec : Vector.Vec2) @TypeOf(vec) {
        var result : @TypeOf(vec) = .zero();
        result.x = mat.getCopy(0, 0) * vec.x + mat.getCopy(0, 1) * vec.y;
        result.y = mat.getCopy(1, 0) * vec.x + mat.getCopy(1, 1) * vec.y;
        return result;
    }
    pub fn mult_mat3x3_vec3x3(mat : Mat3x3, vec : Vector.Vec3) @TypeOf(vec) {
        var result : @TypeOf(vec) = .zero();
        result.x = mat.getCopy(0, 0) * vec.x + mat.getCopy(0, 1) * vec.y + mat.getCopy(0, 2) * vec.z;
        result.y = mat.getCopy(1, 0) * vec.x + mat.getCopy(1, 1) * vec.y + mat.getCopy(1, 2) * vec.z;
        result.z = mat.getCopy(2, 0) * vec.x + mat.getCopy(2, 1) * vec.y + mat.getCopy(2, 2) * vec.z;
        return result;
    }
    pub fn mult_mat4x4_vec4x4(mat : Mat4x4, vec : Vector.Vec4) @TypeOf(vec) {
        var result : @TypeOf(vec) = .zero();
        result.x = mat.getCopy(0, 0) * vec.x + mat.getCopy(0, 1) * vec.y + mat.getCopy(0, 2) * vec.z + mat.getCopy(0, 3) * vec.w;
        result.y = mat.getCopy(1, 0) * vec.x + mat.getCopy(1, 1) * vec.y + mat.getCopy(1, 2) * vec.z + mat.getCopy(1, 3) * vec.w;
        result.z = mat.getCopy(2, 0) * vec.x + mat.getCopy(2, 1) * vec.y + mat.getCopy(2, 2) * vec.z + mat.getCopy(2, 3) * vec.w;
        result.z = mat.getCopy(3, 0) * vec.x + mat.getCopy(3, 1) * vec.y + mat.getCopy(3, 2) * vec.z + mat.getCopy(3, 3) * vec.w;
        return result;
    }

    pub fn perspective_view_matrix(fov : f32, aspect : f32, near : f32, far : f32) Mat4x4 {
        const f = 1.0 / @tan(fov * 0.5);
        var result : Mat4x4 = .zero();
        result.set(0,0,f/aspect);
        result.set(1,1, f);
        result.set(2,2, (far + near) / (near - far));
        result.set(2,3, -1.0);
        result.set(3,2, (2.0 * far * near) / (near - far));
        return result;
    }
    pub fn rotate_mat2x2(a : Vector.Vec2, angle : f32) Vector.Vec2 {
        var mat : Mat2x2 = .zero();
        mat.set(0, 0, @cos(angle));
        mat.set(0, 1, -@sin(angle));
        mat.set(1, 0, @sin(angle));
        mat.set(1, 1, @cos(angle));
        return mult_mat2x2_vec2x2(mat, a);
    }
    pub fn rotate_around(a: Vector.Vec2, pivot: Vector.Vec2, angle: f32) Vector.Vec2 {
        const translated = Vector.ops.sub_vec2(a, pivot);
        const rotated = rotate_mat2x2(translated, angle);
        return Vector.ops.add_vec2(rotated, pivot);
    }
};

const std = @import("std");
const root = @import("../root.zig");
const Vector = root.Vector;