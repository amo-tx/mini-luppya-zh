# -*- coding: utf-8 -*-
"""从 itch.io 拉取官方发布物（APK / 网页构建）。

用法：
    python scripts/fetch_official.py apk     # 下载官方 Android APK
    python scripts/fetch_official.py web     # 下载官方网页构建（pck/wasm/js/html）

依赖：requests（APK 走 itch 下载 API；web 走 html.itch.zone 直链）
代理：默认 http://127.0.0.1:7897，可用环境变量 HTTP_PROXY 覆盖
"""
import sys, os, re, json, hashlib

try:
    import requests
except ImportError:
    sys.exit("需要 requests：pip install requests")

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GAME = "https://lupa-lupa.itch.io/mini-luppya-world"
UA = ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/124.0 Safari/537.36")
PROXY = os.environ.get("HTTP_PROXY", "http://127.0.0.1:7897")


def session():
    s = requests.Session()
    s.proxies = {"http": PROXY, "https": PROXY}
    s.headers["User-Agent"] = UA
    return s


def uploads(s):
    """解析游戏页的 upload 列表（id / 文件名）。"""
    r = s.get(GAME, timeout=60)
    r.raise_for_status()
    out = []
    for m in re.finditer(r'data-upload_id="(\d+)"', r.text):
        seg = r.text[max(0, m.start() - 400): m.start() + 400]
        name = re.search(r'title="([^"]+)"', seg)
        out.append({"id": m.group(1), "name": name.group(1) if name else "?"})
    return out


def download_url(s, upload_id):
    """POST itch 下载端点，返回签名直链。"""
    r = s.get(GAME, timeout=60)
    tok = re.search(r'name="csrf_token"\s+value="([^"]+)"', r.text)
    if not tok:
        raise RuntimeError("页面里找不到 csrf_token")
    tok = tok.group(1)
    endpoint = f"{GAME}/download/{upload_id}?source=game_download"
    ref = {"Referer": GAME}
    for payload in ({"csrf_token": tok, "action": "accept_nda"}, {"csrf_token": tok}):
        rr = s.post(endpoint, data=payload, headers=ref, timeout=60)
        try:
            body = rr.json()
        except Exception:
            continue
        if "url" in body:
            return body["url"]
        errs = body.get("errors", [])
        if any("accept_nda" in e for e in errs):
            continue  # 需要先接受 NDA，下一轮自动带 action
        if any("invalid token" in e for e in errs):
            # token 与 session 绑定，刷新页面重取一次
            r = s.get(GAME, timeout=60)
            tok = re.search(r'name="csrf_token"\s+value="([^"]+)"', r.text).group(1)
            rr = s.post(endpoint, data={"csrf_token": tok, "action": "accept_nda"}, headers=ref, timeout=60)
            try:
                if "url" in rr.json():
                    return rr.json()["url"]
            except Exception:
                pass
    raise RuntimeError("无法取得下载直链（可能需要登录或接受 NDA）")


def main():
    what = sys.argv[1] if len(sys.argv) > 1 else "web"
    s = session()

    if what == "apk":
        ups = uploads(s)
        target = next((u for u in ups if "apk" in u["name"].lower() or "모바일" in u["name"]), None)
        if not target:
            sys.exit("未找到 APK 上传项：" + json.dumps(ups, ensure_ascii=False))
        print("APK upload:", target)
        url = download_url(s, target["id"])
        dst = os.path.join(ROOT, "official", "official_apk.zip")
        with s.get(url, stream=True, timeout=300) as r:
            r.raise_for_status()
            with open(dst, "wb") as f:
                for chunk in r.iter_content(1 << 20):
                    f.write(chunk)
        print("saved:", dst, os.path.getsize(dst))

    elif what == "web":
        # 网页构建托管在 html.itch.zone/html/<id>/，id 从游戏页提取
        r = s.get(GAME, timeout=60)
        m = re.search(r"html\.itch\.zone/html/(\d+)", r.text)
        if not m:
            sys.exit("页面里找不到 html.itch.zone 构建 id")
        base = f"https://html.itch.zone/html/{m.group(1)}/"
        outdir = os.path.join(ROOT, "official", "web")
        os.makedirs(outdir, exist_ok=True)
        for fn in ["index.html", "index.js", "index.wasm", "index.pck"]:
            dst = os.path.join(outdir, fn)
            with s.get(base + fn, stream=True, timeout=600,
                       headers={"Referer": GAME}) as r:
                r.raise_for_status()
                with open(dst, "wb") as f:
                    for chunk in r.iter_content(1 << 20):
                        f.write(chunk)
            print("saved:", fn, os.path.getsize(dst))

        with open(os.path.join(outdir, "MD5SUMS.txt"), "w", encoding="utf-8") as f:
            for fn in ["index.html", "index.js", "index.wasm", "index.pck"]:
                p = os.path.join(outdir, fn)
                f.write("%s *%s\n" % (hashlib.md5(open(p, "rb").read()).hexdigest(), fn))
        print("baseline updated:", outdir)
    else:
        sys.exit("用法：fetch_official.py [apk|web]")


if __name__ == "__main__":
    main()
