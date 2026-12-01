# -*- coding: utf-8 -*-
"""在官方 APK 上注入「完整脚本集」并重签。

与 repack_apk.py 的区别：把 gdc 目录里所有 .gdc/.gd.remap/.gd.uid 全部注入，
而不是只替换 PATCH_SCRIPTS 白名单里的 6 个脚本。这样能保证脚本集内部版本一致，
避免「1.1.2 的 main.gd + 1.5 的 rank.gd」这种混搭导致的启动失败。

用法：
    python scripts/repack_full.py --src <base.apk> --gdc <dir> --out <out.apk>
    python scripts/repack_full.py --src work/patch/official15_v15.apk \
        --gdc work/gdc_stable2 --out dist/full_112.apk
"""
import os, sys, glob, shutil, zipfile, argparse, subprocess, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SDK = os.environ.get("ANDROID_BUILD_TOOLS", r"C:\Users\Admin\android-sdk\build-tools\34.0.0")
APKSIGNER = os.path.join(SDK, "apksigner.bat")
ZIPALIGN = os.path.join(SDK, "zipalign.exe")
KEYSTORE = os.path.join(ROOT, "official", "zh.keystore")
KS_ALIAS, KS_PASS = "zh", "zh123456"
NEW_FONTS = ["ZCOOL"]
DROP = {"META-INF/MANIFEST.MF"}


def collect(gdc):
    m = {}
    # 完整脚本集：gdc/scripts/ 下所有 .gdc/.gd.remap/.gd.uid
    sd = os.path.join(gdc, "scripts")
    for p in glob.glob(os.path.join(sd, "*.gdc")) + \
             glob.glob(os.path.join(sd, "*.gd.remap")) + \
             glob.glob(os.path.join(sd, "*.gd.uid")):
        m["assets/scripts/" + os.path.basename(p)] = p
    # 新增字体（只注入官方没有的）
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
    ap.add_argument("--out", required=True)
    ap.add_argument("--no-sparse", action="store_true", help="删除 assets/assets.sparsepck")
    a = ap.parse_args()

    repl = collect(a.gdc)
    gdcs = [k for k in repl if k.endswith(".gdc")]
    if not gdcs:
        sys.exit("gdc 目录里没有脚本：%s" % a.gdc)
    print("inject %d files (%d gdc):" % (len(repl), len(gdcs)))
    for k in sorted(repl):
        print("  +", k)

    os.makedirs(os.path.dirname(os.path.abspath(a.out)), exist_ok=True)
    tmp_unsigned = os.path.join(tempfile.gettempdir(), "zh_full_unsigned.apk")
    tmp_aligned = os.path.join(tempfile.gettempdir(), "zh_full_aligned.apk")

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
                print("  replaced:", n, it.file_size, "->", len(data))
            else:
                zout.writestr(it, zin.read(n))
        for n, p in repl.items():
            if n in injected:
                continue
            zi = zipfile.ZipInfo(n, date_time=(2026, 12, 4, 0, 0, 0))
            zi.compress_type = zipfile.ZIP_DEFLATED
            zout.writestr(zi, open(p, "rb").read())
            print("  added:", n, os.path.getsize(p))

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
