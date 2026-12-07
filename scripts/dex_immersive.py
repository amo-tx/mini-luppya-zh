#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""定位 / 修补 Godot 引擎 Android 端的沉浸模式方法。

org.godotengine.godot.Godot.enableImmersiveMode(ZZ)V 里有一段
    if-eqz v5, +N     ; v5 = useImmersive
    ... hide(systemBars) ...
改成 goto +N（无条件跳到 show 分支），系统状态栏就永不被隐藏。

用法:
    python dex_immersive.py <classes.dex>            # 只打印反汇编
    python dex_immersive.py <classes.dex> --patch    # 原地补丁（自动修 header）
"""
import argparse
import hashlib
import struct
import sys
import zlib

TARGET_CLASS = "Lorg/godotengine/godot/Godot;"
TARGET_NAME = "enableImmersiveMode"

# 常用 opcode 名称（只覆盖排查需要的）
OPS = {
    0x0E: "return-void", 0x0F: "return", 0x10: "return-wide", 0x11: "return-object",
    0x12: "const/4", 0x13: "const/16", 0x14: "const", 0x15: "const/high16",
    0x1A: "const-string", 0x1B: "const-string/jumbo",
    0x22: "new-instance", 0x23: "new-array", 0x24: "filled-new-array",
    0x28: "goto", 0x29: "goto/16", 0x2A: "goto/32",
    0x32: "if-eq", 0x33: "if-ne", 0x34: "if-lt", 0x35: "if-ge",
    0x36: "if-gt", 0x37: "if-le", 0x38: "if-eqz", 0x39: "if-nez",
    0x3A: "if-ltz", 0x3B: "if-gez", 0x3C: "if-gtz", 0x3D: "if-lez",
    0x52: "iget", 0x53: "iget-wide", 0x54: "iget-object", 0x55: "iget-boolean",
    0x59: "iput", 0x5A: "iput-wide", 0x5B: "iput-object", 0x5C: "iput-boolean",
    0x60: "sget", 0x62: "sget-object", 0x66: "sput", 0x67: "sput-wide",
    0x69: "sput-object", 0x6A: "sput-boolean",
    0x6E: "invoke-virtual", 0x6F: "invoke-super", 0x70: "invoke-direct",
    0x71: "invoke-static", 0x72: "invoke-interface",
    0x74: "invoke-virtual/range", 0x75: "invoke-super/range",
    0x76: "invoke-direct/range", 0x77: "invoke-static/range", 0x78: "invoke-interface/range",
}
SIZES = {}
for _op in OPS:
    SIZES[_op] = 3 if _op in (0x13, 0x1A, 0x22, 0x23, 0x52, 0x53, 0x54, 0x55,
                              0x59, 0x5A, 0x5B, 0x5C, 0x60, 0x62, 0x66, 0x67,
                              0x69, 0x6A, 0x6E, 0x6F, 0x70, 0x71, 0x72) else (
        2 if _op in (0x0F, 0x10, 0x11, 0x12, 0x29, 0x32, 0x33, 0x34, 0x35,
                     0x36, 0x37, 0x38, 0x39, 0x3A, 0x3B, 0x3C, 0x3D) else 1)
SIZES[0x14] = 3
SIZES[0x15] = 2
SIZES[0x2A] = 2
SIZES[0x1B] = 3
for _op in (0x74, 0x75, 0x76, 0x77, 0x78):
    SIZES[_op] = 3


def u16(b, o):
    return struct.unpack_from("<H", b, o)[0]


def u32(b, o):
    return struct.unpack_from("<I", b, o)[0]


class Dex:
    def __init__(self, data):
        self.d = data
        self.string_ids_size = u32(data, 56)
        self.string_ids_off = u32(data, 60)
        self.type_ids_size = u32(data, 64)
        self.type_ids_off = u32(data, 68)
        self.method_ids_size = u32(data, 88)
        self.method_ids_off = u32(data, 92)
        self.class_defs_size = u32(data, 96)
        self.class_defs_off = u32(data, 100)

    def string(self, idx):
        off = u32(self.d, self.string_ids_off + idx * 4)
        end = self.d.index(b"\x00", off)
        # 跳过 uleb128 长度
        p = off
        while self.d[p] & 0x80:
            p += 1
        p += 1
        return self.d[p:end].decode("utf-8", "replace")

    def type_name(self, idx):
        return self.string(u32(self.d, self.type_ids_off + idx * 4))

    def method(self, idx):
        off = self.method_ids_off + idx * 8
        cls_idx = u16(self.d, off)
        proto_idx = u16(self.d, off + 2)
        name_idx = u32(self.d, off + 4)
        # proto 参数
        proto_off = u32(self.d, 76) + proto_idx * 12
        params_off = u32(self.d, proto_off + 8)
        params = []
        if params_off:
            n = u32(self.d, params_off)
            for i in range(n):
                params.append(self.type_name(u16(self.d, params_off + 4 + i * 2)))
        return self.type_name(cls_idx), self.string(name_idx), "(" + "".join(params) + ")"

    def classes(self):
        for i in range(self.class_defs_size):
            off = self.class_defs_off + i * 32
            cls_idx = u32(self.d, off)
            class_data_off = u32(self.d, off + 24)
            yield self.type_name(cls_idx), class_data_off


def read_uleb(b, p):
    result = 0
    shift = 0
    while True:
        byte = b[p]
        p += 1
        result |= (byte & 0x7F) << shift
        if not byte & 0x80:
            return result, p
        shift += 7


def read_sleb(b, p):
    result = 0
    shift = 0
    byte = b[p]
    p += 1
    result = byte & 0x7F
    while byte & 0x80:
        byte = b[p]
        p += 1
        result |= (byte & 0x7F) << shift
        shift += 7
    if byte & 0x40:
        result -= 1 << shift
    return result, p


def class_methods(dex, class_data_off):
    """yield (method_idx, code_off)"""
    b = dex.d
    p = class_data_off
    sf, p = read_uleb(b, p)
    inf, p = read_uleb(b, p)
    dm, p = read_uleb(b, p)
    vm, p = read_uleb(b, p)
    for _ in range(sf):
        _, p = read_uleb(b, p)
        _, p = read_uleb(b, p)
    for _ in range(inf):
        _, p = read_uleb(b, p)
        _, p = read_uleb(b, p)
    out = []
    for _kind in (0, 1):
        midx = 0
        count = dm if _kind == 0 else vm
        for _ in range(count):
            diff, p = read_uleb(b, p)
            midx += diff
            _, p = read_uleb(b, p)
            code_off, p = read_uleb(b, p)
            out.append((midx, code_off))
    return out


def disasm(dex, code_off, limit=80):
    b = dex.d
    regs = u16(b, code_off)
    ins = u16(b, code_off + 2)
    outs = u16(b, code_off + 4)
    tries = u16(b, code_off + 6)
    insns_size = u32(b, code_off + 12)
    base = code_off + 16
    print(f"  registers={regs} ins={ins} outs={outs} tries={tries} insns={insns_size}")
    idx = 0
    while idx < insns_size and idx < limit:
        w = u16(b, base + idx * 2)
        op = w & 0xFF
        name = OPS.get(op, f"op_{op:02x}")
        words = SIZES.get(op, 1)
        raw = " ".join(f"{u16(b, base + (idx + k) * 2):04x}" for k in range(words))
        extra = ""
        if op in (0x38, 0x39, 0x3A, 0x3B, 0x3C, 0x3D):
            a = (w >> 8) & 0xFF
            off = struct.unpack_from("<h", b, base + (idx + 1) * 2)[0]
            extra = f"v{a}, +{off:#x} -> @{idx + off}"
        elif 0x32 <= op <= 0x37:
            a = (w >> 8) & 0xFF
            bb = u16(b, base + (idx + 1) * 2)
            off = struct.unpack_from("<h", b, base + (idx + 1) * 2)[0]
            extra = f"v{a}, v{bb}, {off}"
        elif op == 0x28:
            off = struct.unpack_from("<b", b, base + idx * 2 + 1)[0]
            extra = f"{off} -> @{idx + off}"
        elif op in (0x29, 0x2A):
            off = struct.unpack_from("<h" if op == 0x29 else "<i", b, base + (idx + 1) * 2)[0]
            extra = f"{off} -> @{idx + off}"
        elif op in (0x6E, 0x6F, 0x70, 0x71, 0x72, 0x74, 0x75, 0x76, 0x77, 0x78):
            midx = u16(b, base + (idx + 1) * 2)
            cls, mname, sig = dex.method(midx)
            extra = f"{cls}.{mname}{sig}"
        elif op == 0x1A:
            sidx = u16(b, base + (idx + 1) * 2)
            extra = repr(dex.string(sidx))
        print(f"  {idx:4d} @{base + idx * 2:#x}: {name:22s} {raw}  {extra}")
        idx += words


def find(dex):
    for cls, cdo in dex.classes():
        if cls != TARGET_CLASS or cdo == 0:
            continue
        for midx, code_off in class_methods(dex, cdo):
            c, n, s = dex.method(midx)
            if n == TARGET_NAME:
                yield code_off, s


def _calls_hide(dex, base, start, end):
    """区间 [start,end) 内是否调用了 WindowInsetsControllerCompat.hide(...)"""
    idx = start
    while idx < end:
        w = u16(dex.d, base + idx * 2)
        op = w & 0xFF
        size = SIZES.get(op, 1)
        if op in (0x6E, 0x6F, 0x70, 0x71, 0x72, 0x74, 0x75, 0x76, 0x77, 0x78):
            midx = u16(dex.d, base + (idx + 1) * 2)
            cls, mname, _sig = dex.method(midx)
            if mname.startswith("hide") and "WindowInsetsController" in cls:
                return True
        idx += size
    return False


def patch(dex_bytes, code_off):
    """把 if-eqz vX, +imm 改成 goto +imm（后者 4 字节编码为 28 imm8 00 00）。"""
    b = bytearray(dex_bytes)
    base = code_off + 16
    insns_size = u32(b, code_off + 12)
    dex = Dex(bytes(b))
    hits = []
    idx = 0
    while idx < insns_size:
        w = u16(b, base + idx * 2)
        op = w & 0xFF
        if op == 0x38:
            off = struct.unpack_from("<h", b, base + (idx + 1) * 2)[0]
            if 0 < off <= 64 and _calls_hide(dex, base, idx + 2, min(idx + off, insns_size)):
                hits.append((idx, off))
        idx += SIZES.get(op, 1)
    print("if-eqz 候选（跃过 hide 分支）:", [(i, hex(o), hex(base + i * 2)) for i, o in hits])
    if len(hits) != 1:
        print("候选不唯一或有歧义，未修改。")
        return None, hits
    i, off = hits[0]
    pos = base + i * 2
    old = bytes(b[pos:pos + 4])
    new = bytes([0x28, off & 0xFF]) + (b"\x00\x00" if off <= 0x7F else b"")
    if off > 0x7F:
        print("偏移超出 goto(8bit)，需用 goto/16，暂不处理")
        return None, hits
    b[pos:pos + 4] = new
    sig = hashlib.sha1(bytes(b[32:])).digest()
    b[12:32] = sig
    struct.pack_into("<I", b, 8, zlib.adler32(bytes(b[12:])) & 0xFFFFFFFF)
    print(f"patched {old.hex()} -> {new.hex()} @ {hex(pos)}")
    return b, hits


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("dex")
    ap.add_argument("--patch", action="store_true")
    ap.add_argument("--out")
    a = ap.parse_args()
    data = open(a.dex, "rb").read()
    dex = Dex(data)
    print("dex size", len(data), "strings", dex.string_ids_size)
    found = list(find(dex))
    if not found:
        print("未找到目标方法")
        sys.exit(1)
    for code_off, sig in found:
        print(f"{TARGET_NAME}{sig} code_off={hex(code_off)}")
        disasm(dex, code_off, limit=120)
        if a.patch:
            patched, hits = patch(data, code_off)
            if patched:
                out = a.out or a.dex
                open(out, "wb").write(patched)
                print("wrote", out)
                return


if __name__ == "__main__":
    main()
