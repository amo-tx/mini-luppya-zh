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
import os, sys, glob, zipfile, subprocess, tempfile, re

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from sparsepck import patch as patch_sparse, apk_to_sparse_path
from dex_immersive import Dex, find as find_immersive, patch as patch_immersive

# sort 小游戏专用贴图（相对 res://assets 的路径，无扩展名）
SORT_EXTRA_ASSETS = [
    "sprites/look_bonk", "sprites/look_bowl", "sprites/look_burger",
    "sprites/look_cabbage", "sprites/look_persimmon", "sprites/look_spin",
    "sprites/look_toast",
]

# 汉化后的贴图（含韩文字的精灵图，已烤入中文），ctex 文件名由 Godot 按源路径 md5 生成
ZH_TEXTURES = [
    "friend_bomber.png-e23938e775bdbb1614ef457c69f97d59.ctex",
    "friend_hamster.png-35607f03405deb8724b3f50d1b19fdb6.ctex",
    "friend_scarecrow.png-9bfa3b3e31021cf0a5c276d5079f7578.ctex",
]

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SDK = os.environ.get("ANDROID_BUILD_TOOLS", r"C:\Users\Admin\android-sdk\build-tools\34.0.0")
APKSIGNER = os.path.join(SDK, "apksigner.bat")
ZIPALIGN = os.path.join(SDK, "zipalign.exe")
KEYSTORE = os.path.join(ROOT, "official", "zh.keystore")
KS_ALIAS, KS_PASS = "zh", "zh123456"

SRC = os.environ.get("LUPPYA_SRC", os.path.join(ROOT, "work", "itch_base_2000.apk"))  # versionCode 已对齐 1005
# 默认用 Godot 4.7.2 原生导出的二进制令牌（与官网引擎 ed1daf0bf 完全匹配）；
# GDRE 编译产物（work/zh_gdc）字节码版本回退到 4.5，会被 4.7.2 引擎拒绝加载。
GDC = os.environ.get("LUPPYA_GDC_DIR", os.path.join(ROOT, "work", "exp472b", "scripts"))
WEBEXT = os.path.join(ROOT, "work", "live_web_extract")
FONT_SRC = os.path.join(ROOT, "dist", "MiniLuppyaZH-1.5-noupdate.apk")
OUT = os.path.join(ROOT, "dist", os.environ.get("LUPPYA_APK_NAME", "MiniLuppyaZH-1.5-sort.apk"))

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
    # sort 小游戏依赖的贴图（官网 Android 包没有，只在网页整包里）
    for rel in SORT_EXTRA_ASSETS:
        imp = os.path.join(WEBEXT, "assets", rel + ".png.import")
        if not os.path.exists(imp):
            continue
        repl["assets/assets/" + rel + ".png.import"] = imp
        text = open(imp, encoding="utf-8").read()
        for dest in re.findall(r'res://(\.godot/imported/[^"]+\.ctex)', text):
            ctex = os.path.join(WEBEXT, dest)
            if os.path.exists(ctex):
                repl["assets/" + dest] = ctex
    # 汉化贴图（韩文烤字的精灵图 → 中文）
    imp_dir = os.path.join(ROOT, "zh", "project", ".godot", "imported")
    for ct in ZH_TEXTURES:
        p = os.path.join(imp_dir, ct)
        repl["assets/.godot/imported/" + ct] = p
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


def patch_classes_dex(z):
    """把 Godot.enableImmersiveMode 里隐藏系统栏的分支改成 goto，
    让状态栏（时间/电量/信号）始终可见，不被游戏全屏遮挡。"""
    data = z.read("classes.dex")
    dex = Dex(data)
    found = list(find_immersive(dex))
    assert found, "dex 里找不到 enableImmersiveMode"
    for code_off, _sig in found:
        patched, hits = patch_immersive(data, code_off)
        if patched:
            print("status bar patch: code_off=%#x hits=%s" % (code_off, hits))
            return patched
    raise SystemExit("状态栏补丁失败：if-eqz 候选不唯一")


def main():
    repl = build_repl()
    print("注入 %d 文件（%d gdc）" % (len(repl), len([k for k in repl if k.endswith('.gdc')])))

    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    tmp_u = os.path.join(tempfile.gettempdir(), "zhsort_unsigned.apk")
    tmp_a = os.path.join(tempfile.gettempdir(), "zhsort_aligned.apk")

    # 先算好修补后的 sparsepck 清单：引擎按清单里的大小读取数据，
    # 不更新清单会导致读到的脚本被截断（tokenizer 解压/长度错误 → 启动崩溃）
    with zipfile.ZipFile(SRC) as _z:
        sparse_src = _z.read("assets/assets.sparsepck")
        dex_patched = patch_classes_dex(_z)
    updates = {}
    for n, p in repl.items():
        with open(p, "rb") as f:
            updates[apk_to_sparse_path(n)] = f.read()
    new_sparse, added = patch_sparse(sparse_src, updates)
    print("sparsepck 更新 %d 条（新增 %d 条）" % (len(updates), added))

    with zipfile.ZipFile(SRC) as zin, zipfile.ZipFile(tmp_u, "w", zipfile.ZIP_DEFLATED) as zout:
        injected = set()
        for it in zin.infolist():
            n = it.filename
            if n.upper().startswith("META-INF/") and n.upper().endswith((".SF", ".RSA", ".DSA", ".EC")):
                continue
            if n == "assets/assets.sparsepck":
                zi = zipfile.ZipInfo(n, date_time=it.date_time)
                zi.compress_type = zipfile.ZIP_DEFLATED
                zout.writestr(zi, new_sparse)
                continue
            if n == "classes.dex":
                zi = zipfile.ZipInfo(n, date_time=it.date_time)
                zi.compress_type = it.compress_type
                zi.external_attr = it.external_attr
                zout.writestr(zi, dex_patched)
                injected.add(n)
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
