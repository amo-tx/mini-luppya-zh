# -*- coding: utf-8 -*-
"""检查官方是否有新版本。

三个信息源交叉验证：
  1. 官方排行榜服务器 /version   → latest 版本号（YYYY-MM-DD）+ 版本名
  2. itch.io 游戏页              → 网页构建 id / 最后更新时间
  3. 本地基线                   → official/web/MD5SUMS.txt + zh/project 的 VERSION

用法：python scripts/check_update.py
"""
import sys, os, re, json

try:
    import requests
except ImportError:
    sys.exit("需要 requests：pip install requests")

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GAME = "https://lupa-lupa.itch.io/mini-luppya-world"
# 官方 Workers 服务（中继也会透传，但直连更准）
VER_ENDPOINTS = [
    "https://mini-luppya-rank.febrero0713.workers.dev/version",
    "http://20.18.11.64:8099/version",          # 中继兜底
]
UA = ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/124.0 Safari/537.36")
PROXY = os.environ.get("HTTP_PROXY", "http://127.0.0.1:7897")


def local_version() -> str:
    p = os.path.join(ROOT, "zh", "project", "scripts", "rank.gd")
    if not os.path.exists(p):
        return "?"
    m = re.search(r'const VERSION\s*=\s*"([\d-]+)"', open(p, encoding="utf-8").read())
    return m.group(1) if m else "?"


def official_version() -> dict:
    for url in VER_ENDPOINTS:
        try:
            r = requests.get(url, timeout=15,
                             proxies={"http": PROXY, "https": PROXY},
                             headers={"User-Agent": UA})
            if r.status_code == 200:
                return {"source": url, **r.json()}
        except Exception as e:
            print("  ! %s -> %s" % (url, e))
    return {}


def page_build() -> dict:
    try:
        s = requests.Session()
        s.proxies = {"http": PROXY, "https": PROXY}
        s.headers["User-Agent"] = UA
        r = s.get(GAME, timeout=40)
        html = r.text
        m = re.search(r"html\.itch\.zone/html/(\d+)", html)
        upd = re.search(r"Updated\s*([^<\n]{0,40})", html)
        return {"build": m.group(1) if m else "?", "updated": upd.group(1).strip() if upd else "?"}
    except Exception as e:
        return {"error": str(e)}


def main():
    lv = local_version()
    print("本地汉化基线 VERSION :", lv)
    ov = official_version()
    if ov:
        print("官方 /version        :", ov.get("latest"), "/", ov.get("name"))
        print("  note               :", (ov.get("note", {}) or {}).get("en", "")[:80])
    else:
        print("官方 /version        : 获取失败")
    pb = page_build()
    print("itch 网页构建        : build=%s  updated=%s" % (pb.get("build"), pb.get("updated")))

    latest = (ov or {}).get("latest", "")
    if latest and lv != "?":
        if latest > lv:
            print("\n>>> 有新版：%s -> %s，请按 WORKFLOW.md 更新" % (lv, latest))
            return 0
        print("\n>>> 已是最新（%s）" % lv)
        return 0
    print("\n>>> 无法判定，请手动核对 itch 页面")
    return 1


if __name__ == "__main__":
    sys.exit(main())
