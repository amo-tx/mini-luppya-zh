package cn.xiaokong.luppya;

import android.app.Activity;
import android.os.Build;
import android.os.Bundle;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.webkit.WebChromeClient;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

/**
 * 迷你露帕世界 · 汉化版 Android 宿主
 * 用 shouldInterceptRequest 把 https://luppya.local/ 的请求全部从 assets 提供，
 * 使 Godot Web 导出在 HTTPS origin 下正常加载 WASM/PCK；
 * 同时保留 INTERNET 权限，游戏内排行榜/推特跳转等联网功能不受影响。
 */
public class MainActivity extends Activity {

    private static final String HOST = "luppya.local";
    private WebView web;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        web = new WebView(this);
        setContentView(web);

        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setDatabaseEnabled(true);
        s.setAllowFileAccess(false);
        s.setMediaPlaybackRequiresUserGesture(false);
        s.setLoadWithOverviewMode(true);
        s.setUseWideViewPort(true);
        s.setCacheMode(WebSettings.LOAD_NO_CACHE);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
            s.setMixedContentMode(WebSettings.MIXED_CONTENT_ALWAYS_ALLOW);
        }

        web.setWebViewClient(new WebViewClient() {
            @Override
            public WebResourceResponse shouldInterceptRequest(WebView view,
                    android.webkit.WebResourceRequest request) {
                String url = request.getUrl().toString();
                if (!url.startsWith("https://" + HOST + "/")) return null;
                String path = url.substring(("https://" + HOST + "/").length());
                if (path.isEmpty()) path = "index.html";
                // 去掉 query（index.html?v=... 之类）
                int q = path.indexOf('?');
                if (q >= 0) path = path.substring(0, q);
                return fromAssets(path, request.getRequestHeaders());
            }

            // 兼容 API < 21
            @Override
            public WebResourceResponse shouldInterceptRequest(WebView view, String url) {
                if (!url.startsWith("https://" + HOST + "/")) return null;
                String path = url.substring(("https://" + HOST + "/").length());
                if (path.isEmpty()) path = "index.html";
                int q = path.indexOf('?');
                if (q >= 0) path = path.substring(0, q);
                return fromAssets(path, null);
            }

            @Override
            public boolean shouldOverrideUrlLoading(WebView view, String url) {
                // 外部链接（推特等）交给系统浏览器打开
                if (!url.startsWith("https://" + HOST + "/")) {
                    try {
                        android.content.Intent i = new android.content.Intent(
                                android.content.Intent.ACTION_VIEW,
                                android.net.Uri.parse(url));
                        startActivity(i);
                    } catch (Exception ignored) {}
                    return true;
                }
                return false;
            }
        });

        web.setWebChromeClient(new WebChromeClient());
        web.loadUrl("https://" + HOST + "/index.html");
    }

    private WebResourceResponse fromAssets(String path, Map<String, String> headers) {
        try {
            byte[] data = readAll(getAssets().open(path));
            String ext = "";
            int dot = path.lastIndexOf('.');
            if (dot >= 0) ext = path.substring(dot + 1).toLowerCase();

            String mime;
            String encoding = null;
            switch (ext) {
                case "html": mime = "text/html";        encoding = "utf-8"; break;
                case "js":   mime = "text/javascript";  encoding = "utf-8"; break;
                case "wasm": mime = "application/wasm"; break;
                case "pck":  mime = "application/octet-stream"; break;
                case "png":  mime = "image/png"; break;
                case "jpg": case "jpeg": mime = "image/jpeg"; break;
                case "webm": mime = "video/webm"; break;
                case "ttf":  mime = "font/ttf"; break;
                case "json": mime = "application/json"; encoding = "utf-8"; break;
                default:     mime = "application/octet-stream";
            }
            // 注意：WebResourceResponse 的 mimeType 参数必须是纯 MIME 类型，
            // 不能带 "; charset=utf-8"，否则部分 WebView 按纯文本渲染导致整页显示源码。

            Map<String, String> respHeaders = new HashMap<>();
            respHeaders.put("Access-Control-Allow-Origin", "*");
            respHeaders.put("Accept-Ranges", "bytes");

            // 处理 Range 请求（大文件断点/分段加载）
            int start = 0, end = data.length - 1;
            boolean ranged = false;
            if (headers != null) {
                String range = null;
                for (Map.Entry<String, String> e : headers.entrySet()) {
                    if ("Range".equalsIgnoreCase(e.getKey())) { range = e.getValue(); break; }
                }
                if (range != null && range.startsWith("bytes=")) {
                    String spec = range.substring(6);
                    String[] parts = spec.split("-", 2);
                    try {
                        if (!parts[0].isEmpty()) start = Integer.parseInt(parts[0]);
                        if (parts.length > 1 && !parts[1].isEmpty()) {
                            int e2 = Integer.parseInt(parts[1]);
                            if (e2 < data.length) end = e2;
                        }
                        if (start < data.length && start <= end) ranged = true;
                    } catch (NumberFormatException ignored) {}
                }
            }

            InputStream is;
            int status;
            String reason;
            if (ranged) {
                is = new ByteArrayInputStream(data, start, end - start + 1);
                respHeaders.put("Content-Range", "bytes " + start + "-" + end + "/" + data.length);
                status = 206;
                reason = "Partial Content";
            } else {
                is = new ByteArrayInputStream(data);
                status = 200;
                reason = "OK";
            }
            respHeaders.put("Content-Length", String.valueOf(end - start + 1));

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                return new WebResourceResponse(mime, encoding, status, reason, respHeaders, is);
            } else {
                return new WebResourceResponse(mime, encoding, is);
            }
        } catch (IOException e) {
            return new WebResourceResponse("text/plain", "utf-8",
                    new ByteArrayInputStream("404".getBytes()));
        }
    }

    private static byte[] readAll(InputStream in) throws IOException {
        java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
        byte[] buf = new byte[16384];
        int n;
        while ((n = in.read(buf)) != -1) out.write(buf, 0, n);
        in.close();
        return out.toByteArray();
    }

    @Override
    public void onBackPressed() {
        // 直接退出，避免误触返回中断游戏
        finish();
    }
}
