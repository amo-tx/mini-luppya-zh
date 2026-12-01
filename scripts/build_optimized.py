#!/usr/bin/env python3
"""optimize 支线：构建优化版 APK（可复现）。

相对主线 v1.5 稳定包的改动（仅这些）：
  1. main.gdc：恢复字体 fallback（JUA.set_fallbacks([BODY, ZH_FONT])），
     并把 7 个纯函数改为委托到新增 util.gd 模块（拆分第一阶段）。
  2. rank.gdc：显式开关 ZH_BUILD_SKIP_VERSION_CHECK 替代伪造版本号；
     _send() 对 /board /me /page 增加内存缓存与离线回退。
  3. 新增 scripts/util.gdc + util.gd.remap（纯函数模块）。

重要：不再剔除 previews。之前误判 ogv 只是商店展示资源，A/B 实测
剔除后主界面「抓住露帕！」中央预览框变空白（游戏运行时通过
res://assets/previews/*.ogv 加载），属于功能回归，已回退。

用法：
  python scripts/build_optimized.py            # 使用 work/ 下默认产物
  python scripts/build_optimized.py --all      # 同上

产物：dist/MiniLuppyaZH-1.5-opt-final.apk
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
KEYSTORE = os.path.join(ROOT, "official", "zh.keystore")
KS_ALIAS, KS_PASS = "zh", "zh123456"
OUTPUT_NAME = "MiniLuppyaZH-1.5-opt-final.apk"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--baseline", default=os.path.join(ROOT, "work", "baseline.apk"))
    ap.add_argument("--main", default=os.path.join(ROOT, "work", "fontprobe", "split", "main.gdc"))
    ap.add_argument("--rank", default=os.path.join(ROOT, "work", "net", "rank.gdc"))
    ap.add_argument("--util", default=os.path.join(ROOT, "work", "fontprobe", "split", "util.gdc"))
    ap.add_argument("--out", default=os.path.join(ROOT, "dist", OUTPUT_NAME))
    args = ap.parse_args()

    for p in (args.baseline, args.main, args.rank, args.util, KEYSTORE):
        if not os.path.exists(p):
            sys.exit(f"缺少输入文件: {p}")

    work = os.path.join(ROOT, "work")
    unsigned = os.path.join(work, "final_unsigned.apk")
    aligned = os.path.join(work, "final_aligned.apk")
    main_gdc = open(args.main, "rb").read()
    rank_gdc = open(args.rank, "rb").read()
    util_gdc = open(args.util, "rb").read()

    zi = zipfile.ZipFile(args.baseline)
    with zipfile.ZipFile(unsigned, "w", zipfile.ZIP_DEFLATED) as zo:
        for item in zi.infolist():
            name = item.filename  # 保留所有资源，含 previews
            data = zi.read(name)
            if name == "assets/scripts/main.gdc":
                data = main_gdc
                print(f"替换 main.gdc: {item.file_size} -> {len(data)} bytes")
            elif name == "assets/scripts/rank.gdc":
                data = rank_gdc
                print(f"替换 rank.gdc: {item.file_size} -> {len(data)} bytes")
            zo.writestr(item, data)
        zo.writestr("assets/scripts/util.gdc", util_gdc, zipfile.ZIP_DEFLATED)
        zo.writestr(
            "assets/scripts/util.gd.remap",
            b'[remap]\n\npath="res://scripts/util.gdc"\n',
            zipfile.ZIP_DEFLATED,
        )
    zi.close()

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
        names = z.namelist()
        assert "assets/scripts/util.gdc" in names
        assert "assets/scripts/util.gd.remap" in names
        previews = [n for n in names if "/previews/" in n]
        assert len(previews) == 27, f"预览资源数量异常: {len(previews)}"
        print(f"校验通过: {len(names)} entries, 预览资源完整 {len(previews)} 个")
    print(f"产物: {args.out} ({os.path.getsize(args.out) / 1048576:.1f} MB)")


if __name__ == "__main__":
    main()
