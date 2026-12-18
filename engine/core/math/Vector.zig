pub const Vec2 = struct { x: f32, y: f32, 
    pub fn init(x : f32, y : f32) Vec2 {
        return .{
            .x = x,
            .y = y,
        };
    }
    pub fn splat(v : f32) Vec2 {
        return .{
            .x = v,
            .y = v,
        };
    }
    pub fn zero() Vec2 {
        return splat(0.0);
    }
};
pub const Vec3 = struct { x: f32, y: f32, z: f32, 
    pub fn init(x : f32, y : f32, z : f32) Vec3 {
        return .{
            .x = x,
            .y = y,
            .z = z,
        };
    }
    pub fn splat(v : f32) Vec3 {
        return .{
            .x = v,
            .y = v,
            .z = v,
        };
    }
    pub fn zero() Vec3 {
        return splat(0.0);
    }
};
pub const Vec4 = struct { x: f32, y: f32, z: f32, w: f32, 
    pub fn init(x : f32, y : f32, z : f32, w : f32) Vec4 {
        return .{
            .x = x,
            .y = y,
            .z = z,
            .w = w,
        };
    }
    pub fn splat(v : f32) Vec4{
        return .{
            .x = v,
            .y = v,
            .z = v,
            .w = v,
        };
    }
    pub fn zero() Vec4 {
        return splat(0.0);
    }
};

pub const ops = struct {
    //ADD
    pub fn add_vec2(a : Vec2, b: @TypeOf(a)) @TypeOf(a) {
        return .init(a.x + b.x, a.y + b.y);
    }
    pub fn add_vec3(a : Vec3, b: @TypeOf(a)) @TypeOf(a) {
        return .init(a.x + b.x, a.y + b.y, a.z + b.z);
    }
    pub fn add_vec4(a : Vec4, b: @TypeOf(a)) @TypeOf(a) {
        return .init(a.x + b.x, a.y + b.y, a.z + b.z, a.w + b.w);
    }

    //SUB
    pub fn sub_vec2(a : Vec2, b: @TypeOf(a)) @TypeOf(a) {
        return .init(a.x - b.x, a.y - b.y);
    }
    pub fn sub_vec3(a : Vec3, b: @TypeOf(a)) @TypeOf(a) {
        return .init(a.x - b.x, a.y - b.y, a.z - b.z);
    }
    pub fn sub_vec4(a : Vec4, b: @TypeOf(a)) @TypeOf(a) {
        return .init(a.x - b.x, a.y - b.y, a.z - b.z, a.w - b.w);
    }

    //SCALAR
    pub fn scale_vec2(a : Vec2, s : f32) @TypeOf(a) {
        return .init(a.x * s, a.y * s);
    }
    pub fn scale_vec3(a : Vec3, s : f32) @TypeOf(a) {
        return .init(a.x * s, a.y * s, a.z * s);
    }
    pub fn scale_vec4(a : Vec4, s : f32) @TypeOf(a) {
        return .init(a.x * s, a.y * s, a.z * s, a.w * s);
    }

    pub fn neg_vec2(a : Vec2) @TypeOf(a) {
        return .init(-a.x, -a.y);
    }
    pub fn neg_vec3(a : Vec3) @TypeOf(a) {
        return .init(-a.x, -a.y, -a.z);
    }
    pub fn neg_vec4(a : Vec4) @TypeOf(a) {
        return .init(-a.x, -a.y, -a.z, -a.w);
    }

    pub fn add_assign_vec2(a : *Vec2, b: Vec2) void {
        a.*.x = a.*.x + b.x; 
        a.*.y = a.*.y + b.y;
    }
    pub fn add_assign_vec3(a : *Vec3, b: Vec3) void {
        a.*.x = a.*.x + b.x; 
        a.*.y = a.*.y + b.y;
        a.*.z = a.*.z + b.z;
    }
    pub fn add_assign_vec4(a : *Vec4, b: Vec4) void {
        a.*.x = a.*.x + b.x;
        a.*.y = a.*.y + b.y;
        a.*.z = a.*.z + b.z;
        a.*.w = a.*.w + b.w;
    }

    pub fn sub_assign_vec2(a : *Vec2, b: Vec2) void {
        a.*.x = a.*.x - b.x; 
        a.*.y = a.*.y - b.y;
    }
    pub fn sub_assign_vec3(a : *Vec3, b: Vec3) void {
        a.*.x = a.*.x - b.x; 
        a.*.y = a.*.y - b.y;
        a.*.z = a.*.z - b.z;
    }
    pub fn sub_assign_vec4(a : *Vec4, b: Vec4) void {
        a.*.x = a.*.x - b.x;
        a.*.y = a.*.y - b.y;
        a.*.z = a.*.z - b.z;
        a.*.w = a.*.w - b.w;
    }

    pub fn scale_assign_vec2(a : *Vec2, s : f32) void {
        a.*.x = a.*.x * s;
        a.*.y = a.*.y * s;
    }
    pub fn scale_assign_vec3(a : *Vec3, s : f32) void {
        a.*.x = a.*.x * s;
        a.*.y = a.*.y * s;
        a.*.z = a.*.z * s;
    }
    pub fn scale_assign_vec4(a : *Vec4, s : f32) void {
        a.*.x = a.*.x * s;
        a.*.y = a.*.y * s;
        a.*.z = a.*.z * s;
        a.*.w = a.*.w * s;
    }

    //Dot
    pub fn dot_vec2(a : Vec2, b: @TypeOf(a)) @TypeOf(a.x) {
        return a.x * b.x + a.y * b.y;
    }
    pub fn dot_vec3(a : Vec3, b: @TypeOf(a)) @TypeOf(a.x) {
        return a.x * b.x + a.y * b.y + a.z * b.z;
    }
    pub fn dot_vec4(a : Vec4, b: @TypeOf(a)) @TypeOf(a.x) {
        return a.x * b.x + a.y * b.y + a.z * b.z + a.w * b.w;
    }

    pub fn lerp_vec2(a : Vec2, b : @TypeOf(a), t : @TypeOf(a.x)) @TypeOf(a) {
        return add_vec2(a, scale_vec2(sub_vec2(b, a), t)); 
    }
    pub fn lerp_vec3(a : Vec3, b : @TypeOf(a), t : @TypeOf(a.x)) @TypeOf(a) {
        return add_vec3(a, scale_vec3(sub_vec3(b, a), t)); 
    }
    pub fn lerp_vec4(a : Vec4, b : @TypeOf(a), t : @TypeOf(a.x)) @TypeOf(a) {
        return add_vec4(a, scale_vec4(sub_vec4(b, a), t)); 
    } 

    pub fn length_vec2(a : Vec2) @TypeOf(a.x) {
        return @sqrt(dot_vec2(a, a));
    }
    pub fn length_vec3(a : Vec3) @TypeOf(a.x) {
        return @sqrt(dot_vec3(a, a));
    }
    pub fn length_vec4(a : Vec4) @TypeOf(a.x) {
        return @sqrt(dot_vec4(a, a));
    }

    pub fn distance_vec2(a : Vec2, b : @TypeOf(a)) @TypeOf(a.x) {
        return length_vec2(sub_vec2(a, b));
    }
    pub fn distance_vec3(a : Vec3, b : @TypeOf(a)) @TypeOf(a.x) {
        return length_vec3(sub_vec3(a, b));
    }
    pub fn distance_vec4(a : Vec4, b : @TypeOf(a)) @TypeOf(a.x) {
        return length_vec4(sub_vec4(a, b));
    }
    
    pub fn perpendicular_vec2(a: Vec2) @TypeOf(a) {
        return .{ .x = -a.y, .y = a.x };
    }
    pub fn cross2_vec2(a: Vec2, b: Vec2) @TypeOf(a.x) {
        return a.x * b.y - a.y * b.x;
    }
    pub fn normalize_vec2(a: Vec2) @TypeOf(a) {
        const len = length_vec2(a);
        if (len == 0) return a;
        return scale_vec2(a, 1.0 / len);
    }

    pub fn normalize_vec3(a: Vec3) @TypeOf(a) {
        const len = length_vec3(a);
        if (len == 0) return a;
        return scale_vec3(a, 1.0 / len);
    }
    pub fn cross_vec3(a: Vec3, b: Vec3) @TypeOf(a) {
        return .{
            .x = a.y * b.z - a.z * b.y,
            .y = a.z * b.x - a.x * b.z,
            .z = a.x * b.y - a.y * b.x,
        };
    }
    pub fn reflect_vec3(v: Vec3, n: Vec3) @TypeOf(v) {
        return sub_vec3(v, scale_vec3(n, 2.0 * dot_vec3(v, n)));
    }

    
    pub fn normalize_vec4(a: Vec4) @TypeOf(a) {
        const len = length_vec4(a);
        if (len == 0) return a;
        return scale_vec4(a, 1.0 / len);
    }
    pub fn divide_by_w_vec4(a: Vec4) Vec4 {
        return .{
            .x = a.x / a.w,
            .y = a.y / a.w,
            .z = a.z / a.w,
            .w = 1.0,
        };
    }

    pub fn swap_vec2(a : *Vec2, b : @TypeOf(a)) void {
        const xsaved = a.*.x;
        const ysaved = a.*.y;
        a.*.x = b.*.x;
        b.*.x = xsaved;
        a.*.y = b.*.y;
        b.*.y = ysaved;
    }
    pub fn swap_itself_vec2(a : *Vec2) void {
        const xa = a.*.x;
        a.*.x = a.*.y;
        a.*.y = xa;
    }
};