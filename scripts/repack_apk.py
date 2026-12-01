# -*- coding: utf-8 -*-
"""在官方 APK 上打汉化补丁并重签（路径 A：保留官方原生引擎）。

用法：
    python scripts/repack_apk.py --src official/official_apk.zip \
        --gdc work/gdc --out dist/MiniLuppyaZH-1.5.apk

参数：
    --src   官方 APK（或包含 APK 的 zip）
    --gdc   GDRE 从导出 pck 里提取的编译产物目录（含 scripts/*.gdc、
            scripts/*.gd.remap、scripts/*.gd.uid、.godot/imported/*.fontdata）
    --font  字体源目录（含 ZCOOL*.ttf 与 .ttf.import），首次注入字体时需要
    --out   输出 APK 路径

做的事：
    1. 复制官方 APK 全部条目
    2. 覆盖 assets/scripts/{lang,main,launch_look,lang_text_zh}.gdc 及 .remap/.uid
    3. 注入字体的 ttf + .import + .godot/imported/*.fontdata
    4. 删除旧签名，zipalign，apksigner 重签（official/zh.keystore）
"""
import os, sys, glob, shutil, zipfile, argparse, subprocess, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SDK = os.environ.get("ANDROID_BUILD_TOOLS", r"C:\Users\Admin\android-sdk\build-tools\34.0.0")
APKSIGNER = os.path.join(SDK, "apksigner.bat")
ZIPALIGN = os.path.join(SDK, "zipalign.exe")
KEYSTORE = os.path.join(ROOT, "official", "zh.keystore")
KS_ALIAS, KS_PASS = "zh", "zh123456"

# patch_boot 必须一起替换：官方 1.5 的自动更新界面在原生 Android 上会卡死，
# 且会让官方补丁覆盖我们注入的汉化脚本
PATCH_SCRIPTS = ["lang", "main", "launch_look", "lang_text_zh", "patch_boot", "boss"]
# 只注入「官方包里没有的」新增字体，避免覆盖官方已导入的 Jua / Pretendard / ZenMaru
NEW_FONTS = ["ZCOOL"]
DROP = {"META-INF/MANIFEST.MF"}


def find_apk(src):
    if src.lower().endswith(".apk"):
        return src
    with zipfile.ZipFile(src) as z:
        for n in z.namelist():
            if n.lower().endswith(".apk"):
                tmp = os.path.join(tempfile.gettempdir(), "official_src.apk")
                with open(tmp, "wb") as f:
                    f.write(z.read(n))
                print("extracted official apk:", n, os.path.getsize(tmp))
                return tmp
    sys.exit("zip 里没有 apk：%s" % src)


def collect(gdc):
    """把要注入 APK 的文件映射成 {apk内路径: 本地路径}。"""
    m = {}
    # project.binary 里有新增资源（lang_text_zh.gd / 字体等）的 remap 表，
    # 原生导出不读单独的 .gd.remap 文件，必须一并替换
    pb = os.path.join(gdc, "project.binary")
    if os.path.exists(pb):
        m["assets/project.binary"] = pb
    for name in PATCH_SCRIPTS:
        for ext in [".gdc", ".gd.remap", ".gd.uid"]:
            p = os.path.join(gdc, "scripts", name + ext)
            if os.path.exists(p):
                m["assets/scripts/" + name + ext] = p
    for pat in ["assets/fonts/*.ttf", "assets/fonts/*.ttf.import"]:
        for p in glob.glob(os.path.join(gdc, pat)):
            if not any(k in os.path.basename(p) for k in NEW_FONTS):
                continue
            rel = os.path.relpath(p, gdc).replace("\\", "/")
            m["assets/" + rel] = p
    for p in glob.glob(os.path.join(gdc, ".godot", "imported", "*fontdata*")):
        if not any(k in os.path.basename(p) for k in NEW_FONTS):
            continue
        rel = os.path.relpath(p, gdc).replace("\\", "/")
        m["assets/" + rel] = p
    return m


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--src", required=True)
    ap.add_argument("--gdc", required=True)
    ap.add_argument("--font", default=None, help="额外字体目录（ttf + .import）")
    ap.add_argument("--out", required=True)
    a = ap.parse_args()

    src = find_apk(a.src)
    repl = collect(a.gdc)

    # 额外字体目录：补 ttf/.import（fontdata 仍需从工程 .godot/imported 取）
    # 只补新增字体（默认 ZCOOL），不要覆盖官方已导入的 Jua / Pretendard / ZenMaru
    if a.font:
        for pat in ["*.ttf", "*.ttf.import"]:
            for p in glob.glob(os.path.join(a.font, pat)):
                if not any(k in os.path.basename(p) for k in NEW_FONTS):
                    continue
                repl["assets/assets/fonts/" + os.path.basename(p)] = p

    gdcs = [k for k in repl if k.endswith(".gdc")]
    if not gdcs:
        sys.exit("gdc 目录里没有脚本，检查 --gdc")

    print("will inject %d files:" % len(repl))
    for k in sorted(repl):
        print("  +", k)

    os.makedirs(os.path.dirname(os.path.abspath(a.out)), exist_ok=True)
    tmp_unsigned = os.path.join(tempfile.gettempdir(), "zh_apk_unsigned.apk")
    tmp_aligned = os.path.join(tempfile.gettempdir(), "zh_apk_aligned.apk")

    with zipfile.ZipFile(src) as zin, zipfile.ZipFile(tmp_unsigned, "w", zipfile.ZIP_DEFLATED) as zout:
        injected = set()
        for it in zin.infolist():
            n = it.filename
            if n.upper().startswith("META-INF/") and n.upper().endswith((".SF", ".RSA", ".DSA", ".EC")):
                continue
            if n in DROP:
                continue
            if n in repl:
                data = open(repl[n], "rb").read()
                zi = zipfile.ZipInfo(n, date_time=it.date_time)
                zi.compress_type = it.compress_type
                zi.external_attr = it.external_attr
                zout.writestr(zi, data)
                injected.add(n)
                print("replaced:", n, it.file_size, "->", len(data))
            else:
                zout.writestr(it, zin.read(n))
        # 官方包里没有的新文件（如 lang_text_zh.gdc、字体）
        for n, p in repl.items():
            if n in injected:
                continue
            zi = zipfile.ZipInfo(n, date_time=(2026, 12, 4, 0, 0, 0))
            zi.compress_type = zipfile.ZIP_DEFLATED
            zout.writestr(zi, open(p, "rb").read())
            print("added:", n, os.path.getsize(p))

    def run(cmd):
        print("RUN:", " ".join(cmd))
        r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
        if r.returncode != 0:
            print(r.stdout, r.stderr)
            sys.exit("FAILED: %s" % cmd[0])

    run([ZIPALIGN, "-p", "-f", "4", tmp_unsigned, tmp_aligned])
    run([APKSIGNER, "sign", "--ks", KEYSTORE, "--ks-key-alias", KS_ALIAS,
         "--ks-pass", "pass:" + KS_PASS, "--key-pass", "pass:" + KS_PASS,
         "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
         "--out", a.out, tmp_aligned])
    print("DONE:", a.out, "%.1f MB" % (os.path.getsize(a.out) / 1048576))


if __name__ == "__main__":
    main()
