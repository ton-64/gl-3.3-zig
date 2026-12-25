/// stripped and taken from https://github.com/zig-gamedev/zopengl
const std = @import("std");

pub const Byte = i8;
pub const Boolean = u8;
pub const Char = u8;
pub const Ubyte = u8;
pub const Short = i16;
pub const Ushort = u16;
pub const Int = c_int;
pub const Sizei = c_int;
pub const Bitfield = c_uint;
pub const Enum = c_uint;
pub const Uint = c_uint;
pub const Float = f32;
pub const Clampf = Float;
pub const Int64 = i64;
pub const Uint64 = u64;
pub const Double = f64;
pub const Clampd = Double;
pub const Intptr = isize;
pub const Sizeiptr = isize;
pub const Sync = *opaque {};

pub var cullFace: *const fn (mode: Enum) callconv(.c) void = undefined;
pub var frontFace: *const fn (mode: Enum) callconv(.c) void = undefined;
pub var hint: *const fn (target: Enum, mode: Enum) callconv(.c) void = undefined;
pub var lineWidth: *const fn (width: Float) callconv(.c) void = undefined;
pub var pointSize: *const fn (size: Float) callconv(.c) void = undefined;
pub var polygonMode: *const fn (face: Enum, mode: Enum) callconv(.c) void = undefined;
pub var scissor: *const fn (x: Int, y: Int, width: Sizei, height: Sizei) callconv(.c) void = undefined;
pub var texParameterf: *const fn (target: Enum, pname: Enum, param: Float) callconv(.c) void = undefined;
pub var texParameterfv: *const fn (target: Enum, pname: Enum, params: [*c]const Float) callconv(.c) void = undefined;
pub var texParameteri: *const fn (target: Enum, pname: Enum, param: Int) callconv(.c) void = undefined;
pub var texParameteriv: *const fn (target: Enum, pname: Enum, params: [*c]const Int) callconv(.c) void = undefined;
pub var texImage1D: *const fn (
    target: Enum,
    level: Int,
    internalformat: Enum,
    width: Sizei,
    border: Int,
    format: Enum,
    type: Enum,
    pixels: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var texImage2D: *const fn (
    target: Enum,
    level: Int,
    internalformat: Enum,
    width: Sizei,
    height: Sizei,
    border: Int,
    format: Enum,
    type: Enum,
    pixels: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var drawBuffer: *const fn (buf: Enum) callconv(.c) void = undefined;
pub var clear: *const fn (mask: Bitfield) callconv(.c) void = undefined;
pub var clearColor: *const fn (red: Float, green: Float, blue: Float, alpha: Float) callconv(.c) void = undefined;
pub var clearStencil: *const fn (s: Int) callconv(.c) void = undefined;
pub var clearDepth: *const fn (depth: Double) callconv(.c) void = undefined;
pub var stencilMask: *const fn (mask: Uint) callconv(.c) void = undefined;
pub var colorMask: *const fn (
    red: Boolean,
    green: Boolean,
    blue: Boolean,
    alpha: Boolean,
) callconv(.c) void = undefined;
pub var depthMask: *const fn (flag: Boolean) callconv(.c) void = undefined;
pub var disable: *const fn (cap: Enum) callconv(.c) void = undefined;
pub var enable: *const fn (cap: Enum) callconv(.c) void = undefined;
pub var finish: *const fn () callconv(.c) void = undefined;
pub var flush: *const fn () callconv(.c) void = undefined;
pub var blendFunc: *const fn (sfactor: Enum, dfactor: Enum) callconv(.c) void = undefined;
pub var logicOp: *const fn (opcode: Enum) callconv(.c) void = undefined;
pub var stencilFunc: *const fn (func: Enum, ref: Int, mask: Uint) callconv(.c) void = undefined;
pub var stencilOp: *const fn (fail: Enum, zfail: Enum, zpass: Enum) callconv(.c) void = undefined;
pub var depthFunc: *const fn (func: Enum) callconv(.c) void = undefined;
pub var pixelStoref: *const fn (pname: Enum, param: Float) callconv(.c) void = undefined;
pub var pixelStorei: *const fn (pname: Enum, param: Int) callconv(.c) void = undefined;
pub var readBuffer: *const fn (src: Enum) callconv(.c) void = undefined;
pub var readPixels: *const fn (
    x: Int,
    y: Int,
    width: Sizei,
    height: Sizei,
    format: Enum,
    type: Enum,
    pixels: ?*anyopaque,
) callconv(.c) void = undefined;
pub var getBooleanv: *const fn (pname: Enum, data: [*c]Boolean) callconv(.c) void = undefined;
pub var getDoublev: *const fn (pname: Enum, data: [*c]Double) callconv(.c) void = undefined;
pub var getError: *const fn () callconv(.c) Enum = undefined;
pub var getFloatv: *const fn (pname: Enum, data: [*c]Float) callconv(.c) void = undefined;
pub var getIntegerv: *const fn (pname: Enum, data: [*c]Int) callconv(.c) void = undefined;
pub var getString: *const fn (name: Enum) callconv(.c) [*c]const Ubyte = undefined;
pub var getTexImage: *const fn (
    target: Enum,
    level: Int,
    format: Enum,
    type: Enum,
    pixels: ?*anyopaque,
) callconv(.c) void = undefined;
pub var getTexParameterfv: *const fn (target: Enum, pname: Enum, params: [*c]Float) callconv(.c) void = undefined;
pub var getTexParameteriv: *const fn (target: Enum, pname: Enum, params: [*c]Int) callconv(.c) void = undefined;
pub var getTexLevelParameterfv: *const fn (
    target: Enum,
    level: Int,
    pname: Enum,
    params: [*c]Float,
) callconv(.c) void = undefined;
pub var getTexLevelParameteriv: *const fn (
    target: Enum,
    level: Int,
    pname: Enum,
    params: [*c]Int,
) callconv(.c) void = undefined;
pub var isEnabled: *const fn (cap: Enum) callconv(.c) Boolean = undefined;
pub var depthRange: *const fn (n: Double, f: Double) callconv(.c) void = undefined;
pub var viewport: *const fn (x: Int, y: Int, width: Sizei, height: Sizei) callconv(.c) void = undefined;
pub var drawArrays: *const fn (mode: Enum, first: Int, count: Sizei) callconv(.c) void = undefined;
pub var drawElements: *const fn (
    mode: Enum,
    count: Sizei,
    type: Enum,
    indices: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var polygonOffset: *const fn (factor: Float, units: Float) callconv(.c) void = undefined;
pub var copyTexImage1D: *const fn (
    target: Enum,
    level: Int,
    internalformat: Enum,
    x: Int,
    y: Int,
    width: Sizei,
    border: Int,
) callconv(.c) void = undefined;
pub var copyTexImage2D: *const fn (
    target: Enum,
    level: Int,
    internalformat: Enum,
    x: Int,
    y: Int,
    width: Sizei,
    height: Sizei,
    border: Int,
) callconv(.c) void = undefined;
pub var copyTexSubImage1D: *const fn (
    target: Enum,
    level: Int,
    xoffset: Int,
    x: Int,
    y: Int,
    width: Sizei,
) callconv(.c) void = undefined;
pub var copyTexSubImage2D: *const fn (
    target: Enum,
    level: Int,
    xoffset: Int,
    yoffset: Int,
    x: Int,
    y: Int,
    width: Sizei,
    height: Sizei,
) callconv(.c) void = undefined;
pub var texSubImage1D: *const fn (
    target: Enum,
    level: Int,
    xoffset: Int,
    width: Sizei,
    format: Enum,
    type: Enum,
    pixels: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var texSubImage2D: *const fn (
    target: Enum,
    level: Int,
    xoffset: Int,
    yoffset: Int,
    width: Sizei,
    height: Sizei,
    format: Enum,
    type: Enum,
    pixels: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var bindTexture: *const fn (target: Enum, texture: Uint) callconv(.c) void = undefined;
pub var deleteTextures: *const fn (n: Sizei, textures: [*c]const Uint) callconv(.c) void = undefined;
pub var genTextures: *const fn (n: Sizei, textures: [*c]Uint) callconv(.c) void = undefined;
pub var isTexture: *const fn (texture: Uint) callconv(.c) Boolean = undefined;
pub var drawRangeElements: *const fn (
    mode: Enum,
    start: Uint,
    end: Uint,
    count: Sizei,
    type: Enum,
    indices: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var texImage3D: *const fn (
    target: Enum,
    level: Int,
    internalformat: Enum,
    width: Sizei,
    height: Sizei,
    depth: Sizei,
    border: Int,
    format: Enum,
    type: Enum,
    pixels: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var texSubImage3D: *const fn (
    target: Enum,
    level: Int,
    xoffset: Int,
    yoffset: Int,
    zoffset: Int,
    width: Sizei,
    height: Sizei,
    depth: Sizei,
    format: Enum,
    type: Enum,
    pixels: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var copyTexSubImage3D: *const fn (
    target: Enum,
    level: Int,
    xoffset: Int,
    yoffset: Int,
    zoffset: Int,
    x: Int,
    y: Int,
    width: Sizei,
    height: Sizei,
) callconv(.c) void = undefined;
pub var activeTexture: *const fn (texture: Enum) callconv(.c) void = undefined;
pub var sampleCoverage: *const fn (value: Float, invert: Boolean) callconv(.c) void = undefined;
pub var compressedTexImage3D: *const fn (
    target: Enum,
    level: Int,
    internalformat: Enum,
    width: Sizei,
    height: Sizei,
    depth: Sizei,
    border: Int,
    imageSize: Sizei,
    data: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var compressedTexImage2D: *const fn (
    target: Enum,
    level: Int,
    internalformat: Enum,
    width: Sizei,
    height: Sizei,
    border: Int,
    imageSize: Sizei,
    data: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var compressedTexImage1D: *const fn (
    target: Enum,
    level: Int,
    internalformat: Enum,
    width: Sizei,
    border: Int,
    imageSize: Sizei,
    data: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var compressedTexSubImage3D: *const fn (
    target: Enum,
    level: Int,
    xoffset: Int,
    yoffset: Int,
    zoffset: Int,
    width: Sizei,
    height: Sizei,
    depth: Sizei,
    format: Enum,
    imageSize: Sizei,
    data: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var compressedTexSubImage2D: *const fn (
    target: Enum,
    level: Int,
    xoffset: Int,
    yoffset: Int,
    width: Sizei,
    height: Sizei,
    format: Enum,
    imageSize: Sizei,
    data: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var compressedTexSubImage1D: *const fn (
    target: Enum,
    level: Int,
    xoffset: Int,
    width: Sizei,
    format: Enum,
    imageSize: Sizei,
    data: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var getCompressedTexImage: *const fn (target: Enum, level: Int, img: ?*anyopaque) callconv(.c) void = undefined;
pub var blendFuncSeparate: *const fn (
    sfactorRGB: Enum,
    dfactorRGB: Enum,
    sfactorAlpha: Enum,
    dfactorAlpha: Enum,
) callconv(.c) void = undefined;
pub var multiDrawArrays: *const fn (
    mode: Enum,
    first: [*c]const Int,
    count: [*c]const Sizei,
    drawcount: Sizei,
) callconv(.c) void = undefined;
pub var multiDrawElements: *const fn (
    mode: Enum,
    count: [*c]const Sizei,
    type: Enum,
    indices: [*c]const ?*const anyopaque,
    drawcount: Sizei,
) callconv(.c) void = undefined;
pub var pointParameterf: *const fn (pname: Enum, param: Float) callconv(.c) void = undefined;
pub var pointParameterfv: *const fn (pname: Enum, params: [*c]const Float) callconv(.c) void = undefined;
pub var pointParameteri: *const fn (pname: Enum, param: Int) callconv(.c) void = undefined;
pub var pointParameteriv: *const fn (pname: Enum, params: [*c]const Int) callconv(.c) void = undefined;
pub var blendColor: *const fn (red: Float, green: Float, blue: Float, alpha: Float) callconv(.c) void = undefined;
pub var blendEquation: *const fn (mode: Enum) callconv(.c) void = undefined;
pub var genQueries: *const fn (n: Sizei, ids: [*c]Uint) callconv(.c) void = undefined;
pub var deleteQueries: *const fn (n: Sizei, ids: [*c]const Uint) callconv(.c) void = undefined;
pub var isQuery: *const fn (id: Uint) callconv(.c) Boolean = undefined;
pub var beginQuery: *const fn (target: Enum, id: Uint) callconv(.c) void = undefined;
pub var endQuery: *const fn (target: Enum) callconv(.c) void = undefined;
pub var getQueryiv: *const fn (target: Enum, pname: Enum, params: [*c]Int) callconv(.c) void = undefined;
pub var getQueryObjectiv: *const fn (id: Uint, pname: Enum, params: [*c]Int) callconv(.c) void = undefined;
pub var getQueryObjectuiv: *const fn (id: Uint, pname: Enum, params: [*c]Uint) callconv(.c) void = undefined;
pub var bindBuffer: *const fn (target: Enum, buffer: Uint) callconv(.c) void = undefined;
pub var deleteBuffers: *const fn (n: Sizei, buffers: [*c]const Uint) callconv(.c) void = undefined;
pub var genBuffers: *const fn (n: Sizei, buffers: [*c]Uint) callconv(.c) void = undefined;
pub var isBuffer: *const fn (buffer: Uint) callconv(.c) Boolean = undefined;
pub var bufferData: *const fn (
    target: Enum,
    size: Sizeiptr,
    data: ?*const anyopaque,
    usage: Enum,
) callconv(.c) void = undefined;
pub var bufferSubData: *const fn (
    target: Enum,
    offset: Intptr,
    size: Sizeiptr,
    data: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var getBufferSubData: *const fn (
    target: Enum,
    offset: Intptr,
    size: Sizeiptr,
    data: ?*anyopaque,
) callconv(.c) void = undefined;
pub var mapBuffer: *const fn (target: Enum, access: Enum) callconv(.c) ?*anyopaque = undefined;
pub var unmapBuffer: *const fn (target: Enum) callconv(.c) Boolean = undefined;
pub var getBufferParameteriv: *const fn (target: Enum, pname: Enum, params: [*c]Int) callconv(.c) void = undefined;
pub var getBufferPointerv: *const fn (
    target: Enum,
    pname: Enum,
    params: [*c]?*anyopaque,
) callconv(.c) void = undefined;
pub var blendEquationSeparate: *const fn (modeRGB: Enum, modeAlpha: Enum) callconv(.c) void = undefined;
pub var drawBuffers: *const fn (n: Sizei, bufs: [*c]const Enum) callconv(.c) void = undefined;
pub var stencilOpSeparate: *const fn (
    face: Enum,
    sfail: Enum,
    dpfail: Enum,
    dppass: Enum,
) callconv(.c) void = undefined;
pub var stencilFuncSeparate: *const fn (face: Enum, func: Enum, ref: Int, mask: Uint) callconv(.c) void = undefined;
pub var stencilMaskSeparate: *const fn (face: Enum, mask: Uint) callconv(.c) void = undefined;
pub var attachShader: *const fn (program: Uint, shader: Uint) callconv(.c) void = undefined;
pub var bindAttribLocation: *const fn (
    program: Uint,
    index: Uint,
    name: [*c]const Char,
) callconv(.c) void = undefined;
pub var compileShader: *const fn (shader: Uint) callconv(.c) void = undefined;
pub var createProgram: *const fn () callconv(.c) Uint = undefined;
pub var createShader: *const fn (type: Enum) callconv(.c) Uint = undefined;
pub var deleteProgram: *const fn (program: Uint) callconv(.c) void = undefined;
pub var deleteShader: *const fn (shader: Uint) callconv(.c) void = undefined;
pub var detachShader: *const fn (program: Uint, shader: Uint) callconv(.c) void = undefined;
pub var disableVertexAttribArray: *const fn (index: Uint) callconv(.c) void = undefined;
pub var enableVertexAttribArray: *const fn (index: Uint) callconv(.c) void = undefined;
pub var getActiveAttrib: *const fn (
    program: Uint,
    index: Uint,
    bufSize: Sizei,
    length: [*c]Sizei,
    size: [*c]Int,
    type: [*c]Enum,
    name: [*c]Char,
) callconv(.c) void = undefined;
pub var getActiveUniform: *const fn (
    program: Uint,
    index: Uint,
    bufSize: Sizei,
    length: [*c]Sizei,
    size: [*c]Int,
    type: [*c]Enum,
    name: [*c]Char,
) callconv(.c) void = undefined;
pub var getAttachedShaders: *const fn (
    program: Uint,
    maxCount: Sizei,
    count: [*c]Sizei,
    shaders: [*c]Uint,
) callconv(.c) void = undefined;
pub var getAttribLocation: *const fn (program: Uint, name: [*c]const Char) callconv(.c) Int = undefined;
pub var getProgramiv: *const fn (program: Uint, pname: Enum, params: [*c]Int) callconv(.c) void = undefined;
pub var getProgramInfoLog: *const fn (
    program: Uint,
    bufSize: Sizei,
    length: [*c]Sizei,
    infoLog: [*c]Char,
) callconv(.c) void = undefined;
pub var getShaderiv: *const fn (shader: Uint, pname: Enum, params: [*c]Int) callconv(.c) void = undefined;
pub var getShaderInfoLog: *const fn (
    shader: Uint,
    bufSize: Sizei,
    length: [*c]Sizei,
    infoLog: [*c]Char,
) callconv(.c) void = undefined;
pub var getShaderSource: *const fn (
    shader: Uint,
    bufSize: Sizei,
    length: [*c]Sizei,
    source: [*c]Char,
) callconv(.c) void = undefined;
pub var getUniformLocation: *const fn (program: Uint, name: [*c]const Char) callconv(.c) Int = undefined;
pub var getUniformfv: *const fn (program: Uint, location: Int, params: [*c]Float) callconv(.c) void = undefined;
pub var getUniformiv: *const fn (program: Uint, location: Int, params: [*c]Int) callconv(.c) void = undefined;
pub var getVertexAttribdv: *const fn (index: Uint, pname: Enum, params: [*c]Double) callconv(.c) void = undefined;
pub var getVertexAttribfv: *const fn (index: Uint, pname: Enum, params: [*c]Float) callconv(.c) void = undefined;
pub var getVertexAttribiv: *const fn (index: Uint, pname: Enum, params: [*c]Int) callconv(.c) void = undefined;
pub var getVertexAttribPointerv: *const fn (
    index: Uint,
    pname: Enum,
    pointer: [*c]?*anyopaque,
) callconv(.c) void = undefined;
pub var isProgram: *const fn (program: Uint) callconv(.c) Boolean = undefined;
pub var isShader: *const fn (shader: Uint) callconv(.c) Boolean = undefined;
pub var linkProgram: *const fn (program: Uint) callconv(.c) void = undefined;
pub var shaderSource: *const fn (
    shader: Uint,
    count: Sizei,
    string: [*c]const [*c]const Char,
    length: [*c]const Int,
) callconv(.c) void = undefined;
pub var useProgram: *const fn (program: Uint) callconv(.c) void = undefined;
pub var uniform1f: *const fn (location: Int, v0: Float) callconv(.c) void = undefined;
pub var uniform2f: *const fn (location: Int, v0: Float, v1: Float) callconv(.c) void = undefined;
pub var uniform3f: *const fn (location: Int, v0: Float, v1: Float, v2: Float) callconv(.c) void = undefined;
pub var uniform4f: *const fn (
    location: Int,
    v0: Float,
    v1: Float,
    v2: Float,
    v3: Float,
) callconv(.c) void = undefined;
pub var uniform1i: *const fn (location: Int, v0: Int) callconv(.c) void = undefined;
pub var uniform2i: *const fn (location: Int, v0: Int, v1: Int) callconv(.c) void = undefined;
pub var uniform3i: *const fn (location: Int, v0: Int, v1: Int, v2: Int) callconv(.c) void = undefined;
pub var uniform4i: *const fn (
    location: Int,
    v0: Int,
    v1: Int,
    v2: Int,
    v3: Int,
) callconv(.c) void = undefined;
pub var uniform1fv: *const fn (
    location: Int,
    count: Sizei,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniform2fv: *const fn (
    location: Int,
    count: Sizei,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniform3fv: *const fn (
    location: Int,
    count: Sizei,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniform4fv: *const fn (
    location: Int,
    count: Sizei,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniform1iv: *const fn (location: Int, count: Sizei, value: [*c]const Int) callconv(.c) void = undefined;
pub var uniform2iv: *const fn (location: Int, count: Sizei, value: [*c]const Int) callconv(.c) void = undefined;
pub var uniform3iv: *const fn (location: Int, count: Sizei, value: [*c]const Int) callconv(.c) void = undefined;
pub var uniform4iv: *const fn (location: Int, count: Sizei, value: [*c]const Int) callconv(.c) void = undefined;
pub var uniformMatrix2fv: *const fn (
    location: Int,
    count: Sizei,
    transpose: Boolean,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniformMatrix3fv: *const fn (
    location: Int,
    count: Sizei,
    transpose: Boolean,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniformMatrix4fv: *const fn (
    location: Int,
    count: Sizei,
    transpose: Boolean,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var validateProgram: *const fn (program: Uint) callconv(.c) void = undefined;
pub var vertexAttrib1d: *const fn (index: Uint, x: Double) callconv(.c) void = undefined;
pub var vertexAttrib1dv: *const fn (index: Uint, v: [*c]const Double) callconv(.c) void = undefined;
pub var vertexAttrib1f: *const fn (index: Uint, x: Float) callconv(.c) void = undefined;
pub var vertexAttrib1fv: *const fn (index: Uint, v: [*c]const Float) callconv(.c) void = undefined;
pub var vertexAttrib1s: *const fn (index: Uint, x: Short) callconv(.c) void = undefined;
pub var vertexAttrib1sv: *const fn (index: Uint, v: [*c]const Short) callconv(.c) void = undefined;
pub var vertexAttrib2d: *const fn (index: Uint, x: Double, y: Double) callconv(.c) void = undefined;
pub var vertexAttrib2dv: *const fn (index: Uint, v: [*c]const Double) callconv(.c) void = undefined;
pub var vertexAttrib2f: *const fn (index: Uint, x: Float, y: Float) callconv(.c) void = undefined;
pub var vertexAttrib2fv: *const fn (index: Uint, v: [*c]const Float) callconv(.c) void = undefined;
pub var vertexAttrib2s: *const fn (index: Uint, x: Short, y: Short) callconv(.c) void = undefined;
pub var vertexAttrib2sv: *const fn (index: Uint, v: [*c]const Short) callconv(.c) void = undefined;
pub var vertexAttrib3d: *const fn (index: Uint, x: Double, y: Double, z: Double) callconv(.c) void = undefined;
pub var vertexAttrib3dv: *const fn (index: Uint, v: [*c]const Double) callconv(.c) void = undefined;
pub var vertexAttrib3f: *const fn (index: Uint, x: Float, y: Float, z: Float) callconv(.c) void = undefined;
pub var vertexAttrib3fv: *const fn (index: Uint, v: [*c]const Float) callconv(.c) void = undefined;
pub var vertexAttrib3s: *const fn (index: Uint, x: Short, y: Short, z: Short) callconv(.c) void = undefined;
pub var vertexAttrib3sv: *const fn (index: Uint, v: [*c]const Short) callconv(.c) void = undefined;
pub var vertexAttrib4Nbv: *const fn (index: Uint, v: [*c]const Byte) callconv(.c) void = undefined;
pub var vertexAttrib4Niv: *const fn (index: Uint, v: [*c]const Int) callconv(.c) void = undefined;
pub var vertexAttrib4Nsv: *const fn (index: Uint, v: [*c]const Short) callconv(.c) void = undefined;
pub var vertexAttrib4Nub: *const fn (
    index: Uint,
    x: Ubyte,
    y: Ubyte,
    z: Ubyte,
    w: Ubyte,
) callconv(.c) void = undefined;
pub var vertexAttrib4Nubv: *const fn (index: Uint, v: [*c]const Ubyte) callconv(.c) void = undefined;
pub var vertexAttrib4Nuiv: *const fn (index: Uint, v: [*c]const Uint) callconv(.c) void = undefined;
pub var vertexAttrib4Nusv: *const fn (index: Uint, v: [*c]const Ushort) callconv(.c) void = undefined;
pub var vertexAttrib4bv: *const fn (index: Uint, v: [*c]const Byte) callconv(.c) void = undefined;
pub var vertexAttrib4d: *const fn (
    index: Uint,
    x: Double,
    y: Double,
    z: Double,
    w: Double,
) callconv(.c) void = undefined;
pub var vertexAttrib4dv: *const fn (index: Uint, v: [*c]const Double) callconv(.c) void = undefined;
pub var vertexAttrib4f: *const fn (
    index: Uint,
    x: Float,
    y: Float,
    z: Float,
    w: Float,
) callconv(.c) void = undefined;
pub var vertexAttrib4fv: *const fn (index: Uint, v: [*c]const Float) callconv(.c) void = undefined;
pub var vertexAttrib4iv: *const fn (index: Uint, v: [*c]const Int) callconv(.c) void = undefined;
pub var vertexAttrib4s: *const fn (
    index: Uint,
    x: Short,
    y: Short,
    z: Short,
    w: Short,
) callconv(.c) void = undefined;
pub var vertexAttrib4sv: *const fn (index: Uint, v: [*c]const Short) callconv(.c) void = undefined;
pub var vertexAttrib4ubv: *const fn (index: Uint, v: [*c]const Ubyte) callconv(.c) void = undefined;
pub var vertexAttrib4uiv: *const fn (index: Uint, v: [*c]const Uint) callconv(.c) void = undefined;
pub var vertexAttrib4usv: *const fn (index: Uint, v: [*c]const Ushort) callconv(.c) void = undefined;
pub var vertexAttribPointer: *const fn (
    index: Uint,
    size: Int,
    type: Enum,
    normalized: Boolean,
    stride: Sizei,
    pointer: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var uniformMatrix2x3fv: *const fn (
    location: Int,
    count: Sizei,
    transpose: Boolean,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniformMatrix3x2fv: *const fn (
    location: Int,
    count: Sizei,
    transpose: Boolean,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniformMatrix2x4fv: *const fn (
    location: Int,
    count: Sizei,
    transpose: Boolean,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniformMatrix4x2fv: *const fn (
    location: Int,
    count: Sizei,
    transpose: Boolean,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniformMatrix3x4fv: *const fn (
    location: Int,
    count: Sizei,
    transpose: Boolean,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var uniformMatrix4x3fv: *const fn (
    location: Int,
    count: Sizei,
    transpose: Boolean,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var colorMaski: *const fn (
    index: Uint,
    r: Boolean,
    g: Boolean,
    b: Boolean,
    a: Boolean,
) callconv(.c) void = undefined;
pub var getBooleani_v: *const fn (target: Enum, index: Uint, data: [*c]Boolean) callconv(.c) void = undefined;
pub var getIntegeri_v: *const fn (target: Enum, index: Uint, data: [*c]Int) callconv(.c) void = undefined;
pub var enablei: *const fn (target: Enum, index: Uint) callconv(.c) void = undefined;
pub var disablei: *const fn (target: Enum, index: Uint) callconv(.c) void = undefined;
pub var isEnabledi: *const fn (target: Enum, index: Uint) callconv(.c) Boolean = undefined;
pub var beginTransformFeedback: *const fn (primitiveMode: Enum) callconv(.c) void = undefined;
pub var endTransformFeedback: *const fn () callconv(.c) void = undefined;
pub var bindBufferRange: *const fn (
    target: Enum,
    index: Uint,
    buffer: Uint,
    offset: Intptr,
    size: Sizeiptr,
) callconv(.c) void = undefined;
pub var bindBufferBase: *const fn (target: Enum, index: Uint, buffer: Uint) callconv(.c) void = undefined;
pub var transformFeedbackVaryings: *const fn (
    program: Uint,
    count: Sizei,
    varyings: [*c]const [*c]const Char,
    bufferMode: Enum,
) callconv(.c) void = undefined;
pub var getTransformFeedbackVarying: *const fn (
    program: Uint,
    index: Uint,
    bufSize: Sizei,
    length: [*c]Sizei,
    size: [*c]Sizei,
    type: [*c]Enum,
    name: [*c]Char,
) callconv(.c) void = undefined;
pub var clampColor: *const fn (target: Enum, clamp: Enum) callconv(.c) void = undefined;
pub var beginConditionalRender: *const fn (id: Uint, mode: Enum) callconv(.c) void = undefined;
pub var endConditionalRender: *const fn () callconv(.c) void = undefined;
pub var vertexAttribIPointer: *const fn (
    index: Uint,
    size: Int,
    type: Enum,
    stride: Sizei,
    pointer: ?*const anyopaque,
) callconv(.c) void = undefined;
pub var getVertexAttribIiv: *const fn (index: Uint, pname: Enum, params: [*c]Int) callconv(.c) void = undefined;
pub var getVertexAttribIuiv: *const fn (index: Uint, pname: Enum, params: [*c]Uint) callconv(.c) void = undefined;
pub var vertexAttribI1i: *const fn (index: Uint, x: Int) callconv(.c) void = undefined;
pub var vertexAttribI2i: *const fn (index: Uint, x: Int, y: Int) callconv(.c) void = undefined;
pub var vertexAttribI3i: *const fn (index: Uint, x: Int, y: Int, z: Int) callconv(.c) void = undefined;
pub var vertexAttribI4i: *const fn (index: Uint, x: Int, y: Int, z: Int, w: Int) callconv(.c) void = undefined;
pub var vertexAttribI1ui: *const fn (index: Uint, x: Uint) callconv(.c) void = undefined;
pub var vertexAttribI2ui: *const fn (index: Uint, x: Uint, y: Uint) callconv(.c) void = undefined;
pub var vertexAttribI3ui: *const fn (index: Uint, x: Uint, y: Uint, z: Uint) callconv(.c) void = undefined;
pub var vertexAttribI4ui: *const fn (index: Uint, x: Uint, y: Uint, z: Uint, w: Uint) callconv(.c) void = undefined;
pub var vertexAttribI1iv: *const fn (index: Uint, v: [*c]const Int) callconv(.c) void = undefined;
pub var vertexAttribI2iv: *const fn (index: Uint, v: [*c]const Int) callconv(.c) void = undefined;
pub var vertexAttribI3iv: *const fn (index: Uint, v: [*c]const Int) callconv(.c) void = undefined;
pub var vertexAttribI4iv: *const fn (index: Uint, v: [*c]const Int) callconv(.c) void = undefined;
pub var vertexAttribI1uiv: *const fn (index: Uint, v: [*c]const Uint) callconv(.c) void = undefined;
pub var vertexAttribI2uiv: *const fn (index: Uint, v: [*c]const Uint) callconv(.c) void = undefined;
pub var vertexAttribI3uiv: *const fn (index: Uint, v: [*c]const Uint) callconv(.c) void = undefined;
pub var vertexAttribI4uiv: *const fn (index: Uint, v: [*c]const Uint) callconv(.c) void = undefined;
pub var vertexAttribI4bv: *const fn (index: Uint, v: [*c]const Byte) callconv(.c) void = undefined;
pub var vertexAttribI4sv: *const fn (index: Uint, v: [*c]const Short) callconv(.c) void = undefined;
pub var vertexAttribI4ubv: *const fn (index: Uint, v: [*c]const Ubyte) callconv(.c) void = undefined;
pub var vertexAttribI4usv: *const fn (index: Uint, v: [*c]const Ushort) callconv(.c) void = undefined;
pub var getUniformuiv: *const fn (program: Uint, location: Int, params: [*c]Uint) callconv(.c) void = undefined;
pub var bindFragDataLocation: *const fn (
    program: Uint,
    color: Uint,
    name: [*c]const Char,
) callconv(.c) void = undefined;
pub var getFragDataLocation: *const fn (program: Uint, name: [*c]const Char) callconv(.c) Int = undefined;
pub var uniform1ui: *const fn (location: Int, v0: Uint) callconv(.c) void = undefined;
pub var uniform2ui: *const fn (location: Int, v0: Uint, v1: Uint) callconv(.c) void = undefined;
pub var uniform3ui: *const fn (location: Int, v0: Uint, v1: Uint, v2: Uint) callconv(.c) void = undefined;
pub var uniform4ui: *const fn (location: Int, v0: Uint, v1: Uint, v2: Uint, v3: Uint) callconv(.c) void = undefined;
pub var uniform1uiv: *const fn (location: Int, count: Sizei, value: [*c]const Uint) callconv(.c) void = undefined;
pub var uniform2uiv: *const fn (location: Int, count: Sizei, value: [*c]const Uint) callconv(.c) void = undefined;
pub var uniform3uiv: *const fn (location: Int, count: Sizei, value: [*c]const Uint) callconv(.c) void = undefined;
pub var uniform4uiv: *const fn (location: Int, count: Sizei, value: [*c]const Uint) callconv(.c) void = undefined;
pub var texParameterIiv: *const fn (target: Enum, pname: Enum, params: [*c]const Int) callconv(.c) void = undefined;
pub var texParameterIuiv: *const fn (
    target: Enum,
    pname: Enum,
    params: [*c]const Uint,
) callconv(.c) void = undefined;
pub var getTexParameterIiv: *const fn (target: Enum, pname: Enum, params: [*c]Int) callconv(.c) void = undefined;
pub var getTexParameterIuiv: *const fn (target: Enum, pname: Enum, params: [*c]Uint) callconv(.c) void = undefined;
pub var clearBufferiv: *const fn (buffer: Enum, drawbuffer: Int, value: [*c]const Int) callconv(.c) void = undefined;
pub var clearBufferuiv: *const fn (
    buffer: Enum,
    drawbuffer: Int,
    value: [*c]const Uint,
) callconv(.c) void = undefined;
pub var clearBufferfv: *const fn (
    buffer: Enum,
    drawbuffer: Int,
    value: [*c]const Float,
) callconv(.c) void = undefined;
pub var clearBufferfi: *const fn (
    buffer: Enum,
    drawbuffer: Int,
    depth: Float,
    stencil: Int,
) callconv(.c) void = undefined;
pub var getStringi: *const fn (name: Enum, index: Uint) callconv(.c) [*c]const Ubyte = undefined;
pub var isRenderbuffer: *const fn (renderbuffer: Uint) callconv(.c) Boolean = undefined;
pub var bindRenderbuffer: *const fn (target: Enum, renderbuffer: Uint) callconv(.c) void = undefined;
pub var deleteRenderbuffers: *const fn (n: Sizei, renderbuffers: [*c]const Uint) callconv(.c) void = undefined;
pub var genRenderbuffers: *const fn (n: Sizei, renderbuffers: [*c]Uint) callconv(.c) void = undefined;
pub var renderbufferStorage: *const fn (
    target: Enum,
    internalformat: Enum,
    width: Sizei,
    height: Sizei,
) callconv(.c) void = undefined;
pub var getRenderbufferParameteriv: *const fn (
    target: Enum,
    pname: Enum,
    params: [*c]Int,
) callconv(.c) void = undefined;
pub var isFramebuffer: *const fn (framebuffer: Uint) callconv(.c) Boolean = undefined;
pub var bindFramebuffer: *const fn (target: Enum, framebuffer: Uint) callconv(.c) void = undefined;
pub var deleteFramebuffers: *const fn (n: Sizei, framebuffers: [*c]const Uint) callconv(.c) void = undefined;
pub var genFramebuffers: *const fn (n: Sizei, framebuffers: [*c]Uint) callconv(.c) void = undefined;
pub var checkFramebufferStatus: *const fn (target: Enum) callconv(.c) Enum = undefined;
pub var framebufferTexture1D: *const fn (
    target: Enum,
    attachment: Enum,
    textarget: Enum,
    texture: Uint,
    level: Int,
) callconv(.c) void = undefined;
pub var framebufferTexture2D: *const fn (
    target: Enum,
    attachment: Enum,
    textarget: Enum,
    texture: Uint,
    level: Int,
) callconv(.c) void = undefined;
pub var framebufferTexture3D: *const fn (
    target: Enum,
    attachment: Enum,
    textarget: Enum,
    texture: Uint,
    level: Int,
    zoffset: Int,
) callconv(.c) void = undefined;
pub var framebufferRenderbuffer: *const fn (
    target: Enum,
    attachment: Enum,
    renderbuffertarget: Enum,
    renderbuffer: Uint,
) callconv(.c) void = undefined;
pub var getFramebufferAttachmentParameteriv: *const fn (
    target: Enum,
    attachment: Enum,
    pname: Enum,
    params: [*c]Int,
) callconv(.c) void = undefined;
pub var generateMipmap: *const fn (target: Enum) callconv(.c) void = undefined;
pub var blitFramebuffer: *const fn (
    srcX0: Int,
    srcY0: Int,
    srcX1: Int,
    srcY1: Int,
    dstX0: Int,
    dstY0: Int,
    dstX1: Int,
    dstY1: Int,
    mask: Bitfield,
    filter: Enum,
) callconv(.c) void = undefined;
pub var renderbufferStorageMultisample: *const fn (
    target: Enum,
    samples: Sizei,
    internalformat: Enum,
    width: Sizei,
    height: Sizei,
) callconv(.c) void = undefined;
pub var framebufferTextureLayer: *const fn (
    target: Enum,
    attachment: Enum,
    texture: Uint,
    level: Int,
    layer: Int,
) callconv(.c) void = undefined;
pub var mapBufferRange: *const fn (
    target: Enum,
    offset: Intptr,
    length: Sizeiptr,
    access: Bitfield,
) callconv(.c) ?*anyopaque = undefined;
pub var flushMappedBufferRange: *const fn (
    target: Enum,
    offset: Intptr,
    length: Sizeiptr,
) callconv(.c) void = undefined;
pub var bindVertexArray: *const fn (array: Uint) callconv(.c) void = undefined;
pub var deleteVertexArrays: *const fn (n: Sizei, arrays: [*c]const Uint) callconv(.c) void = undefined;
pub var genVertexArrays: *const fn (n: Sizei, arrays: [*c]Uint) callconv(.c) void = undefined;
pub var isVertexArray: *const fn (array: Uint) callconv(.c) Boolean = undefined;
pub var drawArraysInstanced: *const fn (
    mode: Enum,
    first: Int,
    count: Sizei,
    instancecount: Sizei,
) callconv(.c) void = undefined;
pub var drawElementsInstanced: *const fn (
    mode: Enum,
    count: Sizei,
    type: Enum,
    indices: ?*const anyopaque,
    instancecount: Sizei,
) callconv(.c) void = undefined;
pub var texBuffer: *const fn (target: Enum, internalformat: Enum, buffer: Uint) callconv(.c) void = undefined;
pub var primitiveRestartIndex: *const fn (index: Uint) callconv(.c) void = undefined;
pub var copyBufferSubData: *const fn (
    readTarget: Enum,
    writeTarget: Enum,
    readOffset: Intptr,
    writeOffset: Intptr,
    size: Sizeiptr,
) callconv(.c) void = undefined;
pub var getUniformIndices: *const fn (
    program: Uint,
    uniformCount: Sizei,
    uniformNames: [*c]const [*c]const Char,
    uniformIndices: [*c]Uint,
) callconv(.c) void = undefined;
pub var getActiveUniformsiv: *const fn (
    program: Uint,
    uniformCount: Sizei,
    uniformIndices: [*c]const Uint,
    pname: Enum,
    params: [*c]Int,
) callconv(.c) void = undefined;
pub var getActiveUniformName: *const fn (
    program: Uint,
    uniformIndex: Uint,
    bufSize: Sizei,
    length: [*c]Sizei,
    uniformName: [*c]Char,
) callconv(.c) void = undefined;
pub var getUniformBlockIndex: *const fn (
    program: Uint,
    uniformBlockName: [*c]const Char,
) callconv(.c) Uint = undefined;
pub var getActiveUniformBlockiv: *const fn (
    program: Uint,
    uniformBlockIndex: Uint,
    pname: Enum,
    params: [*c]Int,
) callconv(.c) void = undefined;
pub var getActiveUniformBlockName: *const fn (
    program: Uint,
    uniformBlockIndex: Uint,
    bufSize: Sizei,
    length: [*c]Sizei,
    uniformBlockName: [*c]Char,
) callconv(.c) void = undefined;
pub var uniformBlockBinding: *const fn (
    program: Uint,
    uniformBlockIndex: Uint,
    uniformBlockBinding: Uint,
) callconv(.c) void = undefined;

pub var drawElementsBaseVertex: *const fn (
    mode: Enum,
    count: Sizei,
    type: Enum,
    indices: ?*const anyopaque,
    basevertex: Int,
) callconv(.c) void = undefined;
pub var drawRangeElementsBaseVertex: *const fn (
    mode: Enum,
    start: Uint,
    end: Uint,
    count: Sizei,
    type: Enum,
    indices: ?*const anyopaque,
    basevertex: Int,
) callconv(.c) void = undefined;
pub var drawElementsInstancedBaseVertex: *const fn (
    mode: Enum,
    count: Sizei,
    type: Enum,
    indices: ?*const anyopaque,
    instancecount: Sizei,
    basevertex: Int,
) callconv(.c) void = undefined;
pub var multiDrawElementsBaseVertex: *const fn (
    mode: Enum,
    count: [*c]const Sizei,
    type: Enum,
    indices: [*c]const ?*const anyopaque,
    drawcount: Sizei,
    basevertex: [*c]const Int,
) callconv(.c) void = undefined;
pub var provokingVertex: *const fn (mode: Enum) callconv(.c) void = undefined;
pub var fenceSync: *const fn (condition: Enum, flags: Bitfield) callconv(.c) Sync = undefined;
pub var isSync: *const fn (sync: Sync) callconv(.c) Boolean = undefined;
pub var deleteSync: *const fn (sync: Sync) callconv(.c) void = undefined;
pub var clientWaitSync: *const fn (sync: Sync, flags: Bitfield, timeout: Uint64) callconv(.c) Enum = undefined;
pub var waitSync: *const fn (sync: Sync, flags: Bitfield, timeout: Uint64) callconv(.c) void = undefined;
pub var getInteger64v: *const fn (pname: Enum, data: [*c]Int64) callconv(.c) void = undefined;
pub var getSynciv: *const fn (
    sync: Sync,
    pname: Enum,
    count: Sizei,
    length: [*c]Sizei,
    values: [*c]Int,
) callconv(.c) void = undefined;
pub var getInteger64i_v: *const fn (target: Enum, index: Uint, data: [*c]Int64) callconv(.c) void = undefined;
pub var getBufferParameteri64v: *const fn (
    target: Enum,
    pname: Enum,
    params: [*c]Int64,
) callconv(.c) void = undefined;
pub var framebufferTexture: *const fn (
    target: Enum,
    attachment: Enum,
    texture: Uint,
    level: Int,
) callconv(.c) void = undefined;
pub var texImage2DMultisample: *const fn (
    target: Enum,
    samples: Sizei,
    internalformat: Enum,
    width: Sizei,
    height: Sizei,
    fixedsamplelocations: Boolean,
) callconv(.c) void = undefined;
pub var texImage3DMultisample: *const fn (
    target: Enum,
    samples: Sizei,
    internalformat: Enum,
    width: Sizei,
    height: Sizei,
    depth: Sizei,
    fixedsamplelocations: Boolean,
) callconv(.c) void = undefined;
pub var getMultisamplefv: *const fn (pname: Enum, index: Uint, val: [*c]Float) callconv(.c) void = undefined;
pub var sampleMaski: *const fn (maskNumber: Uint, mask: Bitfield) callconv(.c) void = undefined;
pub var bindFragDataLocationIndexed: *const fn (
    program: Uint,
    colorNumber: Uint,
    index: Uint,
    name: [*c]const Char,
) callconv(.c) void = undefined;
pub var getFragDataIndex: *const fn (program: Uint, name: [*c]const Char) callconv(.c) Int = undefined;
pub var genSamplers: *const fn (count: Sizei, samplers: [*c]Uint) callconv(.c) void = undefined;
pub var deleteSamplers: *const fn (count: Sizei, samplers: [*c]const Uint) callconv(.c) void = undefined;
pub var isSampler: *const fn (sampler: Uint) callconv(.c) Boolean = undefined;
pub var bindSampler: *const fn (unit: Uint, sampler: Uint) callconv(.c) void = undefined;
pub var samplerParameteri: *const fn (sampler: Uint, pname: Enum, param: Int) callconv(.c) void = undefined;
pub var samplerParameteriv: *const fn (
    sampler: Uint,
    pname: Enum,
    param: [*c]const Int,
) callconv(.c) void = undefined;
pub var samplerParameterf: *const fn (sampler: Uint, pname: Enum, param: Float) callconv(.c) void = undefined;
pub var samplerParameterfv: *const fn (
    sampler: Uint,
    pname: Enum,
    param: [*c]const Float,
) callconv(.c) void = undefined;
pub var samplerParameterIiv: *const fn (
    sampler: Uint,
    pname: Enum,
    param: [*c]const Int,
) callconv(.c) void = undefined;
pub var samplerParameterIuiv: *const fn (
    sampler: Uint,
    pname: Enum,
    param: [*c]const Uint,
) callconv(.c) void = undefined;
pub var getSamplerParameteriv: *const fn (
    sampler: Uint,
    pname: Enum,
    params: [*c]Int,
) callconv(.c) void = undefined;
pub var getSamplerParameterIiv: *const fn (
    sampler: Uint,
    pname: Enum,
    params: [*c]Int,
) callconv(.c) void = undefined;
pub var getSamplerParameterfv: *const fn (
    sampler: Uint,
    pname: Enum,
    params: [*c]Float,
) callconv(.c) void = undefined;
pub var getSamplerParameterIuiv: *const fn (
    sampler: Uint,
    pname: Enum,
    params: [*c]Uint,
) callconv(.c) void = undefined;
pub var queryCounter: *const fn (id: Uint, target: Enum) callconv(.c) void = undefined;
pub var getQueryObjecti64v: *const fn (id: Uint, pname: Enum, params: [*c]Int64) callconv(.c) void = undefined;
pub var getQueryObjectui64v: *const fn (id: Uint, pname: Enum, params: [*c]Uint64) callconv(.c) void = undefined;
pub var vertexAttribDivisor: *const fn (index: Uint, divisor: Uint) callconv(.c) void = undefined;
pub var vertexAttribP1ui: *const fn (index: Uint, type: Enum, normalized: Boolean, value: Uint) callconv(.c) void = undefined;
pub var vertexAttribP1uiv: *const fn (index: Uint, type: Enum, normalized: Boolean, value: [*c]const Uint) callconv(.c) void = undefined;
pub var vertexAttribP2ui: *const fn (index: Uint, type: Enum, normalized: Boolean, value: Uint) callconv(.c) void = undefined;
pub var vertexAttribP2uiv: *const fn (index: Uint, type: Enum, normalized: Boolean, value: [*c]const Uint) callconv(.c) void = undefined;
pub var vertexAttribP3ui: *const fn (index: Uint, type: Enum, normalized: Boolean, value: Uint) callconv(.c) void = undefined;
pub var vertexAttribP3uiv: *const fn (index: Uint, type: Enum, normalized: Boolean, value: [*c]const Uint) callconv(.c) void = undefined;
pub var vertexAttribP4ui: *const fn (index: Uint, type: Enum, normalized: Boolean, value: Uint) callconv(.c) void = undefined;
pub var vertexAttribP4uiv: *const fn (index: Uint, type: Enum, normalized: Boolean, value: [*c]const Uint) callconv(.c) void = undefined;

pub const tokens = struct {
    pub const depth_buffer_bit = 0x100;
    pub const stencil_buffer_bit = 0x400;
    pub const color_buffer_bit = 0x4000;
    pub const @"false" = 0x0;
    pub const @"true" = 0x1;
    pub const points = 0x0;
    pub const lines = 0x1;
    pub const line_loop = 0x2;
    pub const line_strip = 0x3;
    pub const triangles = 0x4;
    pub const triangle_strip = 0x5;
    pub const triangle_fan = 0x6;
    pub const quads = 0x7;
    pub const never = 0x200;
    pub const less = 0x201;
    pub const equal = 0x202;
    pub const lequal = 0x203;
    pub const greater = 0x204;
    pub const notequal = 0x205;
    pub const gequal = 0x206;
    pub const always = 0x207;
    pub const zero = 0x0;
    pub const one = 0x1;
    pub const src_color = 0x300;
    pub const one_minus_src_color = 0x301;
    pub const src_alpha = 0x302;
    pub const one_minus_src_alpha = 0x303;
    pub const dst_alpha = 0x304;
    pub const one_minus_dst_alpha = 0x305;
    pub const dst_color = 0x306;
    pub const one_minus_dst_color = 0x307;
    pub const src_alpha_saturate = 0x308;
    pub const none = 0x0;
    pub const front_left = 0x400;
    pub const front_right = 0x401;
    pub const back_left = 0x402;
    pub const back_right = 0x403;
    pub const front = 0x404;
    pub const back = 0x405;
    pub const left = 0x406;
    pub const right = 0x407;
    pub const front_and_back = 0x408;
    pub const no_error = 0x0;
    pub const invalid_enum = 0x500;
    pub const invalid_value = 0x501;
    pub const invalid_operation = 0x502;
    pub const out_of_memory = 0x505;
    pub const cw = 0x900;
    pub const ccw = 0x901;
    pub const point_size = 0xB11;
    pub const point_size_range = 0xB12;
    pub const point_size_granularity = 0xB13;
    pub const line_smooth = 0xB20;
    pub const line_width = 0xB21;
    pub const line_width_range = 0xB22;
    pub const line_width_granularity = 0xB23;
    pub const polygon_mode = 0xB40;
    pub const polygon_smooth = 0xB41;
    pub const cull_face = 0xB44;
    pub const cull_face_mode = 0xB45;
    pub const front_face = 0xB46;
    pub const depth_range = 0xB70;
    pub const depth_test = 0xB71;
    pub const depth_writemask = 0xB72;
    pub const depth_clear_value = 0xB73;
    pub const depth_func = 0xB74;
    pub const stencil_test = 0xB90;
    pub const stencil_clear_value = 0xB91;
    pub const stencil_func = 0xB92;
    pub const stencil_value_mask = 0xB93;
    pub const stencil_fail = 0xB94;
    pub const stencil_pass_depth_fail = 0xB95;
    pub const stencil_pass_depth_pass = 0xB96;
    pub const stencil_ref = 0xB97;
    pub const stencil_writemask = 0xB98;
    pub const viewport = 0xBA2;
    pub const dither = 0xBD0;
    pub const blend_dst = 0xBE0;
    pub const blend_src = 0xBE1;
    pub const blend = 0xBE2;
    pub const logic_op_mode = 0xBF0;
    pub const draw_buffer = 0xC01;
    pub const read_buffer = 0xC02;
    pub const scissor_box = 0xC10;
    pub const scissor_test = 0xC11;
    pub const color_clear_value = 0xC22;
    pub const color_writemask = 0xC23;
    pub const doublebuffer = 0xC32;
    pub const stereo = 0xC33;
    pub const line_smooth_hint = 0xC52;
    pub const polygon_smooth_hint = 0xC53;
    pub const unpack_swap_bytes = 0xCF0;
    pub const unpack_lsb_first = 0xCF1;
    pub const unpack_row_length = 0xCF2;
    pub const unpack_skip_rows = 0xCF3;
    pub const unpack_skip_pixels = 0xCF4;
    pub const unpack_alignment = 0xCF5;
    pub const pack_swap_bytes = 0xD00;
    pub const pack_lsb_first = 0xD01;
    pub const pack_row_length = 0xD02;
    pub const pack_skip_rows = 0xD03;
    pub const pack_skip_pixels = 0xD04;
    pub const pack_alignment = 0xD05;
    pub const max_texture_size = 0xD33;
    pub const max_viewport_dims = 0xD3A;
    pub const subpixel_bits = 0xD50;
    pub const texture_1d = 0xDE0;
    pub const texture_2d = 0xDE1;
    pub const texture_width = 0x1000;
    pub const texture_height = 0x1001;
    pub const texture_border_color = 0x1004;
    pub const dont_care = 0x1100;
    pub const fastest = 0x1101;
    pub const nicest = 0x1102;
    pub const byte = 0x1400;
    pub const unsigned_byte = 0x1401;
    pub const short = 0x1402;
    pub const unsigned_short = 0x1403;
    pub const int = 0x1404;
    pub const unsigned_int = 0x1405;
    pub const float = 0x1406;
    pub const stack_overflow = 0x503;
    pub const stack_underflow = 0x504;
    pub const clear = 0x1500;
    pub const @"and" = 0x1501;
    pub const and_reverse = 0x1502;
    pub const copy = 0x1503;
    pub const and_inverted = 0x1504;
    pub const noop = 0x1505;
    pub const xor = 0x1506;
    pub const @"or" = 0x1507;
    pub const nor = 0x1508;
    pub const equiv = 0x1509;
    pub const invert = 0x150A;
    pub const or_reverse = 0x150B;
    pub const copy_inverted = 0x150C;
    pub const or_inverted = 0x150D;
    pub const nand = 0x150E;
    pub const set = 0x150F;
    pub const texture = 0x1702;
    pub const color = 0x1800;
    pub const depth = 0x1801;
    pub const stencil = 0x1802;
    pub const stencil_index = 0x1901;
    pub const depth_component = 0x1902;
    pub const red = 0x1903;
    pub const green = 0x1904;
    pub const blue = 0x1905;
    pub const alpha = 0x1906;
    pub const rgb = 0x1907;
    pub const rgba = 0x1908;
    pub const point = 0x1B00;
    pub const line = 0x1B01;
    pub const fill = 0x1B02;
    pub const keep = 0x1E00;
    pub const replace = 0x1E01;
    pub const incr = 0x1E02;
    pub const decr = 0x1E03;
    pub const vendor = 0x1F00;
    pub const renderer = 0x1F01;
    pub const version = 0x1F02;
    pub const extensions = 0x1F03;
    pub const nearest = 0x2600;
    pub const linear = 0x2601;
    pub const nearest_mipmap_nearest = 0x2700;
    pub const linear_mipmap_nearest = 0x2701;
    pub const nearest_mipmap_linear = 0x2702;
    pub const linear_mipmap_linear = 0x2703;
    pub const texture_mag_filter = 0x2800;
    pub const texture_min_filter = 0x2801;
    pub const texture_wrap_s = 0x2802;
    pub const texture_wrap_t = 0x2803;
    pub const repeat = 0x2901;
    pub const color_logic_op = 0xBF2;
    pub const polygon_offset_units = 0x2A00;
    pub const polygon_offset_point = 0x2A01;
    pub const polygon_offset_line = 0x2A02;
    pub const polygon_offset_fill = 0x8037;
    pub const polygon_offset_factor = 0x8038;
    pub const texture_binding_1d = 0x8068;
    pub const texture_binding_2d = 0x8069;
    pub const texture_internal_format = 0x1003;
    pub const texture_red_size = 0x805C;
    pub const texture_green_size = 0x805D;
    pub const texture_blue_size = 0x805E;
    pub const texture_alpha_size = 0x805F;
    pub const double = 0x140A;
    pub const proxy_texture_1d = 0x8063;
    pub const proxy_texture_2d = 0x8064;
    pub const r3_g3_b2 = 0x2A10;
    pub const rgb4 = 0x804F;
    pub const rgb5 = 0x8050;
    pub const rgb8 = 0x8051;
    pub const rgb10 = 0x8052;
    pub const rgb12 = 0x8053;
    pub const rgb16 = 0x8054;
    pub const rgba2 = 0x8055;
    pub const rgba4 = 0x8056;
    pub const rgb5_a1 = 0x8057;
    pub const rgba8 = 0x8058;
    pub const rgb10_a2 = 0x8059;
    pub const rgba12 = 0x805A;
    pub const rgba16 = 0x805B;
    pub const vertex_array = 0x8074;
    pub const unsigned_byte_3_3_2 = 0x8032;
    pub const unsigned_short_4_4_4_4 = 0x8033;
    pub const unsigned_short_5_5_5_1 = 0x8034;
    pub const unsigned_int_8_8_8_8 = 0x8035;
    pub const unsigned_int_10_10_10_2 = 0x8036;
    pub const texture_binding_3d = 0x806A;
    pub const pack_skip_images = 0x806B;
    pub const pack_image_height = 0x806C;
    pub const unpack_skip_images = 0x806D;
    pub const unpack_image_height = 0x806E;
    pub const texture_3d = 0x806F;
    pub const proxy_texture_3d = 0x8070;
    pub const texture_depth = 0x8071;
    pub const texture_wrap_r = 0x8072;
    pub const max_3d_texture_size = 0x8073;
    pub const unsigned_byte_2_3_3_rev = 0x8362;
    pub const unsigned_short_5_6_5 = 0x8363;
    pub const unsigned_short_5_6_5_rev = 0x8364;
    pub const unsigned_short_4_4_4_4_rev = 0x8365;
    pub const unsigned_short_1_5_5_5_rev = 0x8366;
    pub const unsigned_int_8_8_8_8_rev = 0x8367;
    pub const unsigned_int_2_10_10_10_rev = 0x8368;
    pub const bgr = 0x80E0;
    pub const bgra = 0x80E1;
    pub const max_elements_vertices = 0x80E8;
    pub const max_elements_indices = 0x80E9;
    pub const clamp_to_edge = 0x812F;
    pub const texture_min_lod = 0x813A;
    pub const texture_max_lod = 0x813B;
    pub const texture_base_level = 0x813C;
    pub const texture_max_level = 0x813D;
    pub const smooth_point_size_range = 0xB12;
    pub const smooth_point_size_granularity = 0xB13;
    pub const smooth_line_width_range = 0xB22;
    pub const smooth_line_width_granularity = 0xB23;
    pub const aliased_line_width_range = 0x846E;
    pub const texture0 = 0x84C0;
    pub const texture1 = 0x84C1;
    pub const texture2 = 0x84C2;
    pub const texture3 = 0x84C3;
    pub const texture4 = 0x84C4;
    pub const texture5 = 0x84C5;
    pub const texture6 = 0x84C6;
    pub const texture7 = 0x84C7;
    pub const texture8 = 0x84C8;
    pub const texture9 = 0x84C9;
    pub const texture10 = 0x84CA;
    pub const texture11 = 0x84CB;
    pub const texture12 = 0x84CC;
    pub const texture13 = 0x84CD;
    pub const texture14 = 0x84CE;
    pub const texture15 = 0x84CF;
    pub const texture16 = 0x84D0;
    pub const texture17 = 0x84D1;
    pub const texture18 = 0x84D2;
    pub const texture19 = 0x84D3;
    pub const texture20 = 0x84D4;
    pub const texture21 = 0x84D5;
    pub const texture22 = 0x84D6;
    pub const texture23 = 0x84D7;
    pub const texture24 = 0x84D8;
    pub const texture25 = 0x84D9;
    pub const texture26 = 0x84DA;
    pub const texture27 = 0x84DB;
    pub const texture28 = 0x84DC;
    pub const texture29 = 0x84DD;
    pub const texture30 = 0x84DE;
    pub const texture31 = 0x84DF;
    pub const active_texture = 0x84E0;
    pub const multisample = 0x809D;
    pub const sample_alpha_to_coverage = 0x809E;
    pub const sample_alpha_to_one = 0x809F;
    pub const sample_coverage = 0x80A0;
    pub const sample_buffers = 0x80A8;
    pub const samples = 0x80A9;
    pub const sample_coverage_value = 0x80AA;
    pub const sample_coverage_invert = 0x80AB;
    pub const texture_cube_map = 0x8513;
    pub const texture_binding_cube_map = 0x8514;
    pub const texture_cube_map_positive_x = 0x8515;
    pub const texture_cube_map_negative_x = 0x8516;
    pub const texture_cube_map_positive_y = 0x8517;
    pub const texture_cube_map_negative_y = 0x8518;
    pub const texture_cube_map_positive_z = 0x8519;
    pub const texture_cube_map_negative_z = 0x851A;
    pub const proxy_texture_cube_map = 0x851B;
    pub const max_cube_map_texture_size = 0x851C;
    pub const compressed_rgb = 0x84ED;
    pub const compressed_rgba = 0x84EE;
    pub const texture_compression_hint = 0x84EF;
    pub const texture_compressed_image_size = 0x86A0;
    pub const texture_compressed = 0x86A1;
    pub const num_compressed_texture_formats = 0x86A2;
    pub const compressed_texture_formats = 0x86A3;
    pub const clamp_to_border = 0x812D;
    pub const blend_dst_rgb = 0x80C8;
    pub const blend_src_rgb = 0x80C9;
    pub const blend_dst_alpha = 0x80CA;
    pub const blend_src_alpha = 0x80CB;
    pub const point_fade_threshold_size = 0x8128;
    pub const depth_component16 = 0x81A5;
    pub const depth_component24 = 0x81A6;
    pub const depth_component32 = 0x81A7;
    pub const mirrored_repeat = 0x8370;
    pub const max_texture_lod_bias = 0x84FD;
    pub const texture_lod_bias = 0x8501;
    pub const incr_wrap = 0x8507;
    pub const decr_wrap = 0x8508;
    pub const texture_depth_size = 0x884A;
    pub const texture_compare_mode = 0x884C;
    pub const texture_compare_func = 0x884D;
    pub const blend_color = 0x8005;
    pub const blend_equation = 0x8009;
    pub const constant_color = 0x8001;
    pub const one_minus_constant_color = 0x8002;
    pub const constant_alpha = 0x8003;
    pub const one_minus_constant_alpha = 0x8004;
    pub const func_add = 0x8006;
    pub const func_reverse_subtract = 0x800B;
    pub const func_subtract = 0x800A;
    pub const min = 0x8007;
    pub const max = 0x8008;
    pub const buffer_size = 0x8764;
    pub const buffer_usage = 0x8765;
    pub const query_counter_bits = 0x8864;
    pub const current_query = 0x8865;
    pub const query_result = 0x8866;
    pub const query_result_available = 0x8867;
    pub const array_buffer = 0x8892;
    pub const element_array_buffer = 0x8893;
    pub const array_buffer_binding = 0x8894;
    pub const element_array_buffer_binding = 0x8895;
    pub const vertex_attrib_array_buffer_binding = 0x889F;
    pub const read_only = 0x88B8;
    pub const write_only = 0x88B9;
    pub const read_write = 0x88BA;
    pub const buffer_access = 0x88BB;
    pub const buffer_mapped = 0x88BC;
    pub const buffer_map_pointer = 0x88BD;
    pub const stream_draw = 0x88E0;
    pub const stream_read = 0x88E1;
    pub const stream_copy = 0x88E2;
    pub const static_draw = 0x88E4;
    pub const static_read = 0x88E5;
    pub const static_copy = 0x88E6;
    pub const dynamic_draw = 0x88E8;
    pub const dynamic_read = 0x88E9;
    pub const dynamic_copy = 0x88EA;
    pub const samples_passed = 0x8914;
    pub const src1_alpha = 0x8589;
    pub const blend_equation_rgb = 0x8009;
    pub const vertex_attrib_array_enabled = 0x8622;
    pub const vertex_attrib_array_size = 0x8623;
    pub const vertex_attrib_array_stride = 0x8624;
    pub const vertex_attrib_array_type = 0x8625;
    pub const current_vertex_attrib = 0x8626;
    pub const vertex_program_point_size = 0x8642;
    pub const vertex_attrib_array_pointer = 0x8645;
    pub const stencil_back_func = 0x8800;
    pub const stencil_back_fail = 0x8801;
    pub const stencil_back_pass_depth_fail = 0x8802;
    pub const stencil_back_pass_depth_pass = 0x8803;
    pub const max_draw_buffers = 0x8824;
    pub const draw_buffer0 = 0x8825;
    pub const draw_buffer1 = 0x8826;
    pub const draw_buffer2 = 0x8827;
    pub const draw_buffer3 = 0x8828;
    pub const draw_buffer4 = 0x8829;
    pub const draw_buffer5 = 0x882A;
    pub const draw_buffer6 = 0x882B;
    pub const draw_buffer7 = 0x882C;
    pub const draw_buffer8 = 0x882D;
    pub const draw_buffer9 = 0x882E;
    pub const draw_buffer10 = 0x882F;
    pub const draw_buffer11 = 0x8830;
    pub const draw_buffer12 = 0x8831;
    pub const draw_buffer13 = 0x8832;
    pub const draw_buffer14 = 0x8833;
    pub const draw_buffer15 = 0x8834;
    pub const blend_equation_alpha = 0x883D;
    pub const max_vertex_attribs = 0x8869;
    pub const vertex_attrib_array_normalized = 0x886A;
    pub const max_texture_image_units = 0x8872;
    pub const fragment_shader = 0x8B30;
    pub const vertex_shader = 0x8B31;
    pub const max_fragment_uniform_components = 0x8B49;
    pub const max_vertex_uniform_components = 0x8B4A;
    pub const max_varying_floats = 0x8B4B;
    pub const max_vertex_texture_image_units = 0x8B4C;
    pub const max_combined_texture_image_units = 0x8B4D;
    pub const shader_type = 0x8B4F;
    pub const float_vec2 = 0x8B50;
    pub const float_vec3 = 0x8B51;
    pub const float_vec4 = 0x8B52;
    pub const int_vec2 = 0x8B53;
    pub const int_vec3 = 0x8B54;
    pub const int_vec4 = 0x8B55;
    pub const @"bool" = 0x8B56;
    pub const bool_vec2 = 0x8B57;
    pub const bool_vec3 = 0x8B58;
    pub const bool_vec4 = 0x8B59;
    pub const float_mat2 = 0x8B5A;
    pub const float_mat3 = 0x8B5B;
    pub const float_mat4 = 0x8B5C;
    pub const sampler_1d = 0x8B5D;
    pub const sampler_2d = 0x8B5E;
    pub const sampler_3d = 0x8B5F;
    pub const sampler_cube = 0x8B60;
    pub const sampler_1d_shadow = 0x8B61;
    pub const sampler_2d_shadow = 0x8B62;
    pub const delete_status = 0x8B80;
    pub const compile_status = 0x8B81;
    pub const link_status = 0x8B82;
    pub const validate_status = 0x8B83;
    pub const info_log_length = 0x8B84;
    pub const attached_shaders = 0x8B85;
    pub const active_uniforms = 0x8B86;
    pub const active_uniform_max_length = 0x8B87;
    pub const shader_source_length = 0x8B88;
    pub const active_attributes = 0x8B89;
    pub const active_attribute_max_length = 0x8B8A;
    pub const fragment_shader_derivative_hint = 0x8B8B;
    pub const shading_language_version = 0x8B8C;
    pub const current_program = 0x8B8D;
    pub const point_sprite_coord_origin = 0x8CA0;
    pub const lower_left = 0x8CA1;
    pub const upper_left = 0x8CA2;
    pub const stencil_back_ref = 0x8CA3;
    pub const stencil_back_value_mask = 0x8CA4;
    pub const stencil_back_writemask = 0x8CA5;
    pub const pixel_pack_buffer = 0x88EB;
    pub const pixel_unpack_buffer = 0x88EC;
    pub const pixel_pack_buffer_binding = 0x88ED;
    pub const pixel_unpack_buffer_binding = 0x88EF;
    pub const float_mat2x3 = 0x8B65;
    pub const float_mat2x4 = 0x8B66;
    pub const float_mat3x2 = 0x8B67;
    pub const float_mat3x4 = 0x8B68;
    pub const float_mat4x2 = 0x8B69;
    pub const float_mat4x3 = 0x8B6A;
    pub const srgb = 0x8C40;
    pub const srgb8 = 0x8C41;
    pub const srgb_alpha = 0x8C42;
    pub const srgb8_alpha8 = 0x8C43;
    pub const compressed_srgb = 0x8C48;
    pub const compressed_srgb_alpha = 0x8C49;
    pub const compare_ref_to_texture = 0x884E;
    pub const clip_distance0 = 0x3000;
    pub const clip_distance1 = 0x3001;
    pub const clip_distance2 = 0x3002;
    pub const clip_distance3 = 0x3003;
    pub const clip_distance4 = 0x3004;
    pub const clip_distance5 = 0x3005;
    pub const clip_distance6 = 0x3006;
    pub const clip_distance7 = 0x3007;
    pub const max_clip_distances = 0xD32;
    pub const major_version = 0x821B;
    pub const minor_version = 0x821C;
    pub const num_extensions = 0x821D;
    pub const context_flags = 0x821E;
    pub const compressed_red = 0x8225;
    pub const compressed_rg = 0x8226;
    pub const context_flag_forward_compatible_bit = 0x1;
    pub const rgba32f = 0x8814;
    pub const rgb32f = 0x8815;
    pub const rgba16f = 0x881A;
    pub const rgb16f = 0x881B;
    pub const vertex_attrib_array_integer = 0x88FD;
    pub const max_array_texture_layers = 0x88FF;
    pub const min_program_texel_offset = 0x8904;
    pub const max_program_texel_offset = 0x8905;
    pub const clamp_read_color = 0x891C;
    pub const fixed_only = 0x891D;
    pub const max_varying_components = 0x8B4B;
    pub const texture_1d_array = 0x8C18;
    pub const proxy_texture_1d_array = 0x8C19;
    pub const texture_2d_array = 0x8C1A;
    pub const proxy_texture_2d_array = 0x8C1B;
    pub const texture_binding_1d_array = 0x8C1C;
    pub const texture_binding_2d_array = 0x8C1D;
    pub const r11f_g11f_b10f = 0x8C3A;
    pub const unsigned_int_10f_11f_11f_rev = 0x8C3B;
    pub const rgb9_e5 = 0x8C3D;
    pub const unsigned_int_5_9_9_9_rev = 0x8C3E;
    pub const texture_shared_size = 0x8C3F;
    pub const transform_feedback_varying_max_length = 0x8C76;
    pub const transform_feedback_buffer_mode = 0x8C7F;
    pub const max_transform_feedback_separate_components = 0x8C80;
    pub const transform_feedback_varyings = 0x8C83;
    pub const transform_feedback_buffer_start = 0x8C84;
    pub const transform_feedback_buffer_size = 0x8C85;
    pub const primitives_generated = 0x8C87;
    pub const transform_feedback_primitives_written = 0x8C88;
    pub const rasterizer_discard = 0x8C89;
    pub const max_transform_feedback_interleaved_components = 0x8C8A;
    pub const max_transform_feedback_separate_attribs = 0x8C8B;
    pub const interleaved_attribs = 0x8C8C;
    pub const separate_attribs = 0x8C8D;
    pub const transform_feedback_buffer = 0x8C8E;
    pub const transform_feedback_buffer_binding = 0x8C8F;
    pub const rgba32ui = 0x8D70;
    pub const rgb32ui = 0x8D71;
    pub const rgba16ui = 0x8D76;
    pub const rgb16ui = 0x8D77;
    pub const rgba8ui = 0x8D7C;
    pub const rgb8ui = 0x8D7D;
    pub const rgba32i = 0x8D82;
    pub const rgb32i = 0x8D83;
    pub const rgba16i = 0x8D88;
    pub const rgb16i = 0x8D89;
    pub const rgba8i = 0x8D8E;
    pub const rgb8i = 0x8D8F;
    pub const red_integer = 0x8D94;
    pub const green_integer = 0x8D95;
    pub const blue_integer = 0x8D96;
    pub const rgb_integer = 0x8D98;
    pub const rgba_integer = 0x8D99;
    pub const bgr_integer = 0x8D9A;
    pub const bgra_integer = 0x8D9B;
    pub const sampler_1d_array = 0x8DC0;
    pub const sampler_2d_array = 0x8DC1;
    pub const sampler_1d_array_shadow = 0x8DC3;
    pub const sampler_2d_array_shadow = 0x8DC4;
    pub const sampler_cube_shadow = 0x8DC5;
    pub const unsigned_int_vec2 = 0x8DC6;
    pub const unsigned_int_vec3 = 0x8DC7;
    pub const unsigned_int_vec4 = 0x8DC8;
    pub const int_sampler_1d = 0x8DC9;
    pub const int_sampler_2d = 0x8DCA;
    pub const int_sampler_3d = 0x8DCB;
    pub const int_sampler_cube = 0x8DCC;
    pub const int_sampler_1d_array = 0x8DCE;
    pub const int_sampler_2d_array = 0x8DCF;
    pub const unsigned_int_sampler_1d = 0x8DD1;
    pub const unsigned_int_sampler_2d = 0x8DD2;
    pub const unsigned_int_sampler_3d = 0x8DD3;
    pub const unsigned_int_sampler_cube = 0x8DD4;
    pub const unsigned_int_sampler_1d_array = 0x8DD6;
    pub const unsigned_int_sampler_2d_array = 0x8DD7;
    pub const query_wait = 0x8E13;
    pub const query_no_wait = 0x8E14;
    pub const query_by_region_wait = 0x8E15;
    pub const query_by_region_no_wait = 0x8E16;
    pub const buffer_access_flags = 0x911F;
    pub const buffer_map_length = 0x9120;
    pub const buffer_map_offset = 0x9121;
    pub const depth_component32f = 0x8CAC;
    pub const depth32f_stencil8 = 0x8CAD;
    pub const float_32_unsigned_int_24_8_rev = 0x8DAD;
    pub const invalid_framebuffer_operation = 0x506;
    pub const framebuffer_attachment_color_encoding = 0x8210;
    pub const framebuffer_attachment_component_type = 0x8211;
    pub const framebuffer_attachment_red_size = 0x8212;
    pub const framebuffer_attachment_green_size = 0x8213;
    pub const framebuffer_attachment_blue_size = 0x8214;
    pub const framebuffer_attachment_alpha_size = 0x8215;
    pub const framebuffer_attachment_depth_size = 0x8216;
    pub const framebuffer_attachment_stencil_size = 0x8217;
    pub const framebuffer_default = 0x8218;
    pub const framebuffer_undefined = 0x8219;
    pub const depth_stencil_attachment = 0x821A;
    pub const max_renderbuffer_size = 0x84E8;
    pub const depth_stencil = 0x84F9;
    pub const unsigned_int_24_8 = 0x84FA;
    pub const depth24_stencil8 = 0x88F0;
    pub const texture_stencil_size = 0x88F1;
    pub const texture_red_type = 0x8C10;
    pub const texture_green_type = 0x8C11;
    pub const texture_blue_type = 0x8C12;
    pub const texture_alpha_type = 0x8C13;
    pub const texture_depth_type = 0x8C16;
    pub const unsigned_normalized = 0x8C17;
    pub const framebuffer_binding = 0x8CA6;
    pub const draw_framebuffer_binding = 0x8CA6;
    pub const renderbuffer_binding = 0x8CA7;
    pub const read_framebuffer = 0x8CA8;
    pub const draw_framebuffer = 0x8CA9;
    pub const read_framebuffer_binding = 0x8CAA;
    pub const renderbuffer_samples = 0x8CAB;
    pub const framebuffer_attachment_object_type = 0x8CD0;
    pub const framebuffer_attachment_object_name = 0x8CD1;
    pub const framebuffer_attachment_texture_level = 0x8CD2;
    pub const framebuffer_attachment_texture_cube_map_face = 0x8CD3;
    pub const framebuffer_attachment_texture_layer = 0x8CD4;
    pub const framebuffer_complete = 0x8CD5;
    pub const framebuffer_incomplete_attachment = 0x8CD6;
    pub const framebuffer_incomplete_missing_attachment = 0x8CD7;
    pub const framebuffer_incomplete_draw_buffer = 0x8CDB;
    pub const framebuffer_incomplete_read_buffer = 0x8CDC;
    pub const framebuffer_unsupported = 0x8CDD;
    pub const max_color_attachments = 0x8CDF;
    pub const color_attachment0 = 0x8CE0;
    pub const color_attachment1 = 0x8CE1;
    pub const color_attachment2 = 0x8CE2;
    pub const color_attachment3 = 0x8CE3;
    pub const color_attachment4 = 0x8CE4;
    pub const color_attachment5 = 0x8CE5;
    pub const color_attachment6 = 0x8CE6;
    pub const color_attachment7 = 0x8CE7;
    pub const color_attachment8 = 0x8CE8;
    pub const color_attachment9 = 0x8CE9;
    pub const color_attachment10 = 0x8CEA;
    pub const color_attachment11 = 0x8CEB;
    pub const color_attachment12 = 0x8CEC;
    pub const color_attachment13 = 0x8CED;
    pub const color_attachment14 = 0x8CEE;
    pub const color_attachment15 = 0x8CEF;
    pub const color_attachment16 = 0x8CF0;
    pub const color_attachment17 = 0x8CF1;
    pub const color_attachment18 = 0x8CF2;
    pub const color_attachment19 = 0x8CF3;
    pub const color_attachment20 = 0x8CF4;
    pub const color_attachment21 = 0x8CF5;
    pub const color_attachment22 = 0x8CF6;
    pub const color_attachment23 = 0x8CF7;
    pub const color_attachment24 = 0x8CF8;
    pub const color_attachment25 = 0x8CF9;
    pub const color_attachment26 = 0x8CFA;
    pub const color_attachment27 = 0x8CFB;
    pub const color_attachment28 = 0x8CFC;
    pub const color_attachment29 = 0x8CFD;
    pub const color_attachment30 = 0x8CFE;
    pub const color_attachment31 = 0x8CFF;
    pub const depth_attachment = 0x8D00;
    pub const stencil_attachment = 0x8D20;
    pub const framebuffer = 0x8D40;
    pub const renderbuffer = 0x8D41;
    pub const renderbuffer_width = 0x8D42;
    pub const renderbuffer_height = 0x8D43;
    pub const renderbuffer_internal_format = 0x8D44;
    pub const stencil_index1 = 0x8D46;
    pub const stencil_index4 = 0x8D47;
    pub const stencil_index8 = 0x8D48;
    pub const stencil_index16 = 0x8D49;
    pub const renderbuffer_red_size = 0x8D50;
    pub const renderbuffer_green_size = 0x8D51;
    pub const renderbuffer_blue_size = 0x8D52;
    pub const renderbuffer_alpha_size = 0x8D53;
    pub const renderbuffer_depth_size = 0x8D54;
    pub const renderbuffer_stencil_size = 0x8D55;
    pub const framebuffer_incomplete_multisample = 0x8D56;
    pub const max_samples = 0x8D57;
    pub const framebuffer_srgb = 0x8DB9;
    pub const half_float = 0x140B;
    pub const map_read_bit = 0x1;
    pub const map_write_bit = 0x2;
    pub const map_invalidate_range_bit = 0x4;
    pub const map_invalidate_buffer_bit = 0x8;
    pub const map_flush_explicit_bit = 0x10;
    pub const map_unsynchronized_bit = 0x20;
    pub const compressed_red_rgtc1 = 0x8DBB;
    pub const compressed_signed_red_rgtc1 = 0x8DBC;
    pub const compressed_rg_rgtc2 = 0x8DBD;
    pub const compressed_signed_rg_rgtc2 = 0x8DBE;
    pub const rg = 0x8227;
    pub const rg_integer = 0x8228;
    pub const r8 = 0x8229;
    pub const r16 = 0x822A;
    pub const rg8 = 0x822B;
    pub const rg16 = 0x822C;
    pub const r16f = 0x822D;
    pub const r32f = 0x822E;
    pub const rg16f = 0x822F;
    pub const rg32f = 0x8230;
    pub const r8i = 0x8231;
    pub const r8ui = 0x8232;
    pub const r16i = 0x8233;
    pub const r16ui = 0x8234;
    pub const r32i = 0x8235;
    pub const r32ui = 0x8236;
    pub const rg8i = 0x8237;
    pub const rg8ui = 0x8238;
    pub const rg16i = 0x8239;
    pub const rg16ui = 0x823A;
    pub const rg32i = 0x823B;
    pub const rg32ui = 0x823C;
    pub const vertex_array_binding = 0x85B5;
    pub const sampler_2d_rect = 0x8B63;
    pub const sampler_2d_rect_shadow = 0x8B64;
    pub const sampler_buffer = 0x8DC2;
    pub const int_sampler_2d_rect = 0x8DCD;
    pub const int_sampler_buffer = 0x8DD0;
    pub const unsigned_int_sampler_2d_rect = 0x8DD5;
    pub const unsigned_int_sampler_buffer = 0x8DD8;
    pub const texture_buffer = 0x8C2A;
    pub const max_texture_buffer_size = 0x8C2B;
    pub const texture_binding_buffer = 0x8C2C;
    pub const texture_buffer_data_store_binding = 0x8C2D;
    pub const texture_rectangle = 0x84F5;
    pub const texture_binding_rectangle = 0x84F6;
    pub const proxy_texture_rectangle = 0x84F7;
    pub const max_rectangle_texture_size = 0x84F8;
    pub const r8_snorm = 0x8F94;
    pub const rg8_snorm = 0x8F95;
    pub const rgb8_snorm = 0x8F96;
    pub const rgba8_snorm = 0x8F97;
    pub const r16_snorm = 0x8F98;
    pub const rg16_snorm = 0x8F99;
    pub const rgb16_snorm = 0x8F9A;
    pub const rgba16_snorm = 0x8F9B;
    pub const signed_normalized = 0x8F9C;
    pub const primitive_restart = 0x8F9D;
    pub const primitive_restart_index = 0x8F9E;
    pub const copy_read_buffer = 0x8F36;
    pub const copy_write_buffer = 0x8F37;
    pub const uniform_buffer = 0x8A11;
    pub const uniform_buffer_binding = 0x8A28;
    pub const uniform_buffer_start = 0x8A29;
    pub const uniform_buffer_size = 0x8A2A;
    pub const max_vertex_uniform_blocks = 0x8A2B;
    pub const max_geometry_uniform_blocks = 0x8A2C;
    pub const max_fragment_uniform_blocks = 0x8A2D;
    pub const max_combined_uniform_blocks = 0x8A2E;
    pub const max_uniform_buffer_bindings = 0x8A2F;
    pub const max_uniform_block_size = 0x8A30;
    pub const max_combined_vertex_uniform_components = 0x8A31;
    pub const max_combined_geometry_uniform_components = 0x8A32;
    pub const max_combined_fragment_uniform_components = 0x8A33;
    pub const uniform_buffer_offset_alignment = 0x8A34;
    pub const active_uniform_block_max_name_length = 0x8A35;
    pub const active_uniform_blocks = 0x8A36;
    pub const uniform_type = 0x8A37;
    pub const uniform_size = 0x8A38;
    pub const uniform_name_length = 0x8A39;
    pub const uniform_block_index = 0x8A3A;
    pub const uniform_offset = 0x8A3B;
    pub const uniform_array_stride = 0x8A3C;
    pub const uniform_matrix_stride = 0x8A3D;
    pub const uniform_is_row_major = 0x8A3E;
    pub const uniform_block_binding = 0x8A3F;
    pub const uniform_block_data_size = 0x8A40;
    pub const uniform_block_name_length = 0x8A41;
    pub const uniform_block_active_uniforms = 0x8A42;
    pub const uniform_block_active_uniform_indices = 0x8A43;
    pub const uniform_block_referenced_by_vertex_shader = 0x8A44;
    pub const uniform_block_referenced_by_geometry_shader = 0x8A45;
    pub const uniform_block_referenced_by_fragment_shader = 0x8A46;
    pub const invalid_index = 0xFFFFFFFF;
    pub const context_core_profile_bit = 0x1;
    pub const context_compatibility_profile_bit = 0x2;
    pub const lines_adjacency = 0xA;
    pub const line_strip_adjacency = 0xB;
    pub const triangles_adjacency = 0xC;
    pub const triangle_strip_adjacency = 0xD;
    pub const program_point_size = 0x8642;
    pub const max_geometry_texture_image_units = 0x8C29;
    pub const framebuffer_attachment_layered = 0x8DA7;
    pub const framebuffer_incomplete_layer_targets = 0x8DA8;
    pub const geometry_shader = 0x8DD9;
    pub const geometry_vertices_out = 0x8916;
    pub const geometry_input_type = 0x8917;
    pub const geometry_output_type = 0x8918;
    pub const max_geometry_uniform_components = 0x8DDF;
    pub const max_geometry_output_vertices = 0x8DE0;
    pub const max_geometry_total_output_components = 0x8DE1;
    pub const max_vertex_output_components = 0x9122;
    pub const max_geometry_input_components = 0x9123;
    pub const max_geometry_output_components = 0x9124;
    pub const max_fragment_input_components = 0x9125;
    pub const context_profile_mask = 0x9126;
    pub const depth_clamp = 0x864F;
    pub const quads_follow_provoking_vertex_convention = 0x8E4C;
    pub const first_vertex_convention = 0x8E4D;
    pub const last_vertex_convention = 0x8E4E;
    pub const provoking_vertex = 0x8E4F;
    pub const texture_cube_map_seamless = 0x884F;
    pub const max_server_wait_timeout = 0x9111;
    pub const object_type = 0x9112;
    pub const sync_condition = 0x9113;
    pub const sync_status = 0x9114;
    pub const sync_flags = 0x9115;
    pub const sync_fence = 0x9116;
    pub const sync_gpu_commands_complete = 0x9117;
    pub const unsignaled = 0x9118;
    pub const signaled = 0x9119;
    pub const already_signaled = 0x911A;
    pub const timeout_expired = 0x911B;
    pub const condition_satisfied = 0x911C;
    pub const wait_failed = 0x911D;
    pub const timeout_ignored = 0x0;
    pub const sync_flush_commands_bit = 0x1;
    pub const sample_position = 0x8E50;
    pub const sample_mask = 0x8E51;
    pub const sample_mask_value = 0x8E52;
    pub const max_sample_mask_words = 0x8E59;
    pub const texture_2d_multisample = 0x9100;
    pub const proxy_texture_2d_multisample = 0x9101;
    pub const texture_2d_multisample_array = 0x9102;
    pub const proxy_texture_2d_multisample_array = 0x9103;
    pub const texture_binding_2d_multisample = 0x9104;
    pub const texture_binding_2d_multisample_array = 0x9105;
    pub const texture_samples = 0x9106;
    pub const texture_fixed_sample_locations = 0x9107;
    pub const sampler_2d_multisample = 0x9108;
    pub const int_sampler_2d_multisample = 0x9109;
    pub const unsigned_int_sampler_2d_multisample = 0x910A;
    pub const sampler_2d_multisample_array = 0x910B;
    pub const int_sampler_2d_multisample_array = 0x910C;
    pub const unsigned_int_sampler_2d_multisample_array = 0x910D;
    pub const max_color_texture_samples = 0x910E;
    pub const max_depth_texture_samples = 0x910F;
    pub const max_integer_samples = 0x9110;
    pub const vertex_attrib_array_divisor = 0x88FE;
    pub const src1_color = 0x88F9;
    pub const one_minus_src1_color = 0x88FA;
    pub const one_minus_src1_alpha = 0x88FB;
    pub const max_dual_source_draw_buffers = 0x88FC;
    pub const any_samples_passed = 0x8C2F;
    pub const sampler_binding = 0x8919;
    pub const rgb10_a2ui = 0x906F;
    pub const texture_swizzle_r = 0x8E42;
    pub const texture_swizzle_g = 0x8E43;
    pub const texture_swizzle_b = 0x8E44;
    pub const texture_swizzle_a = 0x8E45;
    pub const texture_swizzle_rgba = 0x8E46;
    pub const time_elapsed = 0x88BF;
    pub const timestamp = 0x8E28;
    pub const int_2_10_10_10_rev = 0x8D9F;
};

pub const GetProcAddress = *const fn ([*:0]const u8) callconv(.c) ?*const anyopaque;

pub fn load(loader: GetProcAddress) !void {
    try loadProc(loader, "glCullFace", .{&cullFace});
    try loadProc(loader, "glFrontFace", .{&frontFace});
    try loadProc(loader, "glHint", .{&hint});
    try loadProc(loader, "glLineWidth", .{&lineWidth});
    try loadProc(loader, "glPointSize", .{&pointSize});
    try loadProc(loader, "glPolygonMode", .{&polygonMode});
    try loadProc(loader, "glScissor", .{&scissor});
    try loadProc(loader, "glTexParameterf", .{&texParameterf});
    try loadProc(loader, "glTexParameterfv", .{&texParameterfv});
    try loadProc(loader, "glTexParameteri", .{&texParameteri});
    try loadProc(loader, "glTexParameteriv", .{&texParameteriv});
    try loadProc(loader, "glTexImage1D", .{&texImage1D});
    try loadProc(loader, "glTexImage2D", .{&texImage2D});
    try loadProc(loader, "glDrawBuffer", .{&drawBuffer});
    try loadProc(loader, "glClear", .{&clear});
    try loadProc(loader, "glClearColor", .{&clearColor});
    try loadProc(loader, "glClearStencil", .{&clearStencil});
    try loadProc(loader, "glClearDepth", .{&clearDepth});
    try loadProc(loader, "glStencilMask", .{&stencilMask});
    try loadProc(loader, "glColorMask", .{&colorMask});
    try loadProc(loader, "glDepthMask", .{&depthMask});
    try loadProc(loader, "glDisable", .{&disable});
    try loadProc(loader, "glEnable", .{&enable});
    try loadProc(loader, "glFinish", .{&finish});
    try loadProc(loader, "glFlush", .{&flush});
    try loadProc(loader, "glBlendFunc", .{&blendFunc});
    try loadProc(loader, "glLogicOp", .{&logicOp});
    try loadProc(loader, "glStencilFunc", .{&stencilFunc});
    try loadProc(loader, "glStencilOp", .{&stencilOp});
    try loadProc(loader, "glDepthFunc", .{&depthFunc});
    try loadProc(loader, "glPixelStoref", .{&pixelStoref});
    try loadProc(loader, "glPixelStorei", .{&pixelStorei});
    try loadProc(loader, "glReadBuffer", .{&readBuffer});
    try loadProc(loader, "glReadPixels", .{&readPixels});
    try loadProc(loader, "glGetBooleanv", .{&getBooleanv});
    try loadProc(loader, "glGetDoublev", .{&getDoublev});
    try loadProc(loader, "glGetError", .{&getError});
    try loadProc(loader, "glGetFloatv", .{&getFloatv});
    try loadProc(loader, "glGetIntegerv", .{&getIntegerv});
    try loadProc(loader, "glGetString", .{&getString});
    try loadProc(loader, "glGetTexImage", .{&getTexImage});
    try loadProc(loader, "glGetTexParameterfv", .{&getTexParameterfv});
    try loadProc(loader, "glGetTexParameteriv", .{&getTexParameteriv});
    try loadProc(loader, "glGetTexLevelParameterfv", .{&getTexLevelParameterfv});
    try loadProc(loader, "glGetTexLevelParameteriv", .{&getTexLevelParameteriv});
    try loadProc(loader, "glIsEnabled", .{&isEnabled});
    try loadProc(loader, "glDepthRange", .{&depthRange});
    try loadProc(loader, "glViewport", .{&viewport});
    try loadProc(loader, "glDrawArrays", .{&drawArrays});
    try loadProc(loader, "glDrawElements", .{&drawElements});
    try loadProc(loader, "glPolygonOffset", .{&polygonOffset});
    try loadProc(loader, "glCopyTexImage1D", .{&copyTexImage1D});
    try loadProc(loader, "glCopyTexImage2D", .{&copyTexImage2D});
    try loadProc(loader, "glCopyTexSubImage1D", .{&copyTexSubImage1D});
    try loadProc(loader, "glCopyTexSubImage2D", .{&copyTexSubImage2D});
    try loadProc(loader, "glTexSubImage1D", .{&texSubImage1D});
    try loadProc(loader, "glTexSubImage2D", .{&texSubImage2D});
    try loadProc(loader, "glBindTexture", .{&bindTexture});
    try loadProc(loader, "glDeleteTextures", .{&deleteTextures});
    try loadProc(loader, "glGenTextures", .{&genTextures});
    try loadProc(loader, "glIsTexture", .{&isTexture});
    try loadProc(loader, "glDrawRangeElements", .{&drawRangeElements});
    try loadProc(loader, "glTexImage3D", .{&texImage3D});
    try loadProc(loader, "glTexSubImage3D", .{&texSubImage3D});
    try loadProc(loader, "glCopyTexSubImage3D", .{&copyTexSubImage3D});
    try loadProc(loader, "glActiveTexture", .{&activeTexture});
    try loadProc(loader, "glSampleCoverage", .{&sampleCoverage});
    try loadProc(loader, "glCompressedTexImage3D", .{&compressedTexImage3D});
    try loadProc(loader, "glCompressedTexImage2D", .{&compressedTexImage2D});
    try loadProc(loader, "glCompressedTexImage1D", .{&compressedTexImage1D});
    try loadProc(loader, "glCompressedTexSubImage3D", .{&compressedTexSubImage3D});
    try loadProc(loader, "glCompressedTexSubImage2D", .{&compressedTexSubImage2D});
    try loadProc(loader, "glCompressedTexSubImage1D", .{&compressedTexSubImage1D});
    try loadProc(loader, "glGetCompressedTexImage", .{&getCompressedTexImage});
    try loadProc(loader, "glBlendFuncSeparate", .{&blendFuncSeparate});
    try loadProc(loader, "glMultiDrawArrays", .{&multiDrawArrays});
    try loadProc(loader, "glMultiDrawElements", .{&multiDrawElements});
    try loadProc(loader, "glPointParameterf", .{&pointParameterf});
    try loadProc(loader, "glPointParameterfv", .{&pointParameterfv});
    try loadProc(loader, "glPointParameteri", .{&pointParameteri});
    try loadProc(loader, "glPointParameteriv", .{&pointParameteriv});
    try loadProc(loader, "glBlendColor", .{&blendColor});
    try loadProc(loader, "glBlendEquation", .{&blendEquation});
    try loadProc(loader, "glGenQueries", .{&genQueries});
    try loadProc(loader, "glDeleteQueries", .{&deleteQueries});
    try loadProc(loader, "glIsQuery", .{&isQuery});
    try loadProc(loader, "glBeginQuery", .{&beginQuery});
    try loadProc(loader, "glEndQuery", .{&endQuery});
    try loadProc(loader, "glGetQueryiv", .{&getQueryiv});
    try loadProc(loader, "glGetQueryObjectiv", .{&getQueryObjectiv});
    try loadProc(loader, "glGetQueryObjectuiv", .{&getQueryObjectuiv});
    try loadProc(loader, "glBindBuffer", .{&bindBuffer});
    try loadProc(loader, "glDeleteBuffers", .{&deleteBuffers});
    try loadProc(loader, "glGenBuffers", .{&genBuffers});
    try loadProc(loader, "glIsBuffer", .{&isBuffer});
    try loadProc(loader, "glBufferData", .{&bufferData});
    try loadProc(loader, "glBufferSubData", .{&bufferSubData});
    try loadProc(loader, "glGetBufferSubData", .{&getBufferSubData});
    try loadProc(loader, "glMapBuffer", .{&mapBuffer});
    try loadProc(loader, "glUnmapBuffer", .{&unmapBuffer});
    try loadProc(loader, "glGetBufferParameteriv", .{&getBufferParameteriv});
    try loadProc(loader, "glGetBufferPointerv", .{&getBufferPointerv});
    try loadProc(loader, "glBlendEquationSeparate", .{&blendEquationSeparate});
    try loadProc(loader, "glDrawBuffers", .{&drawBuffers});
    try loadProc(loader, "glStencilOpSeparate", .{&stencilOpSeparate});
    try loadProc(loader, "glStencilFuncSeparate", .{&stencilFuncSeparate});
    try loadProc(loader, "glStencilMaskSeparate", .{&stencilMaskSeparate});
    try loadProc(loader, "glAttachShader", .{&attachShader});
    try loadProc(loader, "glBindAttribLocation", .{&bindAttribLocation});
    try loadProc(loader, "glCompileShader", .{&compileShader});
    try loadProc(loader, "glCreateProgram", .{&createProgram});
    try loadProc(loader, "glCreateShader", .{&createShader});
    try loadProc(loader, "glDeleteProgram", .{&deleteProgram});
    try loadProc(loader, "glDeleteShader", .{&deleteShader});
    try loadProc(loader, "glDetachShader", .{&detachShader});
    try loadProc(loader, "glDisableVertexAttribArray", .{&disableVertexAttribArray});
    try loadProc(loader, "glEnableVertexAttribArray", .{&enableVertexAttribArray});
    try loadProc(loader, "glGetActiveAttrib", .{&getActiveAttrib});
    try loadProc(loader, "glGetActiveUniform", .{&getActiveUniform});
    try loadProc(loader, "glGetAttachedShaders", .{&getAttachedShaders});
    try loadProc(loader, "glGetAttribLocation", .{&getAttribLocation});
    try loadProc(loader, "glGetProgramiv", .{&getProgramiv});
    try loadProc(loader, "glGetProgramInfoLog", .{&getProgramInfoLog});
    try loadProc(loader, "glGetShaderiv", .{&getShaderiv});
    try loadProc(loader, "glGetShaderInfoLog", .{&getShaderInfoLog});
    try loadProc(loader, "glGetShaderSource", .{&getShaderSource});
    try loadProc(loader, "glGetUniformLocation", .{&getUniformLocation});
    try loadProc(loader, "glGetUniformfv", .{&getUniformfv});
    try loadProc(loader, "glGetUniformiv", .{&getUniformiv});
    try loadProc(loader, "glGetVertexAttribdv", .{&getVertexAttribdv});
    try loadProc(loader, "glGetVertexAttribfv", .{&getVertexAttribfv});
    try loadProc(loader, "glGetVertexAttribiv", .{&getVertexAttribiv});
    try loadProc(loader, "glGetVertexAttribPointerv", .{&getVertexAttribPointerv});
    try loadProc(loader, "glIsProgram", .{&isProgram});
    try loadProc(loader, "glIsShader", .{&isShader});
    try loadProc(loader, "glLinkProgram", .{&linkProgram});
    try loadProc(loader, "glShaderSource", .{&shaderSource});
    try loadProc(loader, "glUseProgram", .{&useProgram});
    try loadProc(loader, "glUniform1f", .{&uniform1f});
    try loadProc(loader, "glUniform2f", .{&uniform2f});
    try loadProc(loader, "glUniform3f", .{&uniform3f});
    try loadProc(loader, "glUniform4f", .{&uniform4f});
    try loadProc(loader, "glUniform1i", .{&uniform1i});
    try loadProc(loader, "glUniform2i", .{&uniform2i});
    try loadProc(loader, "glUniform3i", .{&uniform3i});
    try loadProc(loader, "glUniform4i", .{&uniform4i});
    try loadProc(loader, "glUniform1fv", .{&uniform1fv});
    try loadProc(loader, "glUniform2fv", .{&uniform2fv});
    try loadProc(loader, "glUniform3fv", .{&uniform3fv});
    try loadProc(loader, "glUniform4fv", .{&uniform4fv});
    try loadProc(loader, "glUniform1iv", .{&uniform1iv});
    try loadProc(loader, "glUniform2iv", .{&uniform2iv});
    try loadProc(loader, "glUniform3iv", .{&uniform3iv});
    try loadProc(loader, "glUniform4iv", .{&uniform4iv});
    try loadProc(loader, "glUniformMatrix2fv", .{&uniformMatrix2fv});
    try loadProc(loader, "glUniformMatrix3fv", .{&uniformMatrix3fv});
    try loadProc(loader, "glUniformMatrix4fv", .{&uniformMatrix4fv});
    try loadProc(loader, "glValidateProgram", .{&validateProgram});
    try loadProc(loader, "glVertexAttrib1d", .{&vertexAttrib1d});
    try loadProc(loader, "glVertexAttrib1dv", .{&vertexAttrib1dv});
    try loadProc(loader, "glVertexAttrib1f", .{&vertexAttrib1f});
    try loadProc(loader, "glVertexAttrib1fv", .{&vertexAttrib1fv});
    try loadProc(loader, "glVertexAttrib1s", .{&vertexAttrib1s});
    try loadProc(loader, "glVertexAttrib1sv", .{&vertexAttrib1sv});
    try loadProc(loader, "glVertexAttrib2d", .{&vertexAttrib2d});
    try loadProc(loader, "glVertexAttrib2dv", .{&vertexAttrib2dv});
    try loadProc(loader, "glVertexAttrib2f", .{&vertexAttrib2f});
    try loadProc(loader, "glVertexAttrib2fv", .{&vertexAttrib2fv});
    try loadProc(loader, "glVertexAttrib2s", .{&vertexAttrib2s});
    try loadProc(loader, "glVertexAttrib2sv", .{&vertexAttrib2sv});
    try loadProc(loader, "glVertexAttrib3d", .{&vertexAttrib3d});
    try loadProc(loader, "glVertexAttrib3dv", .{&vertexAttrib3dv});
    try loadProc(loader, "glVertexAttrib3f", .{&vertexAttrib3f});
    try loadProc(loader, "glVertexAttrib3fv", .{&vertexAttrib3fv});
    try loadProc(loader, "glVertexAttrib3s", .{&vertexAttrib3s});
    try loadProc(loader, "glVertexAttrib3sv", .{&vertexAttrib3sv});
    try loadProc(loader, "glVertexAttrib4Nbv", .{&vertexAttrib4Nbv});
    try loadProc(loader, "glVertexAttrib4Niv", .{&vertexAttrib4Niv});
    try loadProc(loader, "glVertexAttrib4Nsv", .{&vertexAttrib4Nsv});
    try loadProc(loader, "glVertexAttrib4Nub", .{&vertexAttrib4Nub});
    try loadProc(loader, "glVertexAttrib4Nubv", .{&vertexAttrib4Nubv});
    try loadProc(loader, "glVertexAttrib4Nuiv", .{&vertexAttrib4Nuiv});
    try loadProc(loader, "glVertexAttrib4Nusv", .{&vertexAttrib4Nusv});
    try loadProc(loader, "glVertexAttrib4bv", .{&vertexAttrib4bv});
    try loadProc(loader, "glVertexAttrib4d", .{&vertexAttrib4d});
    try loadProc(loader, "glVertexAttrib4dv", .{&vertexAttrib4dv});
    try loadProc(loader, "glVertexAttrib4f", .{&vertexAttrib4f});
    try loadProc(loader, "glVertexAttrib4fv", .{&vertexAttrib4fv});
    try loadProc(loader, "glVertexAttrib4iv", .{&vertexAttrib4iv});
    try loadProc(loader, "glVertexAttrib4s", .{&vertexAttrib4s});
    try loadProc(loader, "glVertexAttrib4sv", .{&vertexAttrib4sv});
    try loadProc(loader, "glVertexAttrib4ubv", .{&vertexAttrib4ubv});
    try loadProc(loader, "glVertexAttrib4uiv", .{&vertexAttrib4uiv});
    try loadProc(loader, "glVertexAttrib4usv", .{&vertexAttrib4usv});
    try loadProc(loader, "glVertexAttribPointer", .{&vertexAttribPointer});
    try loadProc(loader, "glUniformMatrix2x3fv", .{&uniformMatrix2x3fv});
    try loadProc(loader, "glUniformMatrix3x2fv", .{&uniformMatrix3x2fv});
    try loadProc(loader, "glUniformMatrix2x4fv", .{&uniformMatrix2x4fv});
    try loadProc(loader, "glUniformMatrix4x2fv", .{&uniformMatrix4x2fv});
    try loadProc(loader, "glUniformMatrix3x4fv", .{&uniformMatrix3x4fv});
    try loadProc(loader, "glUniformMatrix4x3fv", .{&uniformMatrix4x3fv});
    try loadProc(loader, "glColorMaski", .{&colorMaski});
    try loadProc(loader, "glGetBooleani_v", .{&getBooleani_v});
    try loadProc(loader, "glGetIntegeri_v", .{&getIntegeri_v});
    try loadProc(loader, "glEnablei", .{&enablei});
    try loadProc(loader, "glDisablei", .{&disablei});
    try loadProc(loader, "glIsEnabledi", .{&isEnabledi});
    try loadProc(loader, "glBeginTransformFeedback", .{&beginTransformFeedback});
    try loadProc(loader, "glEndTransformFeedback", .{&endTransformFeedback});
    try loadProc(loader, "glBindBufferRange", .{&bindBufferRange});
    try loadProc(loader, "glBindBufferBase", .{&bindBufferBase});
    try loadProc(loader, "glTransformFeedbackVaryings", .{&transformFeedbackVaryings});
    try loadProc(loader, "glGetTransformFeedbackVarying", .{&getTransformFeedbackVarying});
    try loadProc(loader, "glClampColor", .{&clampColor});
    try loadProc(loader, "glBeginConditionalRender", .{&beginConditionalRender});
    try loadProc(loader, "glEndConditionalRender", .{&endConditionalRender});
    try loadProc(loader, "glVertexAttribIPointer", .{&vertexAttribIPointer});
    try loadProc(loader, "glGetVertexAttribIiv", .{&getVertexAttribIiv});
    try loadProc(loader, "glGetVertexAttribIuiv", .{&getVertexAttribIuiv});
    try loadProc(loader, "glVertexAttribI1i", .{&vertexAttribI1i});
    try loadProc(loader, "glVertexAttribI2i", .{&vertexAttribI2i});
    try loadProc(loader, "glVertexAttribI3i", .{&vertexAttribI3i});
    try loadProc(loader, "glVertexAttribI4i", .{&vertexAttribI4i});
    try loadProc(loader, "glVertexAttribI1ui", .{&vertexAttribI1ui});
    try loadProc(loader, "glVertexAttribI2ui", .{&vertexAttribI2ui});
    try loadProc(loader, "glVertexAttribI3ui", .{&vertexAttribI3ui});
    try loadProc(loader, "glVertexAttribI4ui", .{&vertexAttribI4ui});
    try loadProc(loader, "glVertexAttribI1iv", .{&vertexAttribI1iv});
    try loadProc(loader, "glVertexAttribI2iv", .{&vertexAttribI2iv});
    try loadProc(loader, "glVertexAttribI3iv", .{&vertexAttribI3iv});
    try loadProc(loader, "glVertexAttribI4iv", .{&vertexAttribI4iv});
    try loadProc(loader, "glVertexAttribI1uiv", .{&vertexAttribI1uiv});
    try loadProc(loader, "glVertexAttribI2uiv", .{&vertexAttribI2uiv});
    try loadProc(loader, "glVertexAttribI3uiv", .{&vertexAttribI3uiv});
    try loadProc(loader, "glVertexAttribI4uiv", .{&vertexAttribI4uiv});
    try loadProc(loader, "glVertexAttribI4bv", .{&vertexAttribI4bv});
    try loadProc(loader, "glVertexAttribI4sv", .{&vertexAttribI4sv});
    try loadProc(loader, "glVertexAttribI4ubv", .{&vertexAttribI4ubv});
    try loadProc(loader, "glVertexAttribI4usv", .{&vertexAttribI4usv});
    try loadProc(loader, "glGetUniformuiv", .{&getUniformuiv});
    try loadProc(loader, "glBindFragDataLocation", .{&bindFragDataLocation});
    try loadProc(loader, "glGetFragDataLocation", .{&getFragDataLocation});
    try loadProc(loader, "glUniform1ui", .{&uniform1ui});
    try loadProc(loader, "glUniform2ui", .{&uniform2ui});
    try loadProc(loader, "glUniform3ui", .{&uniform3ui});
    try loadProc(loader, "glUniform4ui", .{&uniform4ui});
    try loadProc(loader, "glUniform1uiv", .{&uniform1uiv});
    try loadProc(loader, "glUniform2uiv", .{&uniform2uiv});
    try loadProc(loader, "glUniform3uiv", .{&uniform3uiv});
    try loadProc(loader, "glUniform4uiv", .{&uniform4uiv});
    try loadProc(loader, "glTexParameterIiv", .{&texParameterIiv});
    try loadProc(loader, "glTexParameterIuiv", .{&texParameterIuiv});
    try loadProc(loader, "glGetTexParameterIiv", .{&getTexParameterIiv});
    try loadProc(loader, "glGetTexParameterIuiv", .{&getTexParameterIuiv});
    try loadProc(loader, "glClearBufferiv", .{&clearBufferiv});
    try loadProc(loader, "glClearBufferuiv", .{&clearBufferuiv});
    try loadProc(loader, "glClearBufferfv", .{&clearBufferfv});
    try loadProc(loader, "glClearBufferfi", .{&clearBufferfi});
    try loadProc(loader, "glGetStringi", .{&getStringi});
    try loadProc(loader, "glIsRenderbuffer", .{&isRenderbuffer});
    try loadProc(loader, "glBindRenderbuffer", .{&bindRenderbuffer});
    try loadProc(loader, "glDeleteRenderbuffers", .{&deleteRenderbuffers});
    try loadProc(loader, "glGenRenderbuffers", .{&genRenderbuffers});
    try loadProc(loader, "glRenderbufferStorage", .{&renderbufferStorage});
    try loadProc(loader, "glGetRenderbufferParameteriv", .{&getRenderbufferParameteriv});
    try loadProc(loader, "glIsFramebuffer", .{&isFramebuffer});
    try loadProc(loader, "glBindFramebuffer", .{&bindFramebuffer});
    try loadProc(loader, "glDeleteFramebuffers", .{&deleteFramebuffers});
    try loadProc(loader, "glGenFramebuffers", .{&genFramebuffers});
    try loadProc(loader, "glCheckFramebufferStatus", .{&checkFramebufferStatus});
    try loadProc(loader, "glFramebufferTexture1D", .{&framebufferTexture1D});
    try loadProc(loader, "glFramebufferTexture2D", .{&framebufferTexture2D});
    try loadProc(loader, "glFramebufferTexture3D", .{&framebufferTexture3D});
    try loadProc(loader, "glFramebufferRenderbuffer", .{&framebufferRenderbuffer});
    try loadProc(loader, "glGetFramebufferAttachmentParameteriv", .{&getFramebufferAttachmentParameteriv});
    try loadProc(loader, "glGenerateMipmap", .{&generateMipmap});
    try loadProc(loader, "glBlitFramebuffer", .{&blitFramebuffer});
    try loadProc(loader, "glRenderbufferStorageMultisample", .{&renderbufferStorageMultisample});
    try loadProc(loader, "glFramebufferTextureLayer", .{&framebufferTextureLayer});
    try loadProc(loader, "glMapBufferRange", .{&mapBufferRange});
    try loadProc(loader, "glFlushMappedBufferRange", .{&flushMappedBufferRange});
    try loadProc(loader, "glBindVertexArray", .{&bindVertexArray});
    try loadProc(loader, "glDeleteVertexArrays", .{&deleteVertexArrays});
    try loadProc(loader, "glGenVertexArrays", .{&genVertexArrays});
    try loadProc(loader, "glIsVertexArray", .{&isVertexArray});
    try loadProc(loader, "glDrawArraysInstanced", .{&drawArraysInstanced});
    try loadProc(loader, "glDrawElementsInstanced", .{&drawElementsInstanced});
    try loadProc(loader, "glTexBuffer", .{&texBuffer});
    try loadProc(loader, "glPrimitiveRestartIndex", .{&primitiveRestartIndex});
    try loadProc(loader, "glCopyBufferSubData", .{&copyBufferSubData});
    try loadProc(loader, "glGetUniformIndices", .{&getUniformIndices});
    try loadProc(loader, "glGetActiveUniformsiv", .{&getActiveUniformsiv});
    try loadProc(loader, "glGetActiveUniformName", .{&getActiveUniformName});
    try loadProc(loader, "glGetUniformBlockIndex", .{&getUniformBlockIndex});
    try loadProc(loader, "glGetActiveUniformBlockiv", .{&getActiveUniformBlockiv});
    try loadProc(loader, "glGetActiveUniformBlockName", .{&getActiveUniformBlockName});
    try loadProc(loader, "glUniformBlockBinding", .{&uniformBlockBinding});
    try loadProc(loader, "glDrawElementsBaseVertex", .{&drawElementsBaseVertex});
    try loadProc(loader, "glDrawRangeElementsBaseVertex", .{&drawRangeElementsBaseVertex});
    try loadProc(loader, "glDrawElementsInstancedBaseVertex", .{&drawElementsInstancedBaseVertex});
    try loadProc(loader, "glMultiDrawElementsBaseVertex", .{&multiDrawElementsBaseVertex});
    try loadProc(loader, "glProvokingVertex", .{&provokingVertex});
    try loadProc(loader, "glFenceSync", .{&fenceSync});
    try loadProc(loader, "glIsSync", .{&isSync});
    try loadProc(loader, "glDeleteSync", .{&deleteSync});
    try loadProc(loader, "glClientWaitSync", .{&clientWaitSync});
    try loadProc(loader, "glWaitSync", .{&waitSync});
    try loadProc(loader, "glGetInteger64v", .{&getInteger64v});
    try loadProc(loader, "glGetSynciv", .{&getSynciv});
    try loadProc(loader, "glGetInteger64i_v", .{&getInteger64i_v});
    try loadProc(loader, "glGetBufferParameteri64v", .{&getBufferParameteri64v});
    try loadProc(loader, "glFramebufferTexture", .{&framebufferTexture});
    try loadProc(loader, "glTexImage2DMultisample", .{&texImage2DMultisample});
    try loadProc(loader, "glTexImage3DMultisample", .{&texImage3DMultisample});
    try loadProc(loader, "glGetMultisamplefv", .{&getMultisamplefv});
    try loadProc(loader, "glSampleMaski", .{&sampleMaski});
    try loadProc(loader, "glBindFragDataLocationIndexed", .{&bindFragDataLocationIndexed});
    try loadProc(loader, "glGetFragDataIndex", .{&getFragDataIndex});
    try loadProc(loader, "glGenSamplers", .{&genSamplers});
    try loadProc(loader, "glDeleteSamplers", .{&deleteSamplers});
    try loadProc(loader, "glIsSampler", .{&isSampler});
    try loadProc(loader, "glBindSampler", .{&bindSampler});
    try loadProc(loader, "glSamplerParameteri", .{&samplerParameteri});
    try loadProc(loader, "glSamplerParameteriv", .{&samplerParameteriv});
    try loadProc(loader, "glSamplerParameterf", .{&samplerParameterf});
    try loadProc(loader, "glSamplerParameterfv", .{&samplerParameterfv});
    try loadProc(loader, "glSamplerParameterIiv", .{&samplerParameterIiv});
    try loadProc(loader, "glSamplerParameterIuiv", .{&samplerParameterIuiv});
    try loadProc(loader, "glGetSamplerParameteriv", .{&getSamplerParameteriv});
    try loadProc(loader, "glGetSamplerParameterIiv", .{&getSamplerParameterIiv});
    try loadProc(loader, "glGetSamplerParameterfv", .{&getSamplerParameterfv});
    try loadProc(loader, "glGetSamplerParameterIuiv", .{&getSamplerParameterIuiv});
    try loadProc(loader, "glQueryCounter", .{&queryCounter});
    try loadProc(loader, "glGetQueryObjecti64v", .{&getQueryObjecti64v});
    try loadProc(loader, "glGetQueryObjectui64v", .{&getQueryObjectui64v});
    try loadProc(loader, "glVertexAttribDivisor", .{&vertexAttribDivisor});
    try loadProc(loader, "glVertexAttribP1ui", .{&vertexAttribP1ui});
    try loadProc(loader, "glVertexAttribP1uiv", .{&vertexAttribP1uiv});
    try loadProc(loader, "glVertexAttribP2ui", .{&vertexAttribP2ui});
    try loadProc(loader, "glVertexAttribP2uiv", .{&vertexAttribP2uiv});
    try loadProc(loader, "glVertexAttribP3ui", .{&vertexAttribP3ui});
    try loadProc(loader, "glVertexAttribP3uiv", .{&vertexAttribP3uiv});
    try loadProc(loader, "glVertexAttribP4ui", .{&vertexAttribP4ui});
    try loadProc(loader, "glVertexAttribP4uiv", .{&vertexAttribP4uiv});
}

fn loadProc(loader: GetProcAddress, proc_name: [:0]const u8, bind_addresses: anytype) !void {
    const ProcType = @typeInfo(@TypeOf(bind_addresses.@"0")).pointer.child;
    const raw = loader(proc_name) orelse return error.GL_FunctionNotFound;
    const proc: ProcType = @ptrFromInt(@intFromPtr(raw));
    inline for (bind_addresses) |binding| {
        if (@typeInfo(@TypeOf(binding)).pointer.child != ProcType) {
            @compileError("All bindings must point to the same proc type.");
        }
        binding.* = proc;
    }
}

const linkage: std.builtin.GlobalLinkage = .strong; // desktop gl-3.3
comptime {
    @export(&cullFace, .{ .name = "glCullFace", .linkage = linkage });
    @export(&frontFace, .{ .name = "glFrontFace", .linkage = linkage });
    @export(&hint, .{ .name = "glHint", .linkage = linkage });
    @export(&lineWidth, .{ .name = "glLineWidth", .linkage = linkage });
    @export(&pointSize, .{ .name = "glPointSize", .linkage = linkage });
    @export(&polygonMode, .{ .name = "glPolygonMode", .linkage = linkage });
    @export(&scissor, .{ .name = "glScissor", .linkage = linkage });
    @export(&texParameterf, .{ .name = "glTexParameterf", .linkage = linkage });
    @export(&texParameterfv, .{ .name = "glTexParameterfv", .linkage = linkage });
    @export(&texParameteri, .{ .name = "glTexParameteri", .linkage = linkage });
    @export(&texParameteriv, .{ .name = "glTexParameteriv", .linkage = linkage });
    @export(&texImage1D, .{ .name = "glTexImage1D", .linkage = linkage });
    @export(&texImage2D, .{ .name = "glTexImage2D", .linkage = linkage });
    @export(&drawBuffer, .{ .name = "glDrawBuffer", .linkage = linkage });
    @export(&clear, .{ .name = "glClear", .linkage = linkage });
    @export(&clearColor, .{ .name = "glClearColor", .linkage = linkage });
    @export(&clearStencil, .{ .name = "glClearStencil", .linkage = linkage });
    @export(&stencilMask, .{ .name = "glStencilMask", .linkage = linkage });
    @export(&colorMask, .{ .name = "glColorMask", .linkage = linkage });
    @export(&depthMask, .{ .name = "glDepthMask", .linkage = linkage });
    @export(&disable, .{ .name = "glDisable", .linkage = linkage });
    @export(&enable, .{ .name = "glEnable", .linkage = linkage });
    @export(&finish, .{ .name = "glFinish", .linkage = linkage });
    @export(&flush, .{ .name = "glFlush", .linkage = linkage });
    @export(&blendFunc, .{ .name = "glBlendFunc", .linkage = linkage });
    @export(&logicOp, .{ .name = "glLogicOp", .linkage = linkage });
    @export(&stencilFunc, .{ .name = "glStencilFunc", .linkage = linkage });
    @export(&stencilOp, .{ .name = "glStencilOp", .linkage = linkage });
    @export(&depthFunc, .{ .name = "glDepthFunc", .linkage = linkage });
    @export(&pixelStoref, .{ .name = "glPixelStoref", .linkage = linkage });
    @export(&pixelStorei, .{ .name = "glPixelStorei", .linkage = linkage });
    @export(&readBuffer, .{ .name = "glReadBuffer", .linkage = linkage });
    @export(&readPixels, .{ .name = "glReadPixels", .linkage = linkage });
    @export(&getBooleanv, .{ .name = "glGetBooleanv", .linkage = linkage });
    @export(&getDoublev, .{ .name = "glGetDoublev", .linkage = linkage });
    @export(&getError, .{ .name = "glGetError", .linkage = linkage });
    @export(&getFloatv, .{ .name = "glGetFloatv", .linkage = linkage });
    @export(&getIntegerv, .{ .name = "glGetIntegerv", .linkage = linkage });
    @export(&getString, .{ .name = "glGetString", .linkage = linkage });
    @export(&getTexImage, .{ .name = "glGetTexImage", .linkage = linkage });
    @export(&getTexParameterfv, .{ .name = "glGetTexParameterfv", .linkage = linkage });
    @export(&getTexParameteriv, .{ .name = "glGetTexParameteriv", .linkage = linkage });
    @export(&getTexLevelParameterfv, .{ .name = "glGetTexLevelParameterfv", .linkage = linkage });
    @export(&getTexLevelParameteriv, .{ .name = "glGetTexLevelParameteriv", .linkage = linkage });
    @export(&isEnabled, .{ .name = "glIsEnabled", .linkage = linkage });
    @export(&depthRange, .{ .name = "glDepthRange", .linkage = linkage });
    @export(&viewport, .{ .name = "glViewport", .linkage = linkage });
    @export(&drawArrays, .{ .name = "glDrawArrays", .linkage = linkage });
    @export(&drawElements, .{ .name = "glDrawElements", .linkage = linkage });
    @export(&polygonOffset, .{ .name = "glPolygonOffset", .linkage = linkage });
    @export(&copyTexImage1D, .{ .name = "glCopyTexImage1D", .linkage = linkage });
    @export(&copyTexImage2D, .{ .name = "glCopyTexImage2D", .linkage = linkage });
    @export(&copyTexSubImage1D, .{ .name = "glCopyTexSubImage1D", .linkage = linkage });
    @export(&copyTexSubImage2D, .{ .name = "glCopyTexSubImage2D", .linkage = linkage });
    @export(&texSubImage1D, .{ .name = "glTexSubImage1D", .linkage = linkage });
    @export(&texSubImage2D, .{ .name = "glTexSubImage2D", .linkage = linkage });
    @export(&bindTexture, .{ .name = "glBindTexture", .linkage = linkage });
    @export(&deleteTextures, .{ .name = "glDeleteTextures", .linkage = linkage });
    @export(&genTextures, .{ .name = "glGenTextures", .linkage = linkage });
    @export(&isTexture, .{ .name = "glIsTexture", .linkage = linkage });
    @export(&drawRangeElements, .{ .name = "glDrawRangeElements", .linkage = linkage });
    @export(&texImage3D, .{ .name = "glTexImage3D", .linkage = linkage });
    @export(&texSubImage3D, .{ .name = "glTexSubImage3D", .linkage = linkage });
    @export(&copyTexSubImage3D, .{ .name = "glCopyTexSubImage3D", .linkage = linkage });
    @export(&activeTexture, .{ .name = "glActiveTexture", .linkage = linkage });
    @export(&sampleCoverage, .{ .name = "glSampleCoverage", .linkage = linkage });
    @export(&compressedTexImage3D, .{ .name = "glCompressedTexImage3D", .linkage = linkage });
    @export(&compressedTexImage2D, .{ .name = "glCompressedTexImage2D", .linkage = linkage });
    @export(&compressedTexImage1D, .{ .name = "glCompressedTexImage1D", .linkage = linkage });
    @export(&compressedTexSubImage3D, .{ .name = "glCompressedTexSubImage3D", .linkage = linkage });
    @export(&compressedTexSubImage2D, .{ .name = "glCompressedTexSubImage2D", .linkage = linkage });
    @export(&compressedTexSubImage1D, .{ .name = "glCompressedTexSubImage1D", .linkage = linkage });
    @export(&getCompressedTexImage, .{ .name = "glGetCompressedTexImage", .linkage = linkage });
    @export(&blendFuncSeparate, .{ .name = "glBlendFuncSeparate", .linkage = linkage });
    @export(&multiDrawArrays, .{ .name = "glMultiDrawArrays", .linkage = linkage });
    @export(&multiDrawElements, .{ .name = "glMultiDrawElements", .linkage = linkage });
    @export(&pointParameterf, .{ .name = "glPointParameterf", .linkage = linkage });
    @export(&pointParameterfv, .{ .name = "glPointParameterfv", .linkage = linkage });
    @export(&pointParameteri, .{ .name = "glPointParameteri", .linkage = linkage });
    @export(&pointParameteriv, .{ .name = "glPointParameteriv", .linkage = linkage });
    @export(&blendColor, .{ .name = "glBlendColor", .linkage = linkage });
    @export(&blendEquation, .{ .name = "glBlendEquation", .linkage = linkage });
    @export(&genQueries, .{ .name = "glGenQueries", .linkage = linkage });
    @export(&deleteQueries, .{ .name = "glDeleteQueries", .linkage = linkage });
    @export(&isQuery, .{ .name = "glIsQuery", .linkage = linkage });
    @export(&beginQuery, .{ .name = "glBeginQuery", .linkage = linkage });
    @export(&endQuery, .{ .name = "glEndQuery", .linkage = linkage });
    @export(&getQueryiv, .{ .name = "glGetQueryiv", .linkage = linkage });
    @export(&getQueryObjectiv, .{ .name = "glGetQueryObjectiv", .linkage = linkage });
    @export(&getQueryObjectuiv, .{ .name = "glGetQueryObjectuiv", .linkage = linkage });
    @export(&bindBuffer, .{ .name = "glBindBuffer", .linkage = linkage });
    @export(&deleteBuffers, .{ .name = "glDeleteBuffers", .linkage = linkage });
    @export(&genBuffers, .{ .name = "glGenBuffers", .linkage = linkage });
    @export(&isBuffer, .{ .name = "glIsBuffer", .linkage = linkage });
    @export(&bufferData, .{ .name = "glBufferData", .linkage = linkage });
    @export(&bufferSubData, .{ .name = "glBufferSubData", .linkage = linkage });
    @export(&getBufferSubData, .{ .name = "glGetBufferSubData", .linkage = linkage });
    @export(&mapBuffer, .{ .name = "glMapBuffer", .linkage = linkage });
    @export(&unmapBuffer, .{ .name = "glUnmapBuffer", .linkage = linkage });
    @export(&getBufferParameteriv, .{ .name = "glGetBufferParameteriv", .linkage = linkage });
    @export(&getBufferPointerv, .{ .name = "glGetBufferPointerv", .linkage = linkage });
    @export(&blendEquationSeparate, .{ .name = "glBlendEquationSeparate", .linkage = linkage });
    @export(&drawBuffers, .{ .name = "glDrawBuffers", .linkage = linkage });
    @export(&stencilOpSeparate, .{ .name = "glStencilOpSeparate", .linkage = linkage });
    @export(&stencilFuncSeparate, .{ .name = "glStencilFuncSeparate", .linkage = linkage });
    @export(&stencilMaskSeparate, .{ .name = "glStencilMaskSeparate", .linkage = linkage });
    @export(&attachShader, .{ .name = "glAttachShader", .linkage = linkage });
    @export(&bindAttribLocation, .{ .name = "glBindAttribLocation", .linkage = linkage });
    @export(&compileShader, .{ .name = "glCompileShader", .linkage = linkage });
    @export(&createProgram, .{ .name = "glCreateProgram", .linkage = linkage });
    @export(&createShader, .{ .name = "glCreateShader", .linkage = linkage });
    @export(&deleteProgram, .{ .name = "glDeleteProgram", .linkage = linkage });
    @export(&deleteShader, .{ .name = "glDeleteShader", .linkage = linkage });
    @export(&detachShader, .{ .name = "glDetachShader", .linkage = linkage });
    @export(&disableVertexAttribArray, .{ .name = "glDisableVertexAttribArray", .linkage = linkage });
    @export(&enableVertexAttribArray, .{ .name = "glEnableVertexAttribArray", .linkage = linkage });
    @export(&getActiveAttrib, .{ .name = "glGetActiveAttrib", .linkage = linkage });
    @export(&getActiveUniform, .{ .name = "glGetActiveUniform", .linkage = linkage });
    @export(&getAttachedShaders, .{ .name = "glGetAttachedShaders", .linkage = linkage });
    @export(&getAttribLocation, .{ .name = "glGetAttribLocation", .linkage = linkage });
    @export(&getProgramiv, .{ .name = "glGetProgramiv", .linkage = linkage });
    @export(&getProgramInfoLog, .{ .name = "glGetProgramInfoLog", .linkage = linkage });
    @export(&getShaderiv, .{ .name = "glGetShaderiv", .linkage = linkage });
    @export(&getShaderInfoLog, .{ .name = "glGetShaderInfoLog", .linkage = linkage });
    @export(&getShaderSource, .{ .name = "glGetShaderSource", .linkage = linkage });
    @export(&getUniformLocation, .{ .name = "glGetUniformLocation", .linkage = linkage });
    @export(&getUniformfv, .{ .name = "glGetUniformfv", .linkage = linkage });
    @export(&getUniformiv, .{ .name = "glGetUniformiv", .linkage = linkage });
    @export(&getVertexAttribdv, .{ .name = "glGetVertexAttribdv", .linkage = linkage });
    @export(&getVertexAttribfv, .{ .name = "glGetVertexAttribfv", .linkage = linkage });
    @export(&getVertexAttribiv, .{ .name = "glGetVertexAttribiv", .linkage = linkage });
    @export(&getVertexAttribPointerv, .{ .name = "glGetVertexAttribPointerv", .linkage = linkage });
    @export(&isProgram, .{ .name = "glIsProgram", .linkage = linkage });
    @export(&isShader, .{ .name = "glIsShader", .linkage = linkage });
    @export(&linkProgram, .{ .name = "glLinkProgram", .linkage = linkage });
    @export(&shaderSource, .{ .name = "glShaderSource", .linkage = linkage });
    @export(&useProgram, .{ .name = "glUseProgram", .linkage = linkage });
    @export(&uniform1f, .{ .name = "glUniform1f", .linkage = linkage });
    @export(&uniform2f, .{ .name = "glUniform2f", .linkage = linkage });
    @export(&uniform3f, .{ .name = "glUniform3f", .linkage = linkage });
    @export(&uniform4f, .{ .name = "glUniform4f", .linkage = linkage });
    @export(&uniform1i, .{ .name = "glUniform1i", .linkage = linkage });
    @export(&uniform2i, .{ .name = "glUniform2i", .linkage = linkage });
    @export(&uniform3i, .{ .name = "glUniform3i", .linkage = linkage });
    @export(&uniform4i, .{ .name = "glUniform4i", .linkage = linkage });
    @export(&uniform1fv, .{ .name = "glUniform1fv", .linkage = linkage });
    @export(&uniform2fv, .{ .name = "glUniform2fv", .linkage = linkage });
    @export(&uniform3fv, .{ .name = "glUniform3fv", .linkage = linkage });
    @export(&uniform4fv, .{ .name = "glUniform4fv", .linkage = linkage });
    @export(&uniform1iv, .{ .name = "glUniform1iv", .linkage = linkage });
    @export(&uniform2iv, .{ .name = "glUniform2iv", .linkage = linkage });
    @export(&uniform3iv, .{ .name = "glUniform3iv", .linkage = linkage });
    @export(&uniform4iv, .{ .name = "glUniform4iv", .linkage = linkage });
    @export(&uniformMatrix2fv, .{ .name = "glUniformMatrix2fv", .linkage = linkage });
    @export(&uniformMatrix3fv, .{ .name = "glUniformMatrix3fv", .linkage = linkage });
    @export(&uniformMatrix4fv, .{ .name = "glUniformMatrix4fv", .linkage = linkage });
    @export(&validateProgram, .{ .name = "glValidateProgram", .linkage = linkage });
    @export(&vertexAttrib1d, .{ .name = "glVertexAttrib1d", .linkage = linkage });
    @export(&vertexAttrib1dv, .{ .name = "glVertexAttrib1dv", .linkage = linkage });
    @export(&vertexAttrib1f, .{ .name = "glVertexAttrib1f", .linkage = linkage });
    @export(&vertexAttrib1fv, .{ .name = "glVertexAttrib1fv", .linkage = linkage });
    @export(&vertexAttrib1s, .{ .name = "glVertexAttrib1s", .linkage = linkage });
    @export(&vertexAttrib1sv, .{ .name = "glVertexAttrib1sv", .linkage = linkage });
    @export(&vertexAttrib2d, .{ .name = "glVertexAttrib2d", .linkage = linkage });
    @export(&vertexAttrib2dv, .{ .name = "glVertexAttrib2dv", .linkage = linkage });
    @export(&vertexAttrib2f, .{ .name = "glVertexAttrib2f", .linkage = linkage });
    @export(&vertexAttrib2fv, .{ .name = "glVertexAttrib2fv", .linkage = linkage });
    @export(&vertexAttrib2s, .{ .name = "glVertexAttrib2s", .linkage = linkage });
    @export(&vertexAttrib2sv, .{ .name = "glVertexAttrib2sv", .linkage = linkage });
    @export(&vertexAttrib3d, .{ .name = "glVertexAttrib3d", .linkage = linkage });
    @export(&vertexAttrib3dv, .{ .name = "glVertexAttrib3dv", .linkage = linkage });
    @export(&vertexAttrib3f, .{ .name = "glVertexAttrib3f", .linkage = linkage });
    @export(&vertexAttrib3fv, .{ .name = "glVertexAttrib3fv", .linkage = linkage });
    @export(&vertexAttrib3s, .{ .name = "glVertexAttrib3s", .linkage = linkage });
    @export(&vertexAttrib3sv, .{ .name = "glVertexAttrib3sv", .linkage = linkage });
    @export(&vertexAttrib4Nbv, .{ .name = "glVertexAttrib4Nbv", .linkage = linkage });
    @export(&vertexAttrib4Niv, .{ .name = "glVertexAttrib4Niv", .linkage = linkage });
    @export(&vertexAttrib4Nsv, .{ .name = "glVertexAttrib4Nsv", .linkage = linkage });
    @export(&vertexAttrib4Nub, .{ .name = "glVertexAttrib4Nub", .linkage = linkage });
    @export(&vertexAttrib4Nubv, .{ .name = "glVertexAttrib4Nubv", .linkage = linkage });
    @export(&vertexAttrib4Nuiv, .{ .name = "glVertexAttrib4Nuiv", .linkage = linkage });
    @export(&vertexAttrib4Nusv, .{ .name = "glVertexAttrib4Nusv", .linkage = linkage });
    @export(&vertexAttrib4bv, .{ .name = "glVertexAttrib4bv", .linkage = linkage });
    @export(&vertexAttrib4d, .{ .name = "glVertexAttrib4d", .linkage = linkage });
    @export(&vertexAttrib4dv, .{ .name = "glVertexAttrib4dv", .linkage = linkage });
    @export(&vertexAttrib4f, .{ .name = "glVertexAttrib4f", .linkage = linkage });
    @export(&vertexAttrib4fv, .{ .name = "glVertexAttrib4fv", .linkage = linkage });
    @export(&vertexAttrib4iv, .{ .name = "glVertexAttrib4iv", .linkage = linkage });
    @export(&vertexAttrib4s, .{ .name = "glVertexAttrib4s", .linkage = linkage });
    @export(&vertexAttrib4sv, .{ .name = "glVertexAttrib4sv", .linkage = linkage });
    @export(&vertexAttrib4ubv, .{ .name = "glVertexAttrib4ubv", .linkage = linkage });
    @export(&vertexAttrib4uiv, .{ .name = "glVertexAttrib4uiv", .linkage = linkage });
    @export(&vertexAttrib4usv, .{ .name = "glVertexAttrib4usv", .linkage = linkage });
    @export(&vertexAttribPointer, .{ .name = "glVertexAttribPointer", .linkage = linkage });
    @export(&uniformMatrix2x3fv, .{ .name = "glUniformMatrix2x3fv", .linkage = linkage });
    @export(&uniformMatrix3x2fv, .{ .name = "glUniformMatrix3x2fv", .linkage = linkage });
    @export(&uniformMatrix2x4fv, .{ .name = "glUniformMatrix2x4fv", .linkage = linkage });
    @export(&uniformMatrix4x2fv, .{ .name = "glUniformMatrix4x2fv", .linkage = linkage });
    @export(&uniformMatrix3x4fv, .{ .name = "glUniformMatrix3x4fv", .linkage = linkage });
    @export(&uniformMatrix4x3fv, .{ .name = "glUniformMatrix4x3fv", .linkage = linkage });
    @export(&colorMaski, .{ .name = "glColorMaski", .linkage = linkage });
    @export(&getBooleani_v, .{ .name = "glGetBooleani_v", .linkage = linkage });
    @export(&getIntegeri_v, .{ .name = "glGetIntegeri_v", .linkage = linkage });
    @export(&enablei, .{ .name = "glEnablei", .linkage = linkage });
    @export(&disablei, .{ .name = "glDisablei", .linkage = linkage });
    @export(&isEnabledi, .{ .name = "glIsEnabledi", .linkage = linkage });
    @export(&beginTransformFeedback, .{ .name = "glBeginTransformFeedback", .linkage = linkage });
    @export(&endTransformFeedback, .{ .name = "glEndTransformFeedback", .linkage = linkage });
    @export(&bindBufferRange, .{ .name = "glBindBufferRange", .linkage = linkage });
    @export(&bindBufferBase, .{ .name = "glBindBufferBase", .linkage = linkage });
    @export(&transformFeedbackVaryings, .{ .name = "glTransformFeedbackVaryings", .linkage = linkage });
    @export(&getTransformFeedbackVarying, .{ .name = "glGetTransformFeedbackVarying", .linkage = linkage });
    @export(&clampColor, .{ .name = "glClampColor", .linkage = linkage });
    @export(&beginConditionalRender, .{ .name = "glBeginConditionalRender", .linkage = linkage });
    @export(&endConditionalRender, .{ .name = "glEndConditionalRender", .linkage = linkage });
    @export(&vertexAttribIPointer, .{ .name = "glVertexAttribIPointer", .linkage = linkage });
    @export(&getVertexAttribIiv, .{ .name = "glGetVertexAttribIiv", .linkage = linkage });
    @export(&getVertexAttribIuiv, .{ .name = "glGetVertexAttribIuiv", .linkage = linkage });
    @export(&vertexAttribI1i, .{ .name = "glVertexAttribI1i", .linkage = linkage });
    @export(&vertexAttribI2i, .{ .name = "glVertexAttribI2i", .linkage = linkage });
    @export(&vertexAttribI3i, .{ .name = "glVertexAttribI3i", .linkage = linkage });
    @export(&vertexAttribI4i, .{ .name = "glVertexAttribI4i", .linkage = linkage });
    @export(&vertexAttribI1ui, .{ .name = "glVertexAttribI1ui", .linkage = linkage });
    @export(&vertexAttribI2ui, .{ .name = "glVertexAttribI2ui", .linkage = linkage });
    @export(&vertexAttribI3ui, .{ .name = "glVertexAttribI3ui", .linkage = linkage });
    @export(&vertexAttribI4ui, .{ .name = "glVertexAttribI4ui", .linkage = linkage });
    @export(&vertexAttribI1iv, .{ .name = "glVertexAttribI1iv", .linkage = linkage });
    @export(&vertexAttribI2iv, .{ .name = "glVertexAttribI2iv", .linkage = linkage });
    @export(&vertexAttribI3iv, .{ .name = "glVertexAttribI3iv", .linkage = linkage });
    @export(&vertexAttribI4iv, .{ .name = "glVertexAttribI4iv", .linkage = linkage });
    @export(&vertexAttribI1uiv, .{ .name = "glVertexAttribI1uiv", .linkage = linkage });
    @export(&vertexAttribI2uiv, .{ .name = "glVertexAttribI2uiv", .linkage = linkage });
    @export(&vertexAttribI3uiv, .{ .name = "glVertexAttribI3uiv", .linkage = linkage });
    @export(&vertexAttribI4uiv, .{ .name = "glVertexAttribI4uiv", .linkage = linkage });
    @export(&vertexAttribI4bv, .{ .name = "glVertexAttribI4bv", .linkage = linkage });
    @export(&vertexAttribI4sv, .{ .name = "glVertexAttribI4sv", .linkage = linkage });
    @export(&vertexAttribI4ubv, .{ .name = "glVertexAttribI4ubv", .linkage = linkage });
    @export(&vertexAttribI4usv, .{ .name = "glVertexAttribI4usv", .linkage = linkage });
    @export(&getUniformuiv, .{ .name = "glGetUniformuiv", .linkage = linkage });
    @export(&bindFragDataLocation, .{ .name = "glBindFragDataLocation", .linkage = linkage });
    @export(&getFragDataLocation, .{ .name = "glGetFragDataLocation", .linkage = linkage });
    @export(&uniform1ui, .{ .name = "glUniform1ui", .linkage = linkage });
    @export(&uniform2ui, .{ .name = "glUniform2ui", .linkage = linkage });
    @export(&uniform3ui, .{ .name = "glUniform3ui", .linkage = linkage });
    @export(&uniform4ui, .{ .name = "glUniform4ui", .linkage = linkage });
    @export(&uniform1uiv, .{ .name = "glUniform1uiv", .linkage = linkage });
    @export(&uniform2uiv, .{ .name = "glUniform2uiv", .linkage = linkage });
    @export(&uniform3uiv, .{ .name = "glUniform3uiv", .linkage = linkage });
    @export(&uniform4uiv, .{ .name = "glUniform4uiv", .linkage = linkage });
    @export(&texParameterIiv, .{ .name = "glTexParameterIiv", .linkage = linkage });
    @export(&texParameterIuiv, .{ .name = "glTexParameterIuiv", .linkage = linkage });
    @export(&getTexParameterIiv, .{ .name = "glGetTexParameterIiv", .linkage = linkage });
    @export(&getTexParameterIuiv, .{ .name = "glGetTexParameterIuiv", .linkage = linkage });
    @export(&clearBufferiv, .{ .name = "glClearBufferiv", .linkage = linkage });
    @export(&clearBufferuiv, .{ .name = "glClearBufferuiv", .linkage = linkage });
    @export(&clearBufferfv, .{ .name = "glClearBufferfv", .linkage = linkage });
    @export(&clearBufferfi, .{ .name = "glClearBufferfi", .linkage = linkage });
    @export(&getStringi, .{ .name = "glGetStringi", .linkage = linkage });
    @export(&isRenderbuffer, .{ .name = "glIsRenderbuffer", .linkage = linkage });
    @export(&bindRenderbuffer, .{ .name = "glBindRenderbuffer", .linkage = linkage });
    @export(&deleteRenderbuffers, .{ .name = "glDeleteRenderbuffers", .linkage = linkage });
    @export(&genRenderbuffers, .{ .name = "glGenRenderbuffers", .linkage = linkage });
    @export(&renderbufferStorage, .{ .name = "glRenderbufferStorage", .linkage = linkage });
    @export(&getRenderbufferParameteriv, .{ .name = "glGetRenderbufferParameteriv", .linkage = linkage });
    @export(&isFramebuffer, .{ .name = "glIsFramebuffer", .linkage = linkage });
    @export(&bindFramebuffer, .{ .name = "glBindFramebuffer", .linkage = linkage });
    @export(&deleteFramebuffers, .{ .name = "glDeleteFramebuffers", .linkage = linkage });
    @export(&genFramebuffers, .{ .name = "glGenFramebuffers", .linkage = linkage });
    @export(&checkFramebufferStatus, .{ .name = "glCheckFramebufferStatus", .linkage = linkage });
    @export(&framebufferTexture1D, .{ .name = "glFramebufferTexture1D", .linkage = linkage });
    @export(&framebufferTexture2D, .{ .name = "glFramebufferTexture2D", .linkage = linkage });
    @export(&framebufferTexture3D, .{ .name = "glFramebufferTexture3D", .linkage = linkage });
    @export(&framebufferRenderbuffer, .{ .name = "glFramebufferRenderbuffer", .linkage = linkage });
    @export(&getFramebufferAttachmentParameteriv, .{ .name = "glGetFramebufferAttachmentParameteriv", .linkage = linkage });
    @export(&generateMipmap, .{ .name = "glGenerateMipmap", .linkage = linkage });
    @export(&blitFramebuffer, .{ .name = "glBlitFramebuffer", .linkage = linkage });
    @export(&renderbufferStorageMultisample, .{ .name = "glRenderbufferStorageMultisample", .linkage = linkage });
    @export(&framebufferTextureLayer, .{ .name = "glFramebufferTextureLayer", .linkage = linkage });
    @export(&mapBufferRange, .{ .name = "glMapBufferRange", .linkage = linkage });
    @export(&flushMappedBufferRange, .{ .name = "glFlushMappedBufferRange", .linkage = linkage });
    @export(&bindVertexArray, .{ .name = "glBindVertexArray", .linkage = linkage });
    @export(&deleteVertexArrays, .{ .name = "glDeleteVertexArrays", .linkage = linkage });
    @export(&genVertexArrays, .{ .name = "glGenVertexArrays", .linkage = linkage });
    @export(&isVertexArray, .{ .name = "glIsVertexArray", .linkage = linkage });
    @export(&drawArraysInstanced, .{ .name = "glDrawArraysInstanced", .linkage = linkage });
    @export(&drawElementsInstanced, .{ .name = "glDrawElementsInstanced", .linkage = linkage });
    @export(&texBuffer, .{ .name = "glTexBuffer", .linkage = linkage });
    @export(&primitiveRestartIndex, .{ .name = "glPrimitiveRestartIndex", .linkage = linkage });
    @export(&copyBufferSubData, .{ .name = "glCopyBufferSubData", .linkage = linkage });
    @export(&getUniformIndices, .{ .name = "glGetUniformIndices", .linkage = linkage });
    @export(&getActiveUniformsiv, .{ .name = "glGetActiveUniformsiv", .linkage = linkage });
    @export(&getActiveUniformName, .{ .name = "glGetActiveUniformName", .linkage = linkage });
    @export(&getUniformBlockIndex, .{ .name = "glGetUniformBlockIndex", .linkage = linkage });
    @export(&getActiveUniformBlockiv, .{ .name = "glGetActiveUniformBlockiv", .linkage = linkage });
    @export(&getActiveUniformBlockName, .{ .name = "glGetActiveUniformBlockName", .linkage = linkage });
    @export(&uniformBlockBinding, .{ .name = "glUniformBlockBinding", .linkage = linkage });
    @export(&drawElementsBaseVertex, .{ .name = "glDrawElementsBaseVertex", .linkage = linkage });
    @export(&drawRangeElementsBaseVertex, .{ .name = "glDrawRangeElementsBaseVertex", .linkage = linkage });
    @export(&drawElementsInstancedBaseVertex, .{ .name = "glDrawElementsInstancedBaseVertex", .linkage = linkage });
    @export(&multiDrawElementsBaseVertex, .{ .name = "glMultiDrawElementsBaseVertex", .linkage = linkage });
    @export(&provokingVertex, .{ .name = "glProvokingVertex", .linkage = linkage });
    @export(&fenceSync, .{ .name = "glFenceSync", .linkage = linkage });
    @export(&isSync, .{ .name = "glIsSync", .linkage = linkage });
    @export(&deleteSync, .{ .name = "glDeleteSync", .linkage = linkage });
    @export(&clientWaitSync, .{ .name = "glClientWaitSync", .linkage = linkage });
    @export(&waitSync, .{ .name = "glWaitSync", .linkage = linkage });
    @export(&getInteger64v, .{ .name = "glGetInteger64v", .linkage = linkage });
    @export(&getSynciv, .{ .name = "glGetSynciv", .linkage = linkage });
    @export(&getInteger64i_v, .{ .name = "glGetInteger64i_v", .linkage = linkage });
    @export(&getBufferParameteri64v, .{ .name = "glGetBufferParameteri64v", .linkage = linkage });
    @export(&framebufferTexture, .{ .name = "glFramebufferTexture", .linkage = linkage });
    @export(&texImage2DMultisample, .{ .name = "glTexImage2DMultisample", .linkage = linkage });
    @export(&texImage3DMultisample, .{ .name = "glTexImage3DMultisample", .linkage = linkage });
    @export(&getMultisamplefv, .{ .name = "glGetMultisamplefv", .linkage = linkage });
    @export(&sampleMaski, .{ .name = "glSampleMaski", .linkage = linkage });
    @export(&bindFragDataLocationIndexed, .{ .name = "glBindFragDataLocationIndexed", .linkage = linkage });
    @export(&getFragDataIndex, .{ .name = "glGetFragDataIndex", .linkage = linkage });
    @export(&genSamplers, .{ .name = "glGenSamplers", .linkage = linkage });
    @export(&deleteSamplers, .{ .name = "glDeleteSamplers", .linkage = linkage });
    @export(&isSampler, .{ .name = "glIsSampler", .linkage = linkage });
    @export(&bindSampler, .{ .name = "glBindSampler", .linkage = linkage });
    @export(&samplerParameteri, .{ .name = "glSamplerParameteri", .linkage = linkage });
    @export(&samplerParameteriv, .{ .name = "glSamplerParameteriv", .linkage = linkage });
    @export(&samplerParameterf, .{ .name = "glSamplerParameterf", .linkage = linkage });
    @export(&samplerParameterfv, .{ .name = "glSamplerParameterfv", .linkage = linkage });
    @export(&samplerParameterIiv, .{ .name = "glSamplerParameterIiv", .linkage = linkage });
    @export(&samplerParameterIuiv, .{ .name = "glSamplerParameterIuiv", .linkage = linkage });
    @export(&getSamplerParameteriv, .{ .name = "glGetSamplerParameteriv", .linkage = linkage });
    @export(&getSamplerParameterIiv, .{ .name = "glGetSamplerParameterIiv", .linkage = linkage });
    @export(&getSamplerParameterfv, .{ .name = "glGetSamplerParameterfv", .linkage = linkage });
    @export(&getSamplerParameterIuiv, .{ .name = "glGetSamplerParameterIuiv", .linkage = linkage });
    @export(&queryCounter, .{ .name = "glQueryCounter", .linkage = linkage });
    @export(&getQueryObjecti64v, .{ .name = "glGetQueryObjecti64v", .linkage = linkage });
    @export(&getQueryObjectui64v, .{ .name = "glGetQueryObjectui64v", .linkage = linkage });
    @export(&vertexAttribDivisor, .{ .name = "glVertexAttribDivisor", .linkage = linkage });
    @export(&vertexAttribP1ui, .{ .name = "glVertexAttribP1ui", .linkage = linkage });
    @export(&vertexAttribP1uiv, .{ .name = "glVertexAttribP1uiv", .linkage = linkage });
    @export(&vertexAttribP2ui, .{ .name = "glVertexAttribP2ui", .linkage = linkage });
    @export(&vertexAttribP2uiv, .{ .name = "glVertexAttribP2uiv", .linkage = linkage });
    @export(&vertexAttribP3ui, .{ .name = "glVertexAttribP3ui", .linkage = linkage });
    @export(&vertexAttribP3uiv, .{ .name = "glVertexAttribP3uiv", .linkage = linkage });
    @export(&vertexAttribP4ui, .{ .name = "glVertexAttribP4ui", .linkage = linkage });
    @export(&vertexAttribP4uiv, .{ .name = "glVertexAttribP4uiv", .linkage = linkage });
}
