# -*- coding: utf-8 -*-
"""就地修改官方 APK 的 binary AndroidManifest：versionCode / versionName。

用途：路径 A（在官方 APK 上注入汉化脚本）时，官方清单里的 versionName 往往是旧值
（例如官方 1.5 包里写的还是 1.1），需要在**重签之前**改成与发布版本一致的号，
否则手机「应用信息」里显示的版本对不上 Release。

binary XML 里 versionName 是字符串池中的一条，长度必须保持不变（同长度替换，
避免改动 string pool 偏移表）；versionCode 是 INT 属性，可任意改。

用法：
    python scripts/patch_manifest_version.py --src official/x.apk \
        --out work/patch/x.apk --code 1005 --name 1.5
"""
import argparse, os, struct, sys, zipfile

AXML = "AndroidManifest.xml"
RES_STRING_POOL = 0x0001
RES_XML_START_ELEMENT = 0x0102
ATTR_VERSION_CODE = 0x0101021B
ATTR_VERSION_NAME = 0x0101021C
UTF8_FLAG = 0x100


def read_string_pool(buf, off):
    """返回 (strings_start, [(offset, byte_len, char_len, utf8)])"""
    typ, hsize, size = struct.unpack_from("<HHI", buf, off)
    if typ != RES_STRING_POOL:
        raise ValueError("not a string pool")
    count, style_count, flags, strings_start, styles_start = struct.unpack_from("<IIIII", buf, off + 8)
    utf8 = bool(flags & UTF8_FLAG)
    offs = list(struct.unpack_from("<%dI" % count, buf, off + hsize))
    return off + strings_start, offs, utf8


def str_at(buf, strings_start, offset, utf8):
    p = strings_start + offset
    if utf8:
        # u16 长度（utf8 变长），u8 长度，数据
        l = buf[p]
        if l & 0x80:
            l = ((l & 0x7F) << 8) | buf[p + 1]
            p += 2
        else:
            p += 1
        p += 1  # 跳过 utf8 字节长度
        return p, l
    l = struct.unpack_from("<H", buf, p)[0]
    return p + 2, l * 2


def patch(src, out, code=None, name=None):
    with zipfile.ZipFile(src) as z:
        infos = z.infolist()
        data = {i.filename: z.read(i.filename) for i in infos}

    man = bytearray(data[AXML])
    typ, hsize, total = struct.unpack_from("<HHI", man, 0)
    if typ != 0x0003:
        sys.exit("不是 binary XML")

    # 1) 找 string pool
    off = hsize
    pool = None
    while off < total:
        ctyp, chsize, csize = struct.unpack_from("<HHI", man, off)
        if ctyp == RES_STRING_POOL:
            pool = (off, read_string_pool(man, off))
            break
        off += csize
    if not pool:
        sys.exit("找不到 string pool")
    pool_off, (strings_start, offs, utf8) = pool

    def s(i):
        p, l = str_at(man, strings_start, offs[i], utf8)
        return man[p:p + l].decode("utf-8" if utf8 else "utf-16le", "replace"), p, l

    # 2) 扫 start element，定位 manifest 的 versionCode / versionName 属性
    off = hsize
    targets = {}
    while off < total:
        ctyp, chsize, csize = struct.unpack_from("<HHI", man, off)
        if ctyp == RES_XML_START_ELEMENT:
            body = off + chsize
            ns, nm = struct.unpack_from("<II", man, body)
            attr_start, attr_size, attr_count = struct.unpack_from("<HHH", man, body + 8)
            elname, _, _ = s(nm)
            for k in range(attr_count):
                a = body + attr_start + k * attr_size
                ns_i, name_i, raw_i = struct.unpack_from("<III", man, a)
                dsize, res0, dtype, dval = struct.unpack_from("<HBBI", man, a + 12)
                aname, _, _ = s(name_i)
                if elname == "manifest" and aname in ("versionCode", "versionName"):
                    targets[aname] = (a, raw_i, dtype, dval)
        off += csize

    if not targets:
        sys.exit("manifest 里没有 versionCode/versionName")

    # 3) versionCode：直接写 INT
    if code is not None and "versionCode" in targets:
        a, raw_i, dtype, dval = targets["versionCode"]
        struct.pack_into("<I", man, a + 16, int(code))
        print("versionCode: %d -> %d" % (dval, int(code)))

    # 4) versionName：同长度替换字符串
    if name is not None and "versionName" in targets:
        a, raw_i, dtype, dval = targets["versionName"]
        idx = raw_i if raw_i != 0xFFFFFFFF else dval
        old, p, l = s(idx)
        if len(name) != len(old):
            sys.exit("versionName 长度必须一致（%r -> %r），否则会破坏 string pool" % (old, name))
        man[p:p + l] = name.encode("utf-8" if utf8 else "utf-16le")
        print("versionName: %r -> %r" % (old, name))

    data[AXML] = bytes(man)

    os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
    with zipfile.ZipFile(out, "w") as zout:
        for i in infos:
            zi = zipfile.ZipInfo(i.filename, date_time=i.date_time)
            zi.compress_type = i.compress_type
            zi.external_attr = i.external_attr
            zout.writestr(zi, data[i.filename])
    print("wrote:", out, os.path.getsize(out))


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--src", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--code", type=int, default=None)
    ap.add_argument("--name", default=None)
    a = ap.parse_args()
    patch(a.src, a.out, a.code, a.name)
