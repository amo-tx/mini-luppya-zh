# 迷你露帕世界 · 简体中文汉化版 🍠

> **optimize 支线**：本分支用于优化实验，主线 `main` 与 v1.5 Release 不受影响。
> 当前优化项（产物 `dist/MiniLuppyaZH-1.5-opt-final.apk`，真机 60 秒零崩溃）：
> ① 版本检查改用显式开关 `ZH_BUILD_SKIP_VERSION_CHECK`，不再伪造版本号 2099；
> ② 恢复 main.gd 字体 fallback —— 对照实验证明历史 SIGSEGV 根因是**脚本集混搭**，不是 fallback 本身；
> ③ `main.gd` 拆出 `util.gd` 纯函数模块（第一阶段，7 个函数，调用点零改动）；
> ④ `rank._send()` 为只读接口加内存缓存与离线回退，POST 队列不变。
>
> **已回退**：剔除 27 个 previews 预览视频。A/B 实测剔除后主界面中央预览框变空白
> （游戏运行时通过 `res://assets/previews/*.ogv` 加载），属于功能回归，故保留全部预览资源。
>
> 构建见 `scripts/build_optimized.py`。

<p align="center">
  <img src="docs/images/v8_zh_title.png" width="420" alt="标题界面"/>
  <img src="docs/images/v8_hub_final.png" width="420" alt="签到界面"/>
</p>

> 鸣潮同人放置游戏《迷你露帕世界》（원작：걸어올라 / Mini Luppya World）的**非官方简体中文汉化**。
> 当前跟进官方 **2026-12-04（1.5）**，提供 **Android APK / Windows 单文件 EXE / Web** 三端。

[![Release](https://img.shields.io/badge/下载-Release-green)](../../releases)
![Engine](https://img.shields.io/badge/Godot-4.7.2-blue)
![Official](https://img.shields.io/badge/官方基线-2026--12--04%20%2F%201.5-brightgreen)

## 项目边界

本仓库**只做汉化**。与它并行的是一个独立仓库：

| 仓库 | 内容 | 是否跟随官方更新 |
|---|---|---|
| **mini-luppya-zh**（本仓库） | 官方版本的简体中文汉化 + 三端打包 | ✅ 是 |
| [mini-luppya-whack](https://github.com/amo-tx/mini-luppya-whack) | 自制「打地鼠」小游戏 + 七小游戏集成版 + 排行榜中继 | ❌ 否（固定在 2026-11-30 基线） |

两者物理隔离、互不依赖：汉化更新不影响打地鼠项目，打地鼠项目也无需因官方更新而重建。

## 当前版本：1.5（与官方版本号一致）

> 版本号规则：汉化版**直接沿用官方版本号**（官方排行榜 `/version` 的 `name` 字段），不再自建编号。
> 本次对应官方 **2026-12-04 / 1.5**（官方标称为最后一次大更新）。

官方 2026-12-04 是**最后一次大更新**，新增 Boss 系统、礼物系统、周榜、防御券与自动更新引导，并随包内置了 1487 条简体中文词典（但未启用）。

本版本做的事（**功能与官方 1.5 完全一致，唯一改动是汉化**）：

1. **启用官方中文**：`lang.gd` 注册 `zh`，中文系统自动识别（含 `zh_CN`/`zh_TW`/`zh_HK` 前缀）
2. **接入可爱字体**：ZCOOL 快乐体作为主字体与标题字体 fallback，标题艺术字「迷你露帕 / 世界！」
3. **补齐词典**：官方缺的 3 条已补，覆盖 **1490/1490 = 100%**
4. **本地化细节**：中文数字单位（万/亿/兆…）与量词（个/只/次/秒/下）
5. **屏蔽误报更新弹窗**：汉化版不是官方渠道，版本常量设为 `2099-12-31`，避免每次启动误弹「有新版本了！」（不影响功能，排行榜/礼物照常联网）

### 功能完整性核验

官方 1.5 的全部 18 个脚本、引擎 `.so`、`goguma.pck`（1031 个资源）、`project.binary` 与本版**逐字节一致**；本版额外包含 `boss.gdc`（Boss 战）与 `lang_text_zh.gdc`（简中词典）。逐项核验通过：Boss 战 / 礼物系统 / 周榜 / 防御券 / 恢复码找回 / 7 个小游戏全部可用。

APK 基线采用官方 1.5 同源的稳定脚本集（versionCode/versionName 已对齐 1005/1.5），避免混搭不同版本脚本导致的原生 Android 启动崩溃。真机 3 分钟耐久测试零崩溃。

## 📥 下载

前往 [**Releases**](../../releases)：

| 文件 | 说明 |
|---|---|
| `MiniLuppyaZH-1.5.apk` | 安卓**原生稳定版**（全功能与官方 1.5 一致 + 简中汉化；已修复原生端闪退与误报更新弹窗，`versionName=1.5`，约 86 MB）**← 推荐** |
| `MiniLuppyaZH-1.5.exe` | Windows 单文件（Node SEA 内嵌全部资源，176 MB，双击即玩） |
| `MiniLuppyaZH-1.5-webview.apk` | 安卓 WebView 外壳版（备用，兼容性兜底；帧率与启动明显弱于原生版） |

Web 版可直接部署 `zh/web/` 目录到任意静态服务器。

### 为什么安卓端推荐「原生」包

官方 APK 是 **Godot 原生构建**（`libgodot_android.so` 67 MB + 编译后的 `.gdc` 脚本），直接用 GLES3 渲染、用系统音频驱动。
而 WebView 外壳版是把 **Web 导出**（`index.wasm` 37.7 MB + `index.pck` 42.5 MB）塞进 WebView 跑，多出三层开销：

| 环节 | 原生包 | WebView 外壳 |
|---|---|---|
| 启动 | mmap + 直接加载资源 | 每次冷启动要下载/编译 37.7 MB wasm，再解析 42.5 MB pck |
| 渲染 | GLES3 直接上屏 | WebGL2 → ANGLE → GLES，多一层转译 + Canvas 合成 |
| 逻辑 | `.gdc` 字节码直跑 | JS ↔ wasm 边界来回 + 单线程（WebView 无 SharedArrayBuffer） |
| 音频 | AAudio/OpenSL 低延迟 | Web Audio 混音，延迟大、易爆音 |
| 触摸 | 原生事件直达引擎 | 触摸 → JS → wasm → 引擎 |

所以「官方汉化 APK 不如老版本流畅」不是汉化本身的问题，而是**打包路径退回了 WebView 外壳**。现在已改回路径 A（官方 APK 注入 + 重签），体验与官方原版一致。

## 📁 目录结构

```
official/            官方基线（大文件不入库，见 WORKFLOW）
  web/               官方网页构建（index.pck / wasm / js / html）+ MD5SUMS
  dl_url.txt         itch.io 下载链接记录
  zh.keystore        签名密钥（不入库）
zh/
  project/           Godot 工程（GDRE 恢复的官方 12-04 源码 + 汉化改动）
  web/               Web 产物（可直接部署）
  build/             EXE 构建（Node SEA）
  apk/               APK 构建（aapt2 + d8 + apksigner）
  dict/              翻译词典工作文件（json / 生成脚本）
dist/                当前版本成品（apk/exe 不入库，走 Release）
docs/images/         截图
scripts/             检查更新 / 拉取官方包
tools/               本地工具链（Godot 4.7.2、GDRE，不入库）
```

## 🔄 官方更新时怎么做

**核心原则：基线必须是官方 APK（或官方网页构建），不得在旧汉化工程上打补丁。**

完整流程见 [`WORKFLOW.md`](WORKFLOW.md)。一句话版本：

```bash
python scripts/check_update.py          # 1. 检查官方是否有新版
python scripts/fetch_official.py        # 2. 拉取官方 APK / 网页包
# 3. GDRE 恢复到 zh/project，重放汉化改动（对照 WORKFLOW 的清单）
# 4. 导出 pck → 组装 zh/web → 打 EXE / APK → 验证 → 发 Release
```

汉化改动只涉及 4 个文件（`lang.gd`、`launch_look.gd`、`main.gd`、`lang_text_zh.gd`），重放成本很低。

## 版本历史

| 版本 | 官方基线 | 说明 |
|---|---|---|
| **1.5** | 2026-12-04 / 1.5 | 全量简中汉化（1490 条）+ 可爱字体 + 本地化细节；功能与官方 1.5 完全一致。**版本号与官方对齐、APK 回归原生稳定脚本集，修复闪退与误报更新弹窗；不含打地鼠** |
| v8.0 | 2026-12-04 / 1.5 | 同上内容，旧的自建编号（已并入 1.5） |
| v7.0 | 2026-11-30 | 七小游戏版（打地鼠），已拆分至 [mini-luppya-whack](https://github.com/amo-tx/mini-luppya-whack) |
| v1.1.2 | 2026-12-03 | 全量汉化（1465 条）+ 状态栏修复 + 排行榜中继 |
| v1.0 | 2026-11-30 | 首次汉化 |

## 免责声明

非官方汉化，仅供学习交流。游戏版权归原作者 lupa_lupa 所有，美术归 Monyami 所有。
