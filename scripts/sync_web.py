# -*- coding: utf-8 -*-
"""同步 Web 产物目录：用官方引擎文件 + 本次导出的 pck 组装 zh/web。

用法：
    python scripts/sync_web.py [--pck zh/web/index.pck]

做的事：
  1. 从 official/web 复制 index.html / index.js / index.wasm（官方引擎，勿改）
  2. 更新 index.html 里 fileSizes.index.pck 为实际 pck 字节数
  3. 校验：pck 存在、大小与 fileSizes 一致
"""
import os, re, sys, shutil, argparse

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OFFICIAL = os.path.join(ROOT, "official", "web")
WEB = os.path.join(ROOT, "zh", "web")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--pck", default=os.path.join(WEB, "index.pck"))
    a = ap.parse_args()

    if not os.path.exists(a.pck):
        sys.exit("pck 不存在：%s（先导出）" % a.pck)
    os.makedirs(WEB, exist_ok=True)

    for fn in ["index.js", "index.wasm"]:
        src = os.path.join(OFFICIAL, fn)
        if not os.path.exists(src):
            sys.exit("缺少官方引擎文件：%s" % src)
        shutil.copy2(src, os.path.join(WEB, fn))
        print("copied:", fn, os.path.getsize(src))

    # index.html：以官方为准，同步 pck 大小
    src_html = os.path.join(OFFICIAL, "index.html")
    html = open(src_html, encoding="utf-8").read()
    size = os.path.getsize(a.pck)
    new, n = re.subn(r'"index\.pck":\d+', '"index.pck":%d' % size, html)
    if n != 1:
        sys.exit("index.html 里没有找到 fileSizes.index.pck（官方结构变了？）")
    dst_html = os.path.join(WEB, "index.html")
    open(dst_html, "w", encoding="utf-8", newline="").write(new)
    print("index.html -> fileSizes.index.pck =", size)

    # 校验
    m = re.search(r'"index\.pck":(\d+)', open(dst_html, encoding="utf-8").read())
    assert int(m.group(1)) == size, "fileSizes 与 pck 不一致"
    print("OK: zh/web 已同步")


if __name__ == "__main__":
    main()
