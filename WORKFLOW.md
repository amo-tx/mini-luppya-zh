# 官方更新跟进流程（WORKFLOW）

> **核心原则**
> 1. 基线**必须**是官方发布物（官方 APK 优先，官方网页构建次之），**不得**在旧汉化工程上打补丁。
> 2. 最终 APK**必须**基于官方 APK 重打包（保留官方 `libgodot_android.so` 原生引擎），不使用 WebView 外壳。
> 3. 打地鼠等自制内容属于 [mini-luppya-whack](https://github.com/amo-tx/mini-luppya-whack)，**不进本仓库**。

---

## 0. 检查是否有新版

```bash
python scripts/check_update.py
```

三个信息源交叉验证：

| 源 | 说明 |
|---|---|
| 官方 `/version` | `https://mini-luppya-rank.febrero0713.workers.dev/version` → `latest`（YYYY-MM-DD）+ `name`（1.5） |
| itch.io 游戏页 | `html.itch.zone/html/<id>/index.html` 的 `fileSizes.index.pck` 大小、页面 Updated 时间 |
| 本地基线 | `zh/project/scripts/rank.gd` 的 `const VERSION` |

`latest > VERSION` 才需要更新。注意官方 **1.5 之后开启自动更新**（`patch_boot.gd`，RSA 验签），此后可能不再发新包，只下发补丁——补丁走 Web/原生运行时，我们不需要跟；但每次确认一次 `/version` 仍是必要的。

---

## 1. 拉取官方基线

```bash
python scripts/fetch_official.py apk    # 官方 APK → official/official_apk.zip
python scripts/fetch_official.py web    # 官方网页构建 → official/web/（备用基线）
```

APK 下载失败（itch NDA / 需登录）时的兜底：
1. 浏览器登录 itch.io 手动下载 `Complete!!_..._apk.zip`，放到 `official/official_apk.zip`
2. 或退回用官方网页构建（第 3 步改用网页 pck 恢复，第 5 步只做 Web 产物）

**记录基线**：解包后把 `assets/scripts/rank.gdc` 的 VERSION 或网页 pck 的 MD5 写进 `official/BASELINE.md`（版本号、日期、文件大小、MD5）。

---

## 2. 拆解官方 APK

官方 APK 是**原生 Godot 导出**：

```
assets/
  project.binary              # 工程配置
  assets/…                    # 原始资源（png / ttf / .import）
  .godot/imported/*.ctex      # 导入后的资源
  .godot/imported/*.fontdata  # 字体导入数据
  scripts/*.gdc               # 编译后的脚本（二进制 token）
  scripts/*.gd.remap          # 脚本重映射（指向 .gdc）
  icudt_godot.dat
lib/arm64-v8a/
  libgodot_android.so         # 原生引擎（71 MB，不改）
```

```bash
mkdir -p work/apk && cd work/apk
unzip -o ../../official/official_apk.zip
unzip -o *.apk 'assets/*' 'AndroidManifest.xml' -d unpacked
```

---

## 3. 恢复工程并重放汉化

汉化改动只有 4 个脚本 + 1 个字体，重放成本很低。

```bash
# 3.1 用 GDRE 恢复官方包为可编辑工程（网页 pck 与 APK assets 同源，版本一致时二选一）
tools/gdre/gdre_tools.exe --headless --recover=official/web/index.pck \
  --output=zh/project_new

# 3.2 按下面的清单重放汉化改动
```

### 汉化改动清单（逐条对照，不要漏）

| 文件 | 改动 |
|---|---|
| `scripts/lang.gd` | ① `const TextZh = preload("res://scripts/lang_text_zh.gd")` ② `CODES` 增 `"zh"` ③ `NAMES` 增 `"zh": "简体中文"` ④ `const ZH_FONT = preload("res://assets/fonts/ZCOOLKuaiLe-Regular.ttf")` ⑤ `_set_fonts()` 里给主字体加 `ZH_FONT` fallback（在 ZEN 之前） ⑥ `from_locale()` 加 `if l.begins_with("zh"): return "zh"` ⑦ `table()` 加 `"zh": return TextZh.ZH` ⑧ 增 `UNITS_ZH` / `UNIT_ZH` 并在 `units()`、`unit()` 里分支 |
| `scripts/launch_look.gd` | ① 增 `static func title_lines()`（`zh` 返回 `["迷你露帕", "世界！"]`）② 所有 `LINES[` → `title_lines()[`、`LINES.size()` → `title_lines().size()` ③ `_title_face()` 的 fallbacks 追加 ZCOOL 字体并 `set_script_support_override("Hani", true)` |
| `scripts/main.gd` | ① 增 `const ZH_FONT = preload(...)` ② `JUA.set_fallbacks([BODY, ZH_FONT])` ③ `BODY.set_fallbacks([ZH_FONT])` |
| `scripts/lang_text_zh.gd` | 官方 12-04 起随包提供 1487 条；若新版缺条目，按 `zh/dict/dict_zh_all.json` 补齐（当前官方缺 3 条：`랑`、`환생 포인트 +%s`、转生满级提示） |
| `assets/fonts/` | 新增 `ZCOOLKuaiLe-Regular.ttf`（+ `.import`，从上一版工程复制） |

`zh/dict/dict_zh_all.json` 是全量翻译对照表（韩→中），新版出现新文案时先在这里补译，再生成 `lang_text_zh.gd`。

---

## 4. 导出产物

```bash
# 4.1 导出 Web pck（顺带编译出 .gdc）
tools/godot472/Godot_v4.7.2-stable_win64_console.exe --headless \
  --path zh/project --export-pack "Web" zh/web/index.pck

# 4.2 同步 Web 目录（index.html 的 fileSizes 必须与新 pck 大小一致）
python scripts/sync_web.py

# 4.3 从 pck 里提取编译产物（供 APK 注入）
tools/gdre/gdre_tools.exe --headless --extract=zh/web/index.pck --output=work/gdc \
  --include="res://scripts/lang.gdc" --include="res://scripts/launch_look.gdc" \
  --include="res://scripts/main.gdc" --include="res://scripts/lang_text_zh.gdc" \
  --include="res://.godot/imported/*ZCOOL*"
```

---

## 5. 打官方 APK 的汉化版（路径 A，默认）

替换官方 APK 内 assets 后重签，**保留官方原生引擎与全部原始资源**。

```bash
# 5.0 官方清单里的 versionName 常是旧值（如 1.5 包里写 1.1），先在重签前同长度替换
python -c "import zipfile;z=zipfile.ZipFile('official/official_android_real.zip');n=[x for x in z.namelist() if x.lower().endswith('.apk')][0];open('work/patch/official.apk','wb').write(z.read(n))"
python scripts/patch_manifest_version.py \
  --src work/patch/official.apk --out work/patch/official_v15.apk \
  --code 1005 --name 1.5

python scripts/repack_apk.py \
  --src work/patch/official_v15.apk \
  --gdc work/gdc \
  --font zh/project/assets/fonts \
  --out dist/MiniLuppyaZH-<版本>.apk
```

脚本做的事（`zh/build/repack_*.py` 是同源实现，可参考）：

1. 复制官方 APK 全部条目
2. 覆盖 `assets/scripts/{lang,launch_look,main,lang_text_zh}.gdc` 与对应 `.gd.remap`
3. 注入字体三件套：`assets/assets/fonts/ZCOOL*.ttf`、`.ttf.import`、`assets/.godot/imported/*.fontdata`（首次接入字体时需要；后续版本官方包若已删除字体则每次都要注入）
4. 删除旧签名 `META-INF/*.SF|RSA|MF`
5. `zipalign -p -f 4` → `apksigner sign --ks official/zh.keystore --ks-key-alias zh`

> **已验证**：`repack_main.py` 曾用同样方式只替换 `main.gdc` 重签，装机正常。纯脚本改动时最稳；涉及新增资源（字体）时务必在真机验证字体渲染与启动。

### 备选路径 B：整体重导出 + WebView 外壳（**仅兼容兜底，不要默认用**）

> **踩坑记录**：1.5 首发曾用这条路径，导致「启动慢、掉帧、音频延迟、触摸发飘」——wasm 冷启动要编译 37.7 MB，
> 渲染还要过 WebGL2 → ANGLE → GLES 三层，音频走 Web Audio。已回退路径 A。
> 只有在「官方 APK 注入失败且短期无法修复」时才用它，并且必须在 Release 里标注为备用包。

```bash
python zh/apk/build_apk.py     # aapt2 + d8 + apksigner，assets 用 zh/web/
```

缺点：产物是 WebView 外壳，不是官方原生运行时。**按项目原则，默认不用。**

---

## 6. Windows EXE

Godot 无 Windows 导出模板时，沿用 Node SEA 单文件方案：

```bash
cd zh/build
node --experimental-sea-config sea-config.json
cp "C:/Program Files/nodejs/node.exe" app.exe
npx postject app.exe NODE_SEA_BLOB sea-prep.blob \
  --sentinel-fuse NODE_SEA_FUSE_fce680ab2cc467b6e072b8b5df1996b2 --overwrite
python patch_subsystem.py app.exe      # PE Subsystem 3 → 2（去黑框）
```

资源（index.html/js/wasm/pck）从 `zh/web/` 复制到 `zh/build/`。

---

## 7. 验证清单（必做）

| # | 检查项 | 方法 |
|---|---|---|
| 1 | 中文能显示 | 系统语言设为中文（或 `zh-CN` 浏览器 locale）打开，标题应为「迷你露帕 / 世界！」 |
| 2 | 无方框/乱码 | 看标题、鸣谢弹窗、礼物弹窗、签到页、设置页、6 个小游戏入口 |
| 3 | 无韩文残留 | 主界面、确认弹窗、排行榜面板 |
| 4 | pck 大小一致 | `zh/web/index.html` 的 `fileSizes.index.pck` == 实际 pck 字节数 |
| 5 | APK 可覆盖安装 | `apksigner verify --print-certs`，SHA-256 与上一版一致（`4f7d8654…`） |
| 6 | APK 启动不崩 | 真机安装 → 冷启动 → 进主界面 → 打一局小游戏 |
| 7 | EXE 资源完整 | 启动后 `curl 127.0.0.1:<port>/index.pck` 的 size == pck 字节数 |
| 8 | 自动更新不覆盖汉化 | 确认 `patch_boot` 在 Web 构建下直接跳过（`OS.has_feature("web")`） |

Web 端可用 Playwright 做 1~3 的自动化（参考 `docs/verify_template.py`）。

---

## 8. 发布

```bash
git add -A && git commit -m "v<版本>: 跟进官方 <YYYY-MM-DD>"
git push origin main
```

然后 GitHub Release：
- 上传 `dist/MiniLuppyaZH-<版本>.apk`、`dist/MiniLuppyaZH-<版本>.exe`
- Release 说明写：官方基线日期、新增玩法、汉化覆盖（x/y 条）、验证结果

> APK/EXE 不入 git（`.gitignore` 已排除），只走 Release，避免仓库膨胀。

---

## 附：版本对应关系

| 汉化版本 | 官方基线 | APK 形态 |
|---|---|---|
| 1.5 | 2026-12-04 / 1.5 | WebView 外壳（历史遗留，后续按路径 A 改原生） |
| v1.1.x | 2026-12-03 | 官方 APK 注入（原生） |
| v1.0 | 2026-11-30 | 官方 APK 注入（原生） |
| v7.0 | 2026-11-30 | 已拆分至 whack 仓库 |

## 版本号规则

**汉化版本号 = 官方版本号**，取自排行榜 `/version` 的 `name` 字段（如 `1.5`），不另行编号。

- Release tag：`v<官方版本>`（如 `v1.5`）
- 产物命名：`MiniLuppyaZH-<官方版本>.exe` / `.apk`
- APK 清单：`versionName=<官方版本>`，`versionCode` 用 `<主>0<次><补丁>` 形式（1.5 → 1005），保证可覆盖安装
- 官方只改日期不发版号时（版本号不变），Release 标题补日期，tag 追加日期后缀（如 `v1.5-2`）
