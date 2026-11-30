# -*- coding: utf-8 -*-
"""迷你露帕世界汉化版 WebView APK 构建脚本（无需 Gradle）。
流程：aapt2 compile/link -> javac -> d8 -> 组装 APK -> zipalign -> apksigner
JVM 工具链对中文路径敏感，全程在 ASCII 暂存目录操作。
"""
import os, shutil, subprocess, sys, glob

BASE = os.path.dirname(os.path.abspath(__file__))
TMP = r"C:\Users\Admin\AppData\Local\Temp\luppya_apkbuild"
SDK = r"C:\Users\Admin\android-sdk\build-tools\34.0.0"
ANDROID_JAR = r"C:\Users\Admin\android-sdk\platforms\android-34\android.jar"
ROOT = os.path.dirname(os.path.dirname(BASE))

# 版本号与官方保持一致（官方 itch / 排行榜 /version 的 name 字段）
VERSION = "1.5"
OUT_APK = os.path.join(ROOT, "dist", "MiniLuppyaZH-%s.apk" % VERSION)

AAPT2 = os.path.join(SDK, "aapt2.exe")
D8 = os.path.join(SDK, "d8.bat")
ZIPALIGN = os.path.join(SDK, "zipalign.exe")
APKSIGNER = os.path.join(SDK, "apksigner.bat")
KEYSTORE = os.path.join(ROOT, "official", "zh.keystore")

def run(cmd, **kw):
    print("RUN:", " ".join(str(c) for c in cmd)[:200], flush=True)
    r = subprocess.run(cmd, shell=True, capture_output=True, text=True,
                       encoding="utf-8", errors="replace", **kw)
    if r.returncode != 0:
        print("STDOUT:", (r.stdout or "")[:2000])
        print("STDERR:", (r.stderr or "")[:2000])
        raise SystemExit("FAILED with code %d" % r.returncode)
    return r

# 0.a 从 zh/web 同步 assets（该目录不入版本控制）
WEB = os.path.join(ROOT, "zh", "web")
ASSETS = os.path.join(BASE, "assets")
if os.path.isdir(WEB):
    os.makedirs(ASSETS, exist_ok=True)
    for fn in ["index.pck", "index.html", "index.js", "index.wasm", "index.png",
               "index.icon.png", "index.audio.worklet.js", "index.audio.position.worklet.js"]:
        src = os.path.join(WEB, fn)
        if os.path.exists(src):
            shutil.copy2(src, os.path.join(ASSETS, fn))
    print("assets synced from zh/web")

# 0. 准备 ASCII 暂存目录
if os.path.exists(TMP): shutil.rmtree(TMP)
os.makedirs(TMP, exist_ok=True)
os.makedirs(os.path.join(TMP, "compiled"), exist_ok=True)
os.makedirs(os.path.join(TMP, "src"), exist_ok=True)
os.makedirs(os.path.join(TMP, "classes"), exist_ok=True)
os.makedirs(os.path.join(TMP, "dex"), exist_ok=True)
os.makedirs(os.path.join(TMP, "unsigned"), exist_ok=True)

# 1. 复制并编译资源
shutil.copytree(os.path.join(BASE, "res"), os.path.join(TMP, "res"))
run([AAPT2, "compile", "--dir", os.path.join(TMP, "res"),
     "-o", os.path.join(TMP, "compiled", "res.zip")])

# 2. link 生成基础 APK（含 resources.arsc / manifest）
shutil.copy(os.path.join(BASE, "AndroidManifest.xml"), os.path.join(TMP, "AndroidManifest.xml"))
run([AAPT2, "link", "-o", os.path.join(TMP, "base.apk"),
     "-I", ANDROID_JAR,
     "--manifest", os.path.join(TMP, "AndroidManifest.xml"),
     "--java", os.path.join(TMP, "src"),
     os.path.join(TMP, "compiled", "res.zip")])

# 3. 编译 Java（含 aapt2 生成的 R.java）
srcs = glob.glob(os.path.join(TMP, "src", "**", "*.java"), recursive=True)
srcs += glob.glob(os.path.join(BASE, "src", "**", "*.java"), recursive=True)
run(["javac", "-encoding", "UTF-8", "-cp", ANDROID_JAR,
     "-d", os.path.join(TMP, "classes")] + srcs)

# 4. d8 转 dex
class_files = glob.glob(os.path.join(TMP, "classes", "**", "*.class"), recursive=True)
run([D8, "--lib", ANDROID_JAR, "--min-api", "21",
     "--output", os.path.join(TMP, "dex")] + class_files)

# 5. 组装未签名 APK
shutil.copy(os.path.join(TMP, "base.apk"), os.path.join(TMP, "unsigned", "app.apk"))
# 用 Python zipfile 加入 classes.dex 和 assets
import zipfile
with zipfile.ZipFile(os.path.join(TMP, "unsigned", "app.apk"), "a", zipfile.ZIP_STORED) as z:
    z.write(os.path.join(TMP, "dex", "classes.dex"), "classes.dex")
    assets_dir = os.path.join(BASE, "assets")
    for root, dirs, files in os.walk(assets_dir):
        for f in files:
            full = os.path.join(root, f)
            rel = os.path.relpath(full, assets_dir).replace("\\", "/")
            # 大文件（wasm/pck）用 STORED，避免运行时解压开销
            z.write(full, "assets/" + rel)

# 6. zipalign
run([ZIPALIGN, "-f", "4",
     os.path.join(TMP, "unsigned", "app.apk"),
     os.path.join(TMP, "aligned.apk")])

# 7. 生成签名密钥（如无）
if not os.path.exists(KEYSTORE):
    run(["keytool", "-genkeypair", "-v", "-keystore", KEYSTORE,
         "-alias", "luppya", "-keyalg", "RSA", "-keysize", "2048",
         "-validity", "10000", "-storepass", "luppya123", "-keypass", "luppya123",
         "-dname", "CN=MiniLuppyaZH, OU=Local, O=Local, L=Local, ST=Local, C=CN"])

# 8. 签名
run([APKSIGNER, "sign", "--ks", KEYSTORE, "--ks-key-alias", "zh",
     "--ks-pass", "pass:zh123456", "--key-pass", "pass:zh123456",
     "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
     os.path.join(TMP, "aligned.apk")])

# 9. 输出到 dist
os.makedirs(os.path.dirname(OUT_APK), exist_ok=True)
shutil.copy(os.path.join(TMP, "aligned.apk"), OUT_APK)
size = os.path.getsize(OUT_APK)
print("DONE:", OUT_APK, "%.1f MB" % (size / 1048576), flush=True)
