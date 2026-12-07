# -*- coding: utf-8 -*-
"""检查官方是否有新版本。

三个信息源交叉验证：
  1. 官方排行榜服务器 /version   → latest 版本号（YYYY-MM-DD）+ 版本名
  2. itch.io 游戏页              → 网页构建 id / 最后更新时间
  3. 本地基线                   → official/baseline_version.txt（权威，见 official/BASELINE.md）

注意：zh/project/scripts/rank.gd 的 const VERSION 被刻意写成 2099-12-31（压掉游戏内
误报的「有新版本了！」弹窗），**不能**拿来当基线比较，否则任何新版本都会漏报。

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
    """权威基线：official/baseline_version.txt（与 official/BASELINE.md 同步维护）。"""
    bp = os.path.join(ROOT, "official", "baseline_version.txt")
    if os.path.exists(bp):
        v = open(bp, encoding="utf-8").read().strip()
        if re.fullmatch(r"\d{4}-\d{2}-\d{2}", v):
            return v
    # 兼容兜底：读 rank.gd，但忽略 2099 这类哨兵值
    p = os.path.join(ROOT, "zh", "project", "scripts", "rank.gd")
    if not os.path.exists(p):
        return "?"
    m = re.search(r'const VERSION\s*=\s*"([\d-]+)"', open(p, encoding="utf-8").read())
    if not m:
        return "?"
    v = m.group(1)
    if v.startswith("209"):
        print("  ! rank.gd VERSION=%s 是防弹窗哨兵值，不作为基线；"
              "请补 official/baseline_version.txt" % v)
        return "?"
    return v


def _req(url: str, timeout: int = 15):
    """先走代理，代理拒绝连接时自动降级直连（国内可直连中继端点）。"""
    last = None
    for proxies in ({"http": PROXY, "https": PROXY}, None):
        try:
            r = requests.get(url, timeout=timeout, proxies=proxies,
                             headers={"User-Agent": UA})
            if proxies is None and last is not None:
                print("  ~ 代理不可用，已降级直连：%s" % url)
            return r
        except Exception as e:
            last = e
    raise last


def official_version() -> dict:
    for url in VER_ENDPOINTS:
        try:
            r = _req(url)
            if r.status_code == 200:
                return {"source": url, **r.json()}
            print("  ! %s -> HTTP %s" % (url, r.status_code))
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
    name = (ov or {}).get("name", "?")
    if latest and lv != "?":
        if latest > lv:
            print("\n>>> 有新版：%s -> %s（name=%s），请按 WORKFLOW.md 路径 A 在官方 APK 上重做"
                  % (lv, latest, name))
            print("    产物命名 MiniLuppyaZH-%s，Release tag v%s，versionCode 按 <主>0<次><补丁>" % (name, name))
            return 0
        print("\n>>> 已是最新（基线 %s / 官方 name=%s）" % (lv, name))
        return 0
    print("\n>>> 无法判定，请手动核对 itch 页面")
    return 1


if __name__ == "__main__":
    sys.exit(main())
