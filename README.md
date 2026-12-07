# 迷你露帕世界 · 简体中文汉化版 🍠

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

### 2026-12-07 跟进官方网页版「分类排序」小游戏

官方 12-06 更新网页整包，新增第 7 个小游戏 **`sort_proto`（分类排序）**：物品从单车道掉落，按当日口味把地瓜分到「要 / 不要」两个桶，含 5 段计时 + 无尽模式、18 种天赋卡、10 种商店道具、Fever ×2，成绩参与服务器排名。同时并入官方新功能：排行榜段位条（`rank_bar`）、周狂热、红薯交换、游戏内补丁轮询（`patch_live`，本版跳过）、退出重开流程。

本版以官网 12-06 整包为基线（25 个脚本全量对齐、无版本混搭），补齐 **209 条**新功能简中词条；2026-12-07 复查中再补 **206 条**（周商店档位、离线收益横幅、周露帕说明弹窗、开发者面板、单位量词等），词典达 **1925 条**。同时把 3 张「文字烤进图片」的精灵图（`friend_bomber` / `friend_hamster` / `friend_scarecrow` 顶部的「와작와작」）原位重制为中文「啊呜啊呜」，不改裁切、保留原角色像素。保留全部汉化改动（中文入口 + ZCOOL 字体 + 礼物轮询 + 屏蔽误报更新 + Android 跳过热更）。

### 功能完整性核验

官方 2026-12-06 网页版的全部 25 个脚本、引擎与资源与本版同源；额外含简中词典（1925 条）。逐项核验通过：Boss 战 / 礼物系统 / 周榜 / 防御券 / 恢复码找回 / **7 个官方小游戏（含新增分类排序）** 全部可用。

APK 基线采用官网最新原生整包（versionCode/versionName 已对齐 1005/1.5），脚本集内部版本一致，避免混搭导致的原生 Android 启动崩溃。

## 📥 下载

前往 [**Releases**](../../releases)：

| 文件 | 说明 |
|---|---|
| `MiniLuppyaZH-1.5-sort.apk` | 安卓**原生版**（含新增「分类排序」小游戏 + 全部官方 12-06 新功能 + 简中汉化，`versionName=1.5`，约 90 MB）**← 最新** |
| `MiniLuppyaZH-1.5-sort.exe` | Windows 单文件（Node SEA 内嵌含新增小游戏的全部资源，172 MB，双击即玩）**← 最新** |
| `MiniLuppyaZH-1.5.apk` | 上一稳定版（无分类排序小游戏，约 86 MB） |
| `MiniLuppyaZH-1.5.exe` | 上一稳定版 Windows 单文件（176 MB） |
| `MiniLuppyaZH-1.5-webview.apk` | 安卓 WebView 外壳版（备用，兼容性兜底） |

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

汉化改动涉及 4 个脚本（`lang.gd`、`launch_look.gd`、`main.gd`、`lang_text_zh.gd`）+ 1 个字体（ZCOOL 快乐体）+ 3 张重制精灵图（`sprites/friend_bomber|friend_hamster|friend_scarecrow.png`），重放成本很低。

`main.gd` 里另有本汉化版新增的 UI：设置面板的「新手教程」「排行装饰」两份说明文档（`DOC_LINES`）、「汉化项目 · 检查更新」按钮（`REPO_URL` → 本仓库）、以及制作人员里的「简体中文汉化 / amotx」。

## 版本历史

| 版本 | 官方基线 | 说明 |
|---|---|---|
| **1.5-sort** | 2026-12-06 / 1.5 | 跟进官方新增第 7 个小游戏「分类排序」，双端全量汉化；修复原生端 sparsepck/字节码导致的启动崩溃；恢复系统状态栏显示；排行榜与游戏码改走国内中继；补齐「设备同步」等弹窗文案。**2026-12-07 复查补齐 206 条**（周商店「누름 · 도와줘 ×3」等档位、离线收益横幅、周露帕说明弹窗），词典达 **1925 条**；并把 3 张烤入韩文「와작와작」的精灵图原位重制为中文「啊呜啊呜」 |
| **1.5** | 2026-12-04 / 1.5 | 全量简中汉化（1490 条）+ 可爱字体 + 本地化细节；功能与官方 1.5 完全一致。**版本号与官方对齐、APK 回归原生稳定脚本集，修复闪退与误报更新弹窗；不含打地鼠** |
| v8.0 | 2026-12-04 / 1.5 | 同上内容，旧的自建编号（已并入 1.5） |
| v7.0 | 2026-11-30 | 七小游戏版（打地鼠），已拆分至 [mini-luppya-whack](https://github.com/amo-tx/mini-luppya-whack) |
| v1.1.2 | 2026-12-03 | 全量汉化（1465 条）+ 状态栏修复 + 排行榜中继 |
| v1.0 | 2026-11-30 | 首次汉化 |

## 免责声明

非官方汉化，仅供学习交流。游戏版权归原作者 lupa_lupa 所有，美术归 Monyami 所有。
