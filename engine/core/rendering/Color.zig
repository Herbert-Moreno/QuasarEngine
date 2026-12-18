pub const Color = @This();

value : u16, //rgb 565 -> 5 bit vermelho, 6 bit verde, 5 bit azul
a : u8, //canal alpha range [0, 255]

pub fn init(v : u16, a : u8) Color {
    return .{
        .a = a,
        .value = v,
    };
}

pub fn rgba(r: u8, g: u8, b: u8, a: u8) Color {
    const r5: u16 = r >> 3;   // 0-31
    const g6: u16 = g >> 2;   // 0-63
    const b5: u16 = b >> 3;   // 0-31
    return .init((r5 << 11) | (g6 << 5) | b5, a);
}

pub fn rgb(r: u8, g: u8, b: u8) Color {
    return rgba(r,g,b,255);
}

pub fn blend(src: Color, dst_rgb565: u16) u16 {
    const dr5: u16 = (dst_rgb565 >> 11) & 0x1F;
    const dg6: u16 = (dst_rgb565 >> 5) & 0x3F;
    const db5: u16 = dst_rgb565 & 0x1F;

    const sr5: u16 = (src.value >> 11) & 0x1F;
    const sg6: u16 = (src.value >> 5) & 0x3F;
    const sb5: u16 = src.value & 0x1F;

    const a: u16 = src.a;
    const inv_a: u16 = 255 - a;

    const r5: u16 = (sr5 * a + dr5 * inv_a) / 255;
    const g6: u16 = (sg6 * a + dg6 * inv_a) / 255;
    const b5: u16 = (sb5 * a + db5 * inv_a) / 255;

    return (r5 << 11) | (g6 << 5) | b5;
}

pub const BLACK   = rgb(0, 0, 0);
pub const WHITE   = rgb(255, 255, 255);
pub const RED     = rgb(255, 0, 0);
pub const GREEN   = rgb(0, 255, 0);
pub const BLUE    = rgb(0, 0, 255);
pub const YELLOW  = rgb(255, 255, 0);
pub const CYAN    = rgb(0, 255, 255);
pub const MAGENTA = rgb(255, 0, 255);
pub const GRAY    = rgb(128, 128, 128);
pub const ORANGE  = rgb(255, 165, 0);
pub const PURPLE  = rgb(128, 0, 128);
pub const PINK    = rgb(255, 192, 203);
pub const BROWN   = rgb(165, 42, 42);