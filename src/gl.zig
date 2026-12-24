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

pub const token = enum(c_int) {
    depth_buffer_bit = 0x100,
    stencil_buffer_bit = 0x400,
    color_buffer_bit = 0x4000,
    @"false" = 0x0,
    @"true" = 0x1,
    points = 0x0,
    lines = 0x1,
    line_loop = 0x2,
    line_strip = 0x3,
    triangles = 0x4,
    triangle_strip = 0x5,
    triangle_fan = 0x6,
    quads = 0x7,
    never = 0x200,
    less = 0x201,
    equal = 0x202,
    lequal = 0x203,
    greater = 0x204,
    notequal = 0x205,
    gequal = 0x206,
    always = 0x207,
    zero = 0x0,
    one = 0x1,
    src_color = 0x300,
    one_minus_src_color = 0x301,
    src_alpha = 0x302,
    one_minus_src_alpha = 0x303,
    dst_alpha = 0x304,
    one_minus_dst_alpha = 0x305,
    dst_color = 0x306,
    one_minus_dst_color = 0x307,
    src_alpha_saturate = 0x308,
    none = 0x0,
    front_left = 0x400,
    front_right = 0x401,
    back_left = 0x402,
    back_right = 0x403,
    front = 0x404,
    back = 0x405,
    left = 0x406,
    right = 0x407,
    front_and_back = 0x408,
    no_error = 0x0,
    invalid_enum = 0x500,
    invalid_value = 0x501,
    invalid_operation = 0x502,
    out_of_memory = 0x505,
    cw = 0x900,
    ccw = 0x901,
    point_size = 0xB11,
    point_size_range = 0xB12,
    point_size_granularity = 0xB13,
    line_smooth = 0xB20,
    line_width = 0xB21,
    line_width_range = 0xB22,
    line_width_granularity = 0xB23,
    polygon_mode = 0xB40,
    polygon_smooth = 0xB41,
    cull_face = 0xB44,
    cull_face_mode = 0xB45,
    front_face = 0xB46,
    depth_range = 0xB70,
    depth_test = 0xB71,
    depth_writemask = 0xB72,
    depth_clear_value = 0xB73,
    depth_func = 0xB74,
    stencil_test = 0xB90,
    stencil_clear_value = 0xB91,
    stencil_func = 0xB92,
    stencil_value_mask = 0xB93,
    stencil_fail = 0xB94,
    stencil_pass_depth_fail = 0xB95,
    stencil_pass_depth_pass = 0xB96,
    stencil_ref = 0xB97,
    stencil_writemask = 0xB98,
    viewport = 0xBA2,
    dither = 0xBD0,
    blend_dst = 0xBE0,
    blend_src = 0xBE1,
    blend = 0xBE2,
    logic_op_mode = 0xBF0,
    draw_buffer = 0xC01,
    read_buffer = 0xC02,
    scissor_box = 0xC10,
    scissor_test = 0xC11,
    color_clear_value = 0xC22,
    color_writemask = 0xC23,
    doublebuffer = 0xC32,
    stereo = 0xC33,
    line_smooth_hint = 0xC52,
    polygon_smooth_hint = 0xC53,
    unpack_swap_bytes = 0xCF0,
    unpack_lsb_first = 0xCF1,
    unpack_row_length = 0xCF2,
    unpack_skip_rows = 0xCF3,
    unpack_skip_pixels = 0xCF4,
    unpack_alignment = 0xCF5,
    pack_swap_bytes = 0xD00,
    pack_lsb_first = 0xD01,
    pack_row_length = 0xD02,
    pack_skip_rows = 0xD03,
    pack_skip_pixels = 0xD04,
    pack_alignment = 0xD05,
    max_texture_size = 0xD33,
    max_viewport_dims = 0xD3A,
    subpixel_bits = 0xD50,
    texture_1d = 0xDE0,
    texture_2d = 0xDE1,
    texture_width = 0x1000,
    texture_height = 0x1001,
    texture_border_color = 0x1004,
    dont_care = 0x1100,
    fastest = 0x1101,
    nicest = 0x1102,
    byte = 0x1400,
    unsigned_byte = 0x1401,
    short = 0x1402,
    unsigned_short = 0x1403,
    int = 0x1404,
    unsigned_int = 0x1405,
    float = 0x1406,
    stack_overflow = 0x503,
    stack_underflow = 0x504,
    clear = 0x1500,
    @"and" = 0x1501,
    and_reverse = 0x1502,
    copy = 0x1503,
    and_inverted = 0x1504,
    noop = 0x1505,
    xor = 0x1506,
    @"or" = 0x1507,
    nor = 0x1508,
    equiv = 0x1509,
    invert = 0x150A,
    or_reverse = 0x150B,
    copy_inverted = 0x150C,
    or_inverted = 0x150D,
    nand = 0x150E,
    set = 0x150F,
    texture = 0x1702,
    color = 0x1800,
    depth = 0x1801,
    stencil = 0x1802,
    stencil_index = 0x1901,
    depth_component = 0x1902,
    red = 0x1903,
    green = 0x1904,
    blue = 0x1905,
    alpha = 0x1906,
    rgb = 0x1907,
    rgba = 0x1908,
    point = 0x1B00,
    line = 0x1B01,
    fill = 0x1B02,
    keep = 0x1E00,
    replace = 0x1E01,
    incr = 0x1E02,
    decr = 0x1E03,
    vendor = 0x1F00,
    renderer = 0x1F01,
    version = 0x1F02,
    extensions = 0x1F03,
    nearest = 0x2600,
    linear = 0x2601,
    nearest_mipmap_nearest = 0x2700,
    linear_mipmap_nearest = 0x2701,
    nearest_mipmap_linear = 0x2702,
    linear_mipmap_linear = 0x2703,
    texture_mag_filter = 0x2800,
    texture_min_filter = 0x2801,
    texture_wrap_s = 0x2802,
    texture_wrap_t = 0x2803,
    repeat = 0x2901,
    color_logic_op = 0xBF2,
    polygon_offset_units = 0x2A00,
    polygon_offset_point = 0x2A01,
    polygon_offset_line = 0x2A02,
    polygon_offset_fill = 0x8037,
    polygon_offset_factor = 0x8038,
    texture_binding_1d = 0x8068,
    texture_binding_2d = 0x8069,
    texture_internal_format = 0x1003,
    texture_red_size = 0x805C,
    texture_green_size = 0x805D,
    texture_blue_size = 0x805E,
    texture_alpha_size = 0x805F,
    double = 0x140A,
    proxy_texture_1d = 0x8063,
    proxy_texture_2d = 0x8064,
    r3_g3_b2 = 0x2A10,
    rgb4 = 0x804F,
    rgb5 = 0x8050,
    rgb8 = 0x8051,
    rgb10 = 0x8052,
    rgb12 = 0x8053,
    rgb16 = 0x8054,
    rgba2 = 0x8055,
    rgba4 = 0x8056,
    rgb5_a1 = 0x8057,
    rgba8 = 0x8058,
    rgb10_a2 = 0x8059,
    rgba12 = 0x805A,
    rgba16 = 0x805B,
    vertex_array = 0x8074,
    unsigned_byte_3_3_2 = 0x8032,
    unsigned_short_4_4_4_4 = 0x8033,
    unsigned_short_5_5_5_1 = 0x8034,
    unsigned_int_8_8_8_8 = 0x8035,
    unsigned_int_10_10_10_2 = 0x8036,
    texture_binding_3d = 0x806A,
    pack_skip_images = 0x806B,
    pack_image_height = 0x806C,
    unpack_skip_images = 0x806D,
    unpack_image_height = 0x806E,
    texture_3d = 0x806F,
    proxy_texture_3d = 0x8070,
    texture_depth = 0x8071,
    texture_wrap_r = 0x8072,
    max_3d_texture_size = 0x8073,
    unsigned_byte_2_3_3_rev = 0x8362,
    unsigned_short_5_6_5 = 0x8363,
    unsigned_short_5_6_5_rev = 0x8364,
    unsigned_short_4_4_4_4_rev = 0x8365,
    unsigned_short_1_5_5_5_rev = 0x8366,
    unsigned_int_8_8_8_8_rev = 0x8367,
    unsigned_int_2_10_10_10_rev = 0x8368,
    bgr = 0x80E0,
    bgra = 0x80E1,
    max_elements_vertices = 0x80E8,
    max_elements_indices = 0x80E9,
    clamp_to_edge = 0x812F,
    texture_min_lod = 0x813A,
    texture_max_lod = 0x813B,
    texture_base_level = 0x813C,
    texture_max_level = 0x813D,
    smooth_point_size_range = 0xB12,
    smooth_point_size_granularity = 0xB13,
    smooth_line_width_range = 0xB22,
    smooth_line_width_granularity = 0xB23,
    aliased_line_width_range = 0x846E,
    texture0 = 0x84C0,
    texture1 = 0x84C1,
    texture2 = 0x84C2,
    texture3 = 0x84C3,
    texture4 = 0x84C4,
    texture5 = 0x84C5,
    texture6 = 0x84C6,
    texture7 = 0x84C7,
    texture8 = 0x84C8,
    texture9 = 0x84C9,
    texture10 = 0x84CA,
    texture11 = 0x84CB,
    texture12 = 0x84CC,
    texture13 = 0x84CD,
    texture14 = 0x84CE,
    texture15 = 0x84CF,
    texture16 = 0x84D0,
    texture17 = 0x84D1,
    texture18 = 0x84D2,
    texture19 = 0x84D3,
    texture20 = 0x84D4,
    texture21 = 0x84D5,
    texture22 = 0x84D6,
    texture23 = 0x84D7,
    texture24 = 0x84D8,
    texture25 = 0x84D9,
    texture26 = 0x84DA,
    texture27 = 0x84DB,
    texture28 = 0x84DC,
    texture29 = 0x84DD,
    texture30 = 0x84DE,
    texture31 = 0x84DF,
    active_texture = 0x84E0,
    multisample = 0x809D,
    sample_alpha_to_coverage = 0x809E,
    sample_alpha_to_one = 0x809F,
    sample_coverage = 0x80A0,
    sample_buffers = 0x80A8,
    samples = 0x80A9,
    sample_coverage_value = 0x80AA,
    sample_coverage_invert = 0x80AB,
    texture_cube_map = 0x8513,
    texture_binding_cube_map = 0x8514,
    texture_cube_map_positive_x = 0x8515,
    texture_cube_map_negative_x = 0x8516,
    texture_cube_map_positive_y = 0x8517,
    texture_cube_map_negative_y = 0x8518,
    texture_cube_map_positive_z = 0x8519,
    texture_cube_map_negative_z = 0x851A,
    proxy_texture_cube_map = 0x851B,
    max_cube_map_texture_size = 0x851C,
    compressed_rgb = 0x84ED,
    compressed_rgba = 0x84EE,
    texture_compression_hint = 0x84EF,
    texture_compressed_image_size = 0x86A0,
    texture_compressed = 0x86A1,
    num_compressed_texture_formats = 0x86A2,
    compressed_texture_formats = 0x86A3,
    clamp_to_border = 0x812D,
    blend_dst_rgb = 0x80C8,
    blend_src_rgb = 0x80C9,
    blend_dst_alpha = 0x80CA,
    blend_src_alpha = 0x80CB,
    point_fade_threshold_size = 0x8128,
    depth_component16 = 0x81A5,
    depth_component24 = 0x81A6,
    depth_component32 = 0x81A7,
    mirrored_repeat = 0x8370,
    max_texture_lod_bias = 0x84FD,
    texture_lod_bias = 0x8501,
    incr_wrap = 0x8507,
    decr_wrap = 0x8508,
    texture_depth_size = 0x884A,
    texture_compare_mode = 0x884C,
    texture_compare_func = 0x884D,
    blend_color = 0x8005,
    blend_equation = 0x8009,
    constant_color = 0x8001,
    one_minus_constant_color = 0x8002,
    constant_alpha = 0x8003,
    one_minus_constant_alpha = 0x8004,
    func_add = 0x8006,
    func_reverse_subtract = 0x800B,
    func_subtract = 0x800A,
    min = 0x8007,
    max = 0x8008,
    buffer_size = 0x8764,
    buffer_usage = 0x8765,
    query_counter_bits = 0x8864,
    current_query = 0x8865,
    query_result = 0x8866,
    query_result_available = 0x8867,
    array_buffer = 0x8892,
    element_array_buffer = 0x8893,
    array_buffer_binding = 0x8894,
    element_array_buffer_binding = 0x8895,
    vertex_attrib_array_buffer_binding = 0x889F,
    read_only = 0x88B8,
    write_only = 0x88B9,
    read_write = 0x88BA,
    buffer_access = 0x88BB,
    buffer_mapped = 0x88BC,
    buffer_map_pointer = 0x88BD,
    stream_draw = 0x88E0,
    stream_read = 0x88E1,
    stream_copy = 0x88E2,
    static_draw = 0x88E4,
    static_read = 0x88E5,
    static_copy = 0x88E6,
    dynamic_draw = 0x88E8,
    dynamic_read = 0x88E9,
    dynamic_copy = 0x88EA,
    samples_passed = 0x8914,
    src1_alpha = 0x8589,
    blend_equation_rgb = 0x8009,
    vertex_attrib_array_enabled = 0x8622,
    vertex_attrib_array_size = 0x8623,
    vertex_attrib_array_stride = 0x8624,
    vertex_attrib_array_type = 0x8625,
    current_vertex_attrib = 0x8626,
    vertex_program_point_size = 0x8642,
    vertex_attrib_array_pointer = 0x8645,
    stencil_back_func = 0x8800,
    stencil_back_fail = 0x8801,
    stencil_back_pass_depth_fail = 0x8802,
    stencil_back_pass_depth_pass = 0x8803,
    max_draw_buffers = 0x8824,
    draw_buffer0 = 0x8825,
    draw_buffer1 = 0x8826,
    draw_buffer2 = 0x8827,
    draw_buffer3 = 0x8828,
    draw_buffer4 = 0x8829,
    draw_buffer5 = 0x882A,
    draw_buffer6 = 0x882B,
    draw_buffer7 = 0x882C,
    draw_buffer8 = 0x882D,
    draw_buffer9 = 0x882E,
    draw_buffer10 = 0x882F,
    draw_buffer11 = 0x8830,
    draw_buffer12 = 0x8831,
    draw_buffer13 = 0x8832,
    draw_buffer14 = 0x8833,
    draw_buffer15 = 0x8834,
    blend_equation_alpha = 0x883D,
    max_vertex_attribs = 0x8869,
    vertex_attrib_array_normalized = 0x886A,
    max_texture_image_units = 0x8872,
    fragment_shader = 0x8B30,
    vertex_shader = 0x8B31,
    max_fragment_uniform_components = 0x8B49,
    max_vertex_uniform_components = 0x8B4A,
    max_varying_floats = 0x8B4B,
    max_vertex_texture_image_units = 0x8B4C,
    max_combined_texture_image_units = 0x8B4D,
    shader_type = 0x8B4F,
    float_vec2 = 0x8B50,
    float_vec3 = 0x8B51,
    float_vec4 = 0x8B52,
    int_vec2 = 0x8B53,
    int_vec3 = 0x8B54,
    int_vec4 = 0x8B55,
    @"bool" = 0x8B56,
    bool_vec2 = 0x8B57,
    bool_vec3 = 0x8B58,
    bool_vec4 = 0x8B59,
    float_mat2 = 0x8B5A,
    float_mat3 = 0x8B5B,
    float_mat4 = 0x8B5C,
    sampler_1d = 0x8B5D,
    sampler_2d = 0x8B5E,
    sampler_3d = 0x8B5F,
    sampler_cube = 0x8B60,
    sampler_1d_shadow = 0x8B61,
    sampler_2d_shadow = 0x8B62,
    delete_status = 0x8B80,
    compile_status = 0x8B81,
    link_status = 0x8B82,
    validate_status = 0x8B83,
    info_log_length = 0x8B84,
    attached_shaders = 0x8B85,
    active_uniforms = 0x8B86,
    active_uniform_max_length = 0x8B87,
    shader_source_length = 0x8B88,
    active_attributes = 0x8B89,
    active_attribute_max_length = 0x8B8A,
    fragment_shader_derivative_hint = 0x8B8B,
    shading_language_version = 0x8B8C,
    current_program = 0x8B8D,
    point_sprite_coord_origin = 0x8CA0,
    lower_left = 0x8CA1,
    upper_left = 0x8CA2,
    stencil_back_ref = 0x8CA3,
    stencil_back_value_mask = 0x8CA4,
    stencil_back_writemask = 0x8CA5,
    pixel_pack_buffer = 0x88EB,
    pixel_unpack_buffer = 0x88EC,
    pixel_pack_buffer_binding = 0x88ED,
    pixel_unpack_buffer_binding = 0x88EF,
    float_mat2x3 = 0x8B65,
    float_mat2x4 = 0x8B66,
    float_mat3x2 = 0x8B67,
    float_mat3x4 = 0x8B68,
    float_mat4x2 = 0x8B69,
    float_mat4x3 = 0x8B6A,
    srgb = 0x8C40,
    srgb8 = 0x8C41,
    srgb_alpha = 0x8C42,
    srgb8_alpha8 = 0x8C43,
    compressed_srgb = 0x8C48,
    compressed_srgb_alpha = 0x8C49,
    compare_ref_to_texture = 0x884E,
    clip_distance0 = 0x3000,
    clip_distance1 = 0x3001,
    clip_distance2 = 0x3002,
    clip_distance3 = 0x3003,
    clip_distance4 = 0x3004,
    clip_distance5 = 0x3005,
    clip_distance6 = 0x3006,
    clip_distance7 = 0x3007,
    max_clip_distances = 0xD32,
    major_version = 0x821B,
    minor_version = 0x821C,
    num_extensions = 0x821D,
    context_flags = 0x821E,
    compressed_red = 0x8225,
    compressed_rg = 0x8226,
    context_flag_forward_compatible_bit = 0x1,
    rgba32f = 0x8814,
    rgb32f = 0x8815,
    rgba16f = 0x881A,
    rgb16f = 0x881B,
    vertex_attrib_array_integer = 0x88FD,
    max_array_texture_layers = 0x88FF,
    min_program_texel_offset = 0x8904,
    max_program_texel_offset = 0x8905,
    clamp_read_color = 0x891C,
    fixed_only = 0x891D,
    max_varying_components = 0x8B4B,
    texture_1d_array = 0x8C18,
    proxy_texture_1d_array = 0x8C19,
    texture_2d_array = 0x8C1A,
    proxy_texture_2d_array = 0x8C1B,
    texture_binding_1d_array = 0x8C1C,
    texture_binding_2d_array = 0x8C1D,
    r11f_g11f_b10f = 0x8C3A,
    unsigned_int_10f_11f_11f_rev = 0x8C3B,
    rgb9_e5 = 0x8C3D,
    unsigned_int_5_9_9_9_rev = 0x8C3E,
    texture_shared_size = 0x8C3F,
    transform_feedback_varying_max_length = 0x8C76,
    transform_feedback_buffer_mode = 0x8C7F,
    max_transform_feedback_separate_components = 0x8C80,
    transform_feedback_varyings = 0x8C83,
    transform_feedback_buffer_start = 0x8C84,
    transform_feedback_buffer_size = 0x8C85,
    primitives_generated = 0x8C87,
    transform_feedback_primitives_written = 0x8C88,
    rasterizer_discard = 0x8C89,
    max_transform_feedback_interleaved_components = 0x8C8A,
    max_transform_feedback_separate_attribs = 0x8C8B,
    interleaved_attribs = 0x8C8C,
    separate_attribs = 0x8C8D,
    transform_feedback_buffer = 0x8C8E,
    transform_feedback_buffer_binding = 0x8C8F,
    rgba32ui = 0x8D70,
    rgb32ui = 0x8D71,
    rgba16ui = 0x8D76,
    rgb16ui = 0x8D77,
    rgba8ui = 0x8D7C,
    rgb8ui = 0x8D7D,
    rgba32i = 0x8D82,
    rgb32i = 0x8D83,
    rgba16i = 0x8D88,
    rgb16i = 0x8D89,
    rgba8i = 0x8D8E,
    rgb8i = 0x8D8F,
    red_integer = 0x8D94,
    green_integer = 0x8D95,
    blue_integer = 0x8D96,
    rgb_integer = 0x8D98,
    rgba_integer = 0x8D99,
    bgr_integer = 0x8D9A,
    bgra_integer = 0x8D9B,
    sampler_1d_array = 0x8DC0,
    sampler_2d_array = 0x8DC1,
    sampler_1d_array_shadow = 0x8DC3,
    sampler_2d_array_shadow = 0x8DC4,
    sampler_cube_shadow = 0x8DC5,
    unsigned_int_vec2 = 0x8DC6,
    unsigned_int_vec3 = 0x8DC7,
    unsigned_int_vec4 = 0x8DC8,
    int_sampler_1d = 0x8DC9,
    int_sampler_2d = 0x8DCA,
    int_sampler_3d = 0x8DCB,
    int_sampler_cube = 0x8DCC,
    int_sampler_1d_array = 0x8DCE,
    int_sampler_2d_array = 0x8DCF,
    unsigned_int_sampler_1d = 0x8DD1,
    unsigned_int_sampler_2d = 0x8DD2,
    unsigned_int_sampler_3d = 0x8DD3,
    unsigned_int_sampler_cube = 0x8DD4,
    unsigned_int_sampler_1d_array = 0x8DD6,
    unsigned_int_sampler_2d_array = 0x8DD7,
    query_wait = 0x8E13,
    query_no_wait = 0x8E14,
    query_by_region_wait = 0x8E15,
    query_by_region_no_wait = 0x8E16,
    buffer_access_flags = 0x911F,
    buffer_map_length = 0x9120,
    buffer_map_offset = 0x9121,
    depth_component32f = 0x8CAC,
    depth32f_stencil8 = 0x8CAD,
    float_32_unsigned_int_24_8_rev = 0x8DAD,
    invalid_framebuffer_operation = 0x506,
    framebuffer_attachment_color_encoding = 0x8210,
    framebuffer_attachment_component_type = 0x8211,
    framebuffer_attachment_red_size = 0x8212,
    framebuffer_attachment_green_size = 0x8213,
    framebuffer_attachment_blue_size = 0x8214,
    framebuffer_attachment_alpha_size = 0x8215,
    framebuffer_attachment_depth_size = 0x8216,
    framebuffer_attachment_stencil_size = 0x8217,
    framebuffer_default = 0x8218,
    framebuffer_undefined = 0x8219,
    depth_stencil_attachment = 0x821A,
    max_renderbuffer_size = 0x84E8,
    depth_stencil = 0x84F9,
    unsigned_int_24_8 = 0x84FA,
    depth24_stencil8 = 0x88F0,
    texture_stencil_size = 0x88F1,
    texture_red_type = 0x8C10,
    texture_green_type = 0x8C11,
    texture_blue_type = 0x8C12,
    texture_alpha_type = 0x8C13,
    texture_depth_type = 0x8C16,
    unsigned_normalized = 0x8C17,
    framebuffer_binding = 0x8CA6,
    draw_framebuffer_binding = 0x8CA6,
    renderbuffer_binding = 0x8CA7,
    read_framebuffer = 0x8CA8,
    draw_framebuffer = 0x8CA9,
    read_framebuffer_binding = 0x8CAA,
    renderbuffer_samples = 0x8CAB,
    framebuffer_attachment_object_type = 0x8CD0,
    framebuffer_attachment_object_name = 0x8CD1,
    framebuffer_attachment_texture_level = 0x8CD2,
    framebuffer_attachment_texture_cube_map_face = 0x8CD3,
    framebuffer_attachment_texture_layer = 0x8CD4,
    framebuffer_complete = 0x8CD5,
    framebuffer_incomplete_attachment = 0x8CD6,
    framebuffer_incomplete_missing_attachment = 0x8CD7,
    framebuffer_incomplete_draw_buffer = 0x8CDB,
    framebuffer_incomplete_read_buffer = 0x8CDC,
    framebuffer_unsupported = 0x8CDD,
    max_color_attachments = 0x8CDF,
    color_attachment0 = 0x8CE0,
    color_attachment1 = 0x8CE1,
    color_attachment2 = 0x8CE2,
    color_attachment3 = 0x8CE3,
    color_attachment4 = 0x8CE4,
    color_attachment5 = 0x8CE5,
    color_attachment6 = 0x8CE6,
    color_attachment7 = 0x8CE7,
    color_attachment8 = 0x8CE8,
    color_attachment9 = 0x8CE9,
    color_attachment10 = 0x8CEA,
    color_attachment11 = 0x8CEB,
    color_attachment12 = 0x8CEC,
    color_attachment13 = 0x8CED,
    color_attachment14 = 0x8CEE,
    color_attachment15 = 0x8CEF,
    color_attachment16 = 0x8CF0,
    color_attachment17 = 0x8CF1,
    color_attachment18 = 0x8CF2,
    color_attachment19 = 0x8CF3,
    color_attachment20 = 0x8CF4,
    color_attachment21 = 0x8CF5,
    color_attachment22 = 0x8CF6,
    color_attachment23 = 0x8CF7,
    color_attachment24 = 0x8CF8,
    color_attachment25 = 0x8CF9,
    color_attachment26 = 0x8CFA,
    color_attachment27 = 0x8CFB,
    color_attachment28 = 0x8CFC,
    color_attachment29 = 0x8CFD,
    color_attachment30 = 0x8CFE,
    color_attachment31 = 0x8CFF,
    depth_attachment = 0x8D00,
    stencil_attachment = 0x8D20,
    framebuffer = 0x8D40,
    renderbuffer = 0x8D41,
    renderbuffer_width = 0x8D42,
    renderbuffer_height = 0x8D43,
    renderbuffer_internal_format = 0x8D44,
    stencil_index1 = 0x8D46,
    stencil_index4 = 0x8D47,
    stencil_index8 = 0x8D48,
    stencil_index16 = 0x8D49,
    renderbuffer_red_size = 0x8D50,
    renderbuffer_green_size = 0x8D51,
    renderbuffer_blue_size = 0x8D52,
    renderbuffer_alpha_size = 0x8D53,
    renderbuffer_depth_size = 0x8D54,
    renderbuffer_stencil_size = 0x8D55,
    framebuffer_incomplete_multisample = 0x8D56,
    max_samples = 0x8D57,
    framebuffer_srgb = 0x8DB9,
    half_float = 0x140B,
    map_read_bit = 0x1,
    map_write_bit = 0x2,
    map_invalidate_range_bit = 0x4,
    map_invalidate_buffer_bit = 0x8,
    map_flush_explicit_bit = 0x10,
    map_unsynchronized_bit = 0x20,
    compressed_red_rgtc1 = 0x8DBB,
    compressed_signed_red_rgtc1 = 0x8DBC,
    compressed_rg_rgtc2 = 0x8DBD,
    compressed_signed_rg_rgtc2 = 0x8DBE,
    rg = 0x8227,
    rg_integer = 0x8228,
    r8 = 0x8229,
    r16 = 0x822A,
    rg8 = 0x822B,
    rg16 = 0x822C,
    r16f = 0x822D,
    r32f = 0x822E,
    rg16f = 0x822F,
    rg32f = 0x8230,
    r8i = 0x8231,
    r8ui = 0x8232,
    r16i = 0x8233,
    r16ui = 0x8234,
    r32i = 0x8235,
    r32ui = 0x8236,
    rg8i = 0x8237,
    rg8ui = 0x8238,
    rg16i = 0x8239,
    rg16ui = 0x823A,
    rg32i = 0x823B,
    rg32ui = 0x823C,
    vertex_array_binding = 0x85B5,
    sampler_2d_rect = 0x8B63,
    sampler_2d_rect_shadow = 0x8B64,
    sampler_buffer = 0x8DC2,
    int_sampler_2d_rect = 0x8DCD,
    int_sampler_buffer = 0x8DD0,
    unsigned_int_sampler_2d_rect = 0x8DD5,
    unsigned_int_sampler_buffer = 0x8DD8,
    texture_buffer = 0x8C2A,
    max_texture_buffer_size = 0x8C2B,
    texture_binding_buffer = 0x8C2C,
    texture_buffer_data_store_binding = 0x8C2D,
    texture_rectangle = 0x84F5,
    texture_binding_rectangle = 0x84F6,
    proxy_texture_rectangle = 0x84F7,
    max_rectangle_texture_size = 0x84F8,
    r8_snorm = 0x8F94,
    rg8_snorm = 0x8F95,
    rgb8_snorm = 0x8F96,
    rgba8_snorm = 0x8F97,
    r16_snorm = 0x8F98,
    rg16_snorm = 0x8F99,
    rgb16_snorm = 0x8F9A,
    rgba16_snorm = 0x8F9B,
    signed_normalized = 0x8F9C,
    primitive_restart = 0x8F9D,
    primitive_restart_index = 0x8F9E,
    copy_read_buffer = 0x8F36,
    copy_write_buffer = 0x8F37,
    uniform_buffer = 0x8A11,
    uniform_buffer_binding = 0x8A28,
    uniform_buffer_start = 0x8A29,
    uniform_buffer_size = 0x8A2A,
    max_vertex_uniform_blocks = 0x8A2B,
    max_geometry_uniform_blocks = 0x8A2C,
    max_fragment_uniform_blocks = 0x8A2D,
    max_combined_uniform_blocks = 0x8A2E,
    max_uniform_buffer_bindings = 0x8A2F,
    max_uniform_block_size = 0x8A30,
    max_combined_vertex_uniform_components = 0x8A31,
    max_combined_geometry_uniform_components = 0x8A32,
    max_combined_fragment_uniform_components = 0x8A33,
    uniform_buffer_offset_alignment = 0x8A34,
    active_uniform_block_max_name_length = 0x8A35,
    active_uniform_blocks = 0x8A36,
    uniform_type = 0x8A37,
    uniform_size = 0x8A38,
    uniform_name_length = 0x8A39,
    uniform_block_index = 0x8A3A,
    uniform_offset = 0x8A3B,
    uniform_array_stride = 0x8A3C,
    uniform_matrix_stride = 0x8A3D,
    uniform_is_row_major = 0x8A3E,
    uniform_block_binding = 0x8A3F,
    uniform_block_data_size = 0x8A40,
    uniform_block_name_length = 0x8A41,
    uniform_block_active_uniforms = 0x8A42,
    uniform_block_active_uniform_indices = 0x8A43,
    uniform_block_referenced_by_vertex_shader = 0x8A44,
    uniform_block_referenced_by_geometry_shader = 0x8A45,
    uniform_block_referenced_by_fragment_shader = 0x8A46,
    invalid_index = 0xFFFFFFFF,
    context_core_profile_bit = 0x1,
    context_compatibility_profile_bit = 0x2,
    lines_adjacency = 0xA,
    line_strip_adjacency = 0xB,
    triangles_adjacency = 0xC,
    triangle_strip_adjacency = 0xD,
    program_point_size = 0x8642,
    max_geometry_texture_image_units = 0x8C29,
    framebuffer_attachment_layered = 0x8DA7,
    framebuffer_incomplete_layer_targets = 0x8DA8,
    geometry_shader = 0x8DD9,
    geometry_vertices_out = 0x8916,
    geometry_input_type = 0x8917,
    geometry_output_type = 0x8918,
    max_geometry_uniform_components = 0x8DDF,
    max_geometry_output_vertices = 0x8DE0,
    max_geometry_total_output_components = 0x8DE1,
    max_vertex_output_components = 0x9122,
    max_geometry_input_components = 0x9123,
    max_geometry_output_components = 0x9124,
    max_fragment_input_components = 0x9125,
    context_profile_mask = 0x9126,
    depth_clamp = 0x864F,
    quads_follow_provoking_vertex_convention = 0x8E4C,
    first_vertex_convention = 0x8E4D,
    last_vertex_convention = 0x8E4E,
    provoking_vertex = 0x8E4F,
    texture_cube_map_seamless = 0x884F,
    max_server_wait_timeout = 0x9111,
    object_type = 0x9112,
    sync_condition = 0x9113,
    sync_status = 0x9114,
    sync_flags = 0x9115,
    sync_fence = 0x9116,
    sync_gpu_commands_complete = 0x9117,
    unsignaled = 0x9118,
    signaled = 0x9119,
    already_signaled = 0x911A,
    timeout_expired = 0x911B,
    condition_satisfied = 0x911C,
    wait_failed = 0x911D,
    timeout_ignored = 0x0,
    sync_flush_commands_bit = 0x1,
    sample_position = 0x8E50,
    sample_mask = 0x8E51,
    sample_mask_value = 0x8E52,
    max_sample_mask_words = 0x8E59,
    texture_2d_multisample = 0x9100,
    proxy_texture_2d_multisample = 0x9101,
    texture_2d_multisample_array = 0x9102,
    proxy_texture_2d_multisample_array = 0x9103,
    texture_binding_2d_multisample = 0x9104,
    texture_binding_2d_multisample_array = 0x9105,
    texture_samples = 0x9106,
    texture_fixed_sample_locations = 0x9107,
    sampler_2d_multisample = 0x9108,
    int_sampler_2d_multisample = 0x9109,
    unsigned_int_sampler_2d_multisample = 0x910A,
    sampler_2d_multisample_array = 0x910B,
    int_sampler_2d_multisample_array = 0x910C,
    unsigned_int_sampler_2d_multisample_array = 0x910D,
    max_color_texture_samples = 0x910E,
    max_depth_texture_samples = 0x910F,
    max_integer_samples = 0x9110,
    vertex_attrib_array_divisor = 0x88FE,
    src1_color = 0x88F9,
    one_minus_src1_color = 0x88FA,
    one_minus_src1_alpha = 0x88FB,
    max_dual_source_draw_buffers = 0x88FC,
    any_samples_passed = 0x8C2F,
    sampler_binding = 0x8919,
    rgb10_a2ui = 0x906F,
    texture_swizzle_r = 0x8E42,
    texture_swizzle_g = 0x8E43,
    texture_swizzle_b = 0x8E44,
    texture_swizzle_a = 0x8E45,
    texture_swizzle_rgba = 0x8E46,
    time_elapsed = 0x88BF,
    timestamp = 0x8E28,
    int_2_10_10_10_rev = 0x8D9F,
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
