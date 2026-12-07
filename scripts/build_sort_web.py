# -*- coding: utf-8 -*-
"""以官网最新网页整包为基线，用 GDRE pck-patch 注入汉化脚本+字体，产出 zh/web/index.pck。

基线：work/live_web_index.pck（官网 12-06，含 sort 场景/预览，25 脚本，无中文入口）
注入：
  - 25 个汉化 .gdc（覆盖官网脚本）
  - ZCOOL 字体 .import + fontdata（中文显示）
保留：官网全部资源、sort 场景、预览动画、project.binary

用法：python scripts/build_sort_web.py
"""
import os, glob, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GDRE = os.path.join(ROOT, "tools", "gdre", "gdre_tools.exe")
SRC = os.path.join(ROOT, "work", "live_web_index.pck")
OUT = os.path.join(ROOT, "work", "index_sort.pck")
GDC = os.environ.get("LUPPYA_GDC_DIR", os.path.join(ROOT, "work", "exp472b", "scripts"))
FONT = os.path.join(ROOT, "work", "zh_fonts")

# 汉化精灵图（顶部韩文「와작와작」已重制为中文「啊呜啊呜」）
TEX = os.path.join(ROOT, "work", "webtex", ".godot", "imported")
ZH_TEXTURES = [
    "friend_bomber.png-e23938e775bdbb1614ef457c69f97d59.ctex",
    "friend_hamster.png-35607f03405deb8724b3f50d1b19fdb6.ctex",
    "friend_scarecrow.png-9bfa3b3e31021cf0a5c276d5079f7578.ctex",
]


def main():
    cmd = [GDRE, "--headless", "--pck-patch=" + SRC, "--output=" + OUT,
           "--pck-version=2", "--pck-engine-version=4.7.2"]

    # 25 个汉化脚本
    for p in sorted(glob.glob(os.path.join(GDC, "*.gdc"))):
        name = os.path.basename(p)
        cmd.append("--patch-file=%s=res://scripts/%s" % (p, name))

    # ZCOOL 字体
    cmd.append("--patch-file=%s=res://assets/fonts/ZCOOLKuaiLe-Regular.ttf.import" %
               os.path.join(FONT, "assets", "fonts", "ZCOOLKuaiLe-Regular.ttf.import"))
    cmd.append("--patch-file=%s=res://.godot/imported/ZCOOLKuaiLe-Regular.ttf-514cd62e906f01188e726a933201eba0.fontdata" %
               os.path.join(FONT, ".godot", "imported",
                            "ZCOOLKuaiLe-Regular.ttf-514cd62e906f01188e726a933201eba0.fontdata"))

    # 汉化精灵图
    for ct in ZH_TEXTURES:
        cmd.append("--patch-file=%s=res://.godot/imported/%s" % (os.path.join(TEX, ct), ct))

    print("patch 文件数:", len([c for c in cmd if c.startswith("--patch-file")]))
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    tail = "\n".join(r.stdout.strip().splitlines()[-8:])
    print(tail)
    if r.returncode != 0:
        print(r.stderr[-1500:])
        sys.exit("pck-patch FAILED")
    assert os.path.exists(OUT), "输出 pck 未生成"
    print("DONE:", OUT, "%.1f MB" % (os.path.getsize(OUT) / 1048576))


if __name__ == "__main__":
    main()
