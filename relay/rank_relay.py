#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""迷你露帕排行榜中继 (MiniLuppya rank relay).

把国内可达的地址转发到被墙的 Cloudflare Worker:
    upstream: https://mini-luppya-rank.febrero0713.workers.dev

只用 Python 3 标准库, 无第三方依赖。

用法:
    python3 rank_relay.py --port 18080
    python3 rank_relay.py --port 443 --cert /etc/letsencrypt/live/x/fullchain.pem \
                          --key /etc/letsencrypt/live/x/privkey.pem

环境变量:
    UPSTREAM      上游地址, 默认上面的 worker
    RELAY_TOKEN   可选共享令牌; 设置后要求请求头 X-Relay-Token 匹配
"""

import argparse
import json
import os
import ssl
import sys
import urllib.error
import urllib.request
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

UPSTREAM = os.environ.get(
    "UPSTREAM", "https://mini-luppya-rank.febrero0713.workers.dev"
).rstrip("/")
TOKEN = os.environ.get("RELAY_TOKEN", "").strip()

# 只放行游戏真正用到的路由, 避免成为开放代理
# 来源: rank.gd / backup.gd / gazua.gd 中所有 _send 与 server 拼接
ALLOWED_PATHS = {
    "/board",    # 榜单首页 (rank.gd)
    "/page",     # 榜单分页 (rank.gd, ?board=&page=)
    "/me",       # 我的排名 (rank.gd)
    "/version",  # 版本检查 (rank.gd)
    "/name",     # 设置昵称 (rank.gd)
    "/submit",   # 提交成绩 (rank.gd)
    "/run",      # 开始一局 (rank.gd)
    "/life",     # 体力 (rank.gd)
    "/stats",    # 统计 (rank.gd)
    "/rainbow",  # 彩蛋 (rank.gd)
    "/backup",   # 云存档上传 (backup.gd)
    "/restore",  # 云存档恢复 (backup.gd)
    "/market",   # 冲月下注行情 (gazua.gd)
    "/time",     # 服务器时钟校准 (rank.gd, 2026-12-03 起)
    "/gifts",    # 每周礼包列表 (rank.gd, ?device=)
    "/claim",    # 领取礼包 (rank.gd)
    "/boss",     # 周常 Boss 状态 (boss.gd, ?device=)
    "/boss_tap", # 周常 Boss 敲击 (boss.gd)
    "/boss_give",# 周常 Boss 投喂 (boss.gd)
    "/boss_claim", # 周常 Boss 领奖 (boss.gd)
}
MAX_BODY = 256 * 1024
TIMEOUT = 12


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    server_version = "LuppyaRelay/1.0"

    # ---------- 工具 ----------
    def _json(self, code, obj):
        data = json.dumps(obj, ensure_ascii=False).encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Access-Control-Allow-Origin", "*")
        self.end_headers()
        self.wfile.write(data)

    def _route_ok(self):
        path = self.path.split("?", 1)[0]
        # 允许带结尾斜杠
        return path.rstrip("/") in ALLOWED_PATHS or path in ALLOWED_PATHS

    def _authorized(self):
        if not TOKEN:
            return True
        return self.headers.get("X-Relay-Token", "") == TOKEN

    # ---------- 核心转发 ----------
    def _forward(self, method):
        if not self._route_ok():
            return self._json(404, {"error": "bad_route"})
        if not self._authorized():
            return self._json(403, {"error": "forbidden"})

        try:
            length = int(self.headers.get("Content-Length") or 0)
        except ValueError:
            return self._json(400, {"error": "bad_length"})
        if length > MAX_BODY:
            return self._json(413, {"error": "too_large"})

        body = self.rfile.read(length) if length > 0 else None
        url = UPSTREAM + self.path

        req = urllib.request.Request(url, data=body, method=method)
        req.add_header("Content-Type", self.headers.get("Content-Type") or "application/json")
        req.add_header("User-Agent", self.headers.get("User-Agent") or "LuppyaRelay/1.0")

        try:
            with urllib.request.urlopen(req, timeout=TIMEOUT) as resp:
                payload = resp.read()
                code = resp.status
                ctype = resp.headers.get("Content-Type", "application/json")
                self._reply(code, ctype, payload)
        except urllib.error.HTTPError as e:
            # 上游的 4xx/5xx 要原样透传, 游戏靠状态码判断
            payload = e.read()
            self._reply(e.code, e.headers.get("Content-Type", "application/json"), payload)
        except Exception as e:  # 网络不可达 / 超时
            sys.stderr.write("upstream error: %r\n" % (e,))
            self._json(502, {"error": "offline"})

    def _reply(self, code, ctype, payload):
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(payload)))
        self.send_header("Access-Control-Allow-Origin", "*")
        self.end_headers()
        self.wfile.write(payload)

    # ---------- HTTP 方法 ----------
    def do_GET(self):
        self._forward("GET")

    def do_POST(self):
        self._forward("POST")

    def do_OPTIONS(self):
        self.send_response(204)
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Methods", "GET, POST, OPTIONS")
        self.send_header("Access-Control-Allow-Headers", "Content-Type, X-Relay-Token")
        self.send_header("Content-Length", "0")
        self.end_headers()

    def do_HEAD(self):
        self.send_response(200)
        self.send_header("Content-Length", "0")
        self.end_headers()

    def log_message(self, fmt, *args):
        sys.stderr.write("%s - %s\n" % (self.address_string(), fmt % args))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--host", default="0.0.0.0")
    ap.add_argument("--port", type=int, default=18080)
    ap.add_argument("--cert", help="TLS 证书链 (fullchain.pem), 给了就走 HTTPS")
    ap.add_argument("--key", help="TLS 私钥 (privkey.pem)")
    args = ap.parse_args()

    srv = ThreadingHTTPServer((args.host, args.port), Handler)

    if args.cert and args.key:
        ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
        ctx.load_cert_chain(args.cert, args.key)
        ctx.minimum_version = ssl.TLSVersion.TLSv1_2
        srv.socket = ctx.wrap_socket(srv.socket, server_side=True)
        scheme = "https"
    else:
        scheme = "http"

    sys.stderr.write("relay up: %s://%s:%d -> %s\n" % (scheme, args.host, args.port, UPSTREAM))
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
