# -*- coding: utf-8 -*-
"""以官网最新 Android 整包为基线，注入汉化脚本集 + 分类排序小游戏，重签。

基线：work/itch_current.apk（官网 2026-12-06 整包，22 脚本 + boot.scn）
注入：
  - 25 个汉化 .gdc（含 sort_proto/rank_bar/patch_live）
  - 新增脚本 .gd.remap（sort_proto/rank_bar/patch_live）
  - sort 场景编译产物 + remap
  - sort 预览动画（3×ogv + blur jpg + imported ctex）
  - ZCOOL 中文字体 + fontdata

用法：python scripts/build_sort_apk.py
"""
import os, sys, glob, zipfile, subprocess, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SDK = os.environ.get("ANDROID_BUILD_TOOLS", r"C:\Users\Admin\android-sdk\build-tools\34.0.0")
APKSIGNER = os.path.join(SDK, "apksigner.bat")
ZIPALIGN = os.path.join(SDK, "zipalign.exe")
KEYSTORE = os.path.join(ROOT, "official", "zh.keystore")
KS_ALIAS, KS_PASS = "zh", "zh123456"

SRC = os.path.join(ROOT, "work", "itch_current_1005.apk")  # versionCode 已对齐 1005
GDC = os.path.join(ROOT, "work", "zh_gdc")
WEBEXT = os.path.join(ROOT, "work", "live_web_extract")
FONT_SRC = os.path.join(ROOT, "dist", "MiniLuppyaZH-1.5-noupdate.apk")
OUT = os.path.join(ROOT, "dist", "MiniLuppyaZH-1.5-sort.apk")

# 官网新版新增脚本（基线没有，需新建 remap）
NEW_REMAPS = ["sort_proto", "rank_bar", "patch_live"]


def build_repl():
    repl = {}
    # 25 个汉化脚本
    for p in glob.glob(os.path.join(GDC, "*.gdc")):
        repl["assets/scripts/" + os.path.basename(p)] = p
    # 新增脚本 remap（从网页版提取）
    for s in NEW_REMAPS:
        p = os.path.join(WEBEXT, "scripts", s + ".gd.remap")
        repl["assets/scripts/" + s + ".gd.remap"] = p
    # sort 场景：编译产物 + remap
    scn = os.path.join(WEBEXT, ".godot", "exported", "133200997",
                       "export-a8d2bae6827647346b478f75eb245f1c-sort_proto.scn")
    repl["assets/.godot/exported/133200997/export-a8d2bae6827647346b478f75eb245f1c-sort_proto.scn"] = scn
    repl["assets/scenes/sort_proto.tscn.remap"] = os.path.join(WEBEXT, "scenes", "sort_proto.tscn.remap")
    # sort 预览资源（ogv + jpg + imported ctex）
    for rel in ["assets/previews/sort_1.ogv", "assets/previews/sort_2.ogv",
                "assets/previews/sort_3.ogv", "assets/previews/sort_1.jpg.import",
                "assets/previews/sort_blur.jpg.import",
                ".godot/imported/sort_1.jpg-8f73d0ef8750a2f6eebfb0fdf4c053ee.ctex",
                ".godot/imported/sort_blur.jpg-fcba52806e57bfcbc2aa9d723e02b092.ctex"]:
        p = os.path.join(WEBEXT, rel)
        repl["assets/" + rel] = p
    # ZCOOL 字体 + fontdata（从已验证汉化包提取）
    z = zipfile.ZipFile(FONT_SRC)
    for n in z.namelist():
        if "ZCOOL" in n and n.startswith(("assets/.godot/imported/", "assets/assets/fonts/")):
            tmp = os.path.join(tempfile.gettempdir(), "zhsort_" + os.path.basename(n))
            with open(tmp, "wb") as f:
                f.write(z.read(n))
            repl[n] = tmp
    z.close()
    # 完整性断言：所有源文件存在
    for k, p in repl.items():
        assert os.path.exists(p), "缺少源文件: %s (%s)" % (k, p)
    return repl


def main():
    repl = build_repl()
    print("注入 %d 文件（%d gdc）" % (len(repl), len([k for k in repl if k.endswith('.gdc')])))

    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    tmp_u = os.path.join(tempfile.gettempdir(), "zhsort_unsigned.apk")
    tmp_a = os.path.join(tempfile.gettempdir(), "zhsort_aligned.apk")

    with zipfile.ZipFile(SRC) as zin, zipfile.ZipFile(tmp_u, "w", zipfile.ZIP_DEFLATED) as zout:
        injected = set()
        for it in zin.infolist():
            n = it.filename
            if n.upper().startswith("META-INF/") and n.upper().endswith((".SF", ".RSA", ".DSA", ".EC")):
                continue
            if n in repl:
                data = open(repl[n], "rb").read()
                zi = zipfile.ZipInfo(n, date_time=it.date_time)
                zi.compress_type = it.compress_type
                zi.external_attr = it.external_attr
                zout.writestr(zi, data)
                injected.add(n)
            else:
                zout.writestr(it, zin.read(n))
        for n, p in repl.items():
            if n in injected:
                continue
            zi = zipfile.ZipInfo(n, date_time=(2026, 12, 7, 0, 0, 0))
            zi.compress_type = zipfile.ZIP_DEFLATED
            zout.writestr(zi, open(p, "rb").read())
            print("  added:", n)

    def run(cmd):
        r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
        if r.returncode != 0:
            print(r.stdout, r.stderr)
            sys.exit("FAILED: %s" % cmd[0])

    run([ZIPALIGN, "-p", "-f", "4", tmp_u, tmp_a])
    run([APKSIGNER, "sign", "--ks", KEYSTORE, "--ks-key-alias", KS_ALIAS,
         "--ks-pass", "pass:" + KS_PASS, "--key-pass", "pass:" + KS_PASS,
         "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
         "--out", OUT, tmp_a])
    print("DONE:", OUT, "%.1f MB" % (os.path.getsize(OUT) / 1048576))


if __name__ == "__main__":
    main()
