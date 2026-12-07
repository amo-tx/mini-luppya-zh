# -*- coding: utf-8 -*-
"""Godot Android sparse pack（assets/assets.sparsepck）读写与修补。

背景：官网 Android 整包使用 sparse pack —— 一份 45KB 的资源清单，记录
res:// 路径、文件大小、md5（offset 字段全为 0，实际数据由引擎按路径从 APK
读取）。引擎读取长度取自清单，因此替换脚本后若不更新清单，读到的将是被
截断的旧长度数据，表现为
  "Error decompressing GDScript tokenizer buffer"
  "Condition total_len < 8/token_len ... ERR_INVALID_DATA"

本模块提供：解析 → 按 APK 条目更新大小/md5 → 新增条目 → 重新序列化。
"""
import struct
import hashlib

HEADER_LEN = 108  # magic4 + pack_ver4 + engine12 + flags4 + base8 + reserved64 + count4 + dir_off4(q)


def parse(data):
    """返回 (prefix_bytes, [(path, offset, size, md5, flags)])"""
    assert data[:4] == b"GDPC", "不是 Godot pack"
    count, = struct.unpack_from("<I", data, 104)
    off = HEADER_LEN
    entries = []
    for _ in range(count):
        plen, = struct.unpack_from("<I", data, off)
        off += 4
        path = data[off:off + plen].rstrip(b"\x00").decode("utf-8")
        off += plen
        foff, size = struct.unpack_from("<QQ", data, off)
        off += 16
        md5 = data[off:off + 16]
        off += 16
        flags, = struct.unpack_from("<I", data, off)
        off += 4
        entries.append([path, foff, size, md5, flags])
    return data[:HEADER_LEN], entries


def serialize(prefix, entries):
    out = bytearray(prefix)
    struct.pack_into("<I", out, 104, len(entries))
    struct.pack_into("<Q", out, 100, 0)  # dir_offset 不使用
    for path, foff, size, md5, flags in entries:
        raw = path.encode("utf-8")
        pad = (4 - len(raw) % 4) % 4
        out += struct.pack("<I", len(raw) + pad)
        out += raw + b"\x00" * pad
        out += struct.pack("<QQ", 0, size)
        out += md5[:16].ljust(16, b"\x00")
        out += struct.pack("<I", flags)
    return bytes(out)


def patch(sparse_bytes, updates):
    """updates: {sparse_path: bytes_of_file}；存在则更新大小/md5，不存在则新增。"""
    prefix, entries = parse(sparse_bytes)
    index = {e[0]: e for e in entries}
    added = 0
    for path, content in updates.items():
        md5 = hashlib.md5(content).digest()
        if path in index:
            e = index[path]
            e[2] = len(content)
            e[3] = md5
        else:
            entries.append([path, 0, len(content), md5, 0])
            index[path] = entries[-1]
            added += 1
    entries.sort(key=lambda e: e[0])
    return serialize(prefix, entries), added


def apk_to_sparse_path(apk_entry):
    """assets/scripts/main.gdc -> scripts/main.gdc"""
    return apk_entry[len("assets/"):] if apk_entry.startswith("assets/") else apk_entry
