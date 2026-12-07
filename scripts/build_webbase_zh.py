# -*- coding: utf-8 -*-
"""以官网最新整包（itch.io Complete!! 版）为基线重新汉化。

官网新包：work/itch_current.apk（22 脚本 + boot.scn 自动更新入口 + boss/look_faces/lang_text_zh）
汉化改动：22 个 GDC 全部替换为 zh/project/scripts 编译产物（含 zh 语言注册、字体 fallback、
          VERSION 屏蔽、礼物补全、热更新跳过）；注入 ZCOOL 字体与 fontdata。
保留：官网 boot.scn / project.binary / 全部资源与脚本 remap（路径一一对应）。

用法：
    python scripts/build_webbase_zh.py --src work/itch_current.apk \
        --gdc work/gdc_webnew --font-src dist/MiniLuppyaZH-1.5-noupdate.apk \
        --out dist/MiniLuppyaZH-1.5-webbase.apk
"""
import os, sys, glob, zipfile, argparse, subprocess, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SDK = os.environ.get("ANDROID_BUILD_TOOLS", r"C:\Users\Admin\android-sdk\build-tools\34.0.0")
APKSIGNER = os.path.join(SDK, "apksigner.bat")
ZIPALIGN = os.path.join(SDK, "zipalign.exe")
KEYSTORE = os.path.join(ROOT, "official", "zh.keystore")
KS_ALIAS, KS_PASS = "zh", "zh123456"
DROP = {"META-INF/MANIFEST.MF"}


def collect(gdc, font_src):
    m = {}
    sd = os.path.join(gdc, "scripts")
    gdcs = sorted(glob.glob(os.path.join(sd, "*.gdc")))
    for p in gdcs:
        m["assets/scripts/" + os.path.basename(p)] = p
    # 从旧汉化包提取 ZCOOL 字体与 fontdata（已验证可用）
    z = zipfile.ZipFile(font_src)
    for n in z.namelist():
        if "ZCOOL" in n and n.startswith(("assets/.godot/imported/", "assets/assets/fonts/")):
            tmp = os.path.join(tempfile.gettempdir(), "zh_font_" + os.path.basename(n))
            with open(tmp, "wb") as f:
                f.write(z.read(n))
            m[n] = tmp
    z.close()
    return m, len(gdcs)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--src", required=True)
    ap.add_argument("--gdc", required=True)
    ap.add_argument("--font-src", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--no-sparse", action="store_true", help="删除 assets/assets.sparsepck")
    a = ap.parse_args()

    repl, ngdc = collect(a.gdc, a.font_src)
    print("inject %d files (%d gdc):" % (len(repl), ngdc))
    for k in sorted(repl):
        print("  +", k)

    os.makedirs(os.path.dirname(os.path.abspath(a.out)), exist_ok=True)
    tmp_unsigned = os.path.join(tempfile.gettempdir(), "zh_webbase_unsigned.apk")
    tmp_aligned = os.path.join(tempfile.gettempdir(), "zh_webbase_aligned.apk")

    with zipfile.ZipFile(a.src) as zin, zipfile.ZipFile(tmp_unsigned, "w", zipfile.ZIP_DEFLATED) as zout:
        injected = set()
        for it in zin.infolist():
            n = it.filename
            if n.upper().startswith("META-INF/") and n.upper().endswith((".SF", ".RSA", ".DSA", ".EC")):
                continue
            if n in DROP:
                continue
            if a.no_sparse and n == "assets/assets.sparsepck":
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

    run([ZIPALIGN, "-p", "-f", "4", tmp_unsigned, tmp_aligned])
    run([APKSIGNER, "sign", "--ks", KEYSTORE, "--ks-key-alias", KS_ALIAS,
         "--ks-pass", "pass:" + KS_PASS, "--key-pass", "pass:" + KS_PASS,
         "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
         "--out", a.out, tmp_aligned])
    print("DONE:", a.out, "%.1f MB" % (os.path.getsize(a.out) / 1048576))


if __name__ == "__main__":
    main()
