# -*- coding: utf-8 -*-
"""解决三方合并后的冲突：汉化主线 + 官网网页新版。

规则：
- patch_boot.gd：保留汉化侧（Android 跳过热更新，防止覆盖汉化脚本/字体）
- lang_text.gd / lang_text_ja.gd：取官方侧新词条（ours 侧为空）
- rank.gd：取官方侧新增变量（gifts_at）
- main.gd：全部取官方侧（新功能：交换/周fever/段位条/退出重开 + 数值调整）
"""
import os, re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
D = os.path.join(ROOT, "work", "zh_new", "scripts")


def resolve(path, side):
    s = open(path, encoding="utf-8").read()
    pat = re.compile(r"<<<<<<<[^\n]*\n(.*?)=======\n(.*?)>>>>>>>[^\n]*\n", re.S)
    n = [0]

    def repl(m):
        n[0] += 1
        return m.group(1) if side == "ours" else m.group(2)

    s = pat.sub(repl, s)
    assert "<<<<<<<" not in s, "仍有未解决冲突: %s" % path
    open(path, "w", encoding="utf-8", newline="\n").write(s)
    print("%s: resolved %d conflicts -> %s" % (os.path.basename(path), n[0], side))


resolve(os.path.join(D, "patch_boot.gd"), "ours")
resolve(os.path.join(D, "lang_text.gd"), "theirs")
resolve(os.path.join(D, "lang_text_ja.gd"), "theirs")
resolve(os.path.join(D, "rank.gd"), "theirs")
resolve(os.path.join(D, "main.gd"), "theirs")
