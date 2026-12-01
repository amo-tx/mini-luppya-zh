#!/usr/bin/env python3
"""optimize 支线：构建优化版 APK。

相对主线 v1.5 稳定包的改动：
  1. rank.gdc 用显式开关 ZH_BUILD_SKIP_VERSION_CHECK 跳过误报更新弹窗
     （主线用 VERSION=2099-12-31 伪造版本号，语义不清）
  2. 剔除 assets/assets/previews/ 的 27 个 ogv 商店预览视频（-12.4 MB）
     这些文件不被游戏运行时读取，只用于网页商店展示

用法：
  python scripts/build_optimized.py --baseline <主线稳定包> --gdc work/out/rank.gdc
  python scripts/build_optimized.py --all  （自动定位基线并使用 work/out/rank.gdc）

产物：dist/MiniLuppyaZH-1.5-opt.apk
"""
import argparse
import os
import subprocess
import sys
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SDK = r"C:\Users\Admin\android-sdk\build-tools\34.0.0"
ZIPALIGN = os.path.join(SDK, "zipalign.exe")
APKSIGNER = os.path.join(SDK, "apksigner.bat")
AAPT = os.path.join(SDK, "aapt.exe")
KEYSTORE = os.path.join(ROOT, "official", "zh.keystore")
KS_ALIAS, KS_PASS = "zh", "zh123456"
DROP_PREFIX = "/previews/"
OUTPUT_NAME = "MiniLuppyaZH-1.5-opt.apk"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--baseline", default=os.path.join(ROOT, "work", "baseline.apk"))
    ap.add_argument("--gdc", default=os.path.join(ROOT, "work", "out", "rank.gdc"))
    ap.add_argument("--out", default=os.path.join(ROOT, "dist", OUTPUT_NAME))
    args = ap.parse_args()

    for p in (args.baseline, args.gdc, KEYSTORE):
        if not os.path.exists(p):
            sys.exit(f"缺少输入文件: {p}")

    work = os.path.join(ROOT, "work")
    unsigned = os.path.join(work, "opt_unsigned.apk")
    aligned = os.path.join(work, "opt_aligned.apk")
    new_gdc = open(args.gdc, "rb").read()

    zi = zipfile.ZipFile(args.baseline)
    removed, total_bytes = [], 0
    with zipfile.ZipFile(unsigned, "w", zipfile.ZIP_DEFLATED) as zo:
        for item in zi.infolist():
            name = item.filename
            if DROP_PREFIX in name:
                removed.append(name)
                total_bytes += item.file_size
                continue
            data = zi.read(name)
            if name == "assets/scripts/rank.gdc":
                data = new_gdc
                print(f"替换 rank.gdc: {item.file_size} -> {len(data)} bytes")
            zo.writestr(item, data)
    zi.close()
    print(f"剔除 {len(removed)} 个预览视频, {total_bytes / 1048576:.1f} MB")

    subprocess.run([ZIPALIGN, "-p", "-f", "4", unsigned, aligned], check=True)
    subprocess.run([
        APKSIGNER, "sign",
        "--ks", KEYSTORE, "--ks-key-alias", KS_ALIAS,
        "--ks-pass", f"pass:{KS_PASS}", "--key-pass", f"pass:{KS_PASS}",
        "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
        "--out", args.out, aligned,
    ], check=True, capture_output=True)

    with zipfile.ZipFile(args.out) as z:
        bad = z.testzip()
        if bad:
            sys.exit(f"产物校验失败: {bad}")
        left = [n for n in z.namelist() if DROP_PREFIX in n]
        print(f"校验通过: {len(z.namelist())} entries, 预览视频残留 {len(left)}")
    print(f"产物: {args.out} ({os.path.getsize(args.out) / 1048576:.1f} MB)")


if __name__ == "__main__":
    main()
