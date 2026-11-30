# 迷你露帕世界 · 中文汉化版 🍠

<p align="center">
  <img src="docs/images/hub.jpg" width="270" alt="主界面"/>
  <img src="docs/images/title.jpg" width="270" alt="标题界面"/>
  <img src="docs/images/games.jpg" width="270" alt="小游戏列表"/>
</p>

> 鸣潮同人放置游戏《迷你露帕世界》（원작：걸어올라 / Mini Luppya World）的**非官方全量中文汉化**。
> 支持 **Android APK / Windows 单文件 EXE / Web** 三端，并内置国内可直连的排行榜中继方案。

[![Release](https://img.shields.io/badge/下载-Release-green)](../../releases)
![Engine](https://img.shields.io/badge/Godot-4.7.2-blue)
![Platform](https://img.shields.io/badge/平台-Android%20%7C%20Windows%20%7C%20Web-orange)

## ✨ 特性

- **全量汉化**：1465 条词条与官方英文版对齐，覆盖主界面、签到、成就、排行榜、Boss、礼包与全部 6 个小游戏；数字单位本地化为「万/亿」
- **国内可联网**：官方排行榜服务器（Cloudflare Workers）在国内被 SNI 阻断，本项目提供部署在境外 VPS 上的 Python 中继（`relay/rank_relay.py`，白名单透传 20 条路由），客户端开箱即用
- **单文件 EXE**：Windows 版基于 Node SEA 把 Web 运行时（html/js/wasm/pck）全部内嵌进一个 exe，双击即玩，无黑框窗口
- **状态栏修复**：引擎默认沉浸模式会在 HyperOS 上把状态栏永久隐藏，已通过字节码补丁让系统栏全程保持显示（详见 `build-1.1/patch_statusbar.py`）
- **打地鼠小游戏**：`打地鼠/` 目录内含独立衍生的视频探头打地鼠游戏（Web / EXE / APK 三端同源）

## 📥 下载

前往 [**Releases**](../../releases) 页面获取：

| 文件 | 说明 |
|---|---|
| `MiniLuppyaZH-1.1.2.apk` | 安卓版（官方 2026-12-03 全量汉化 + 状态栏修复 + 中继联网） |
| `MiniLuppyaZH-1.1.1.exe` | Windows 单文件版（与 APK 同一版本游戏数据） |
| `WhackAMonyami-1.0.apk` | 打地鼠小游戏（安卓） |

> 与旧版本同包名，安装新版前需先卸载旧包。云存档走恢复码，换设备可无损迁移。

## 🗂 目录结构

```
├── relay/              # 排行榜中继服务（Python，白名单路由透传）
├── build-1.1/          # PC EXE 构建：SEA 配置、本地服务、APK 重打包/签名/状态栏补丁脚本
├── apkbuild/           # APK 打包脚手架（manifest / build_apk.py）
├── official/           # 官方包基线与重签工具（keystore 不入库）
├── itch-game/          # Web 汉化工程与词条提取脚本
├── zh-game/            # Web 版成品运行时
├── 打地鼠/             # 衍生小游戏（视频探头打地鼠，三端同源）
├── dist/               # 各版本成品（EXE 超 GitHub 限制不入库，见 Release）
└── docs/               # 项目图片
```

## 🔨 构建概要

- 游戏数据：从反编译工程导出 `index.pck`（Godot 4.7.2 `--export-pack Web`），APK 与 EXE 共用同一份包，保证两端版本一致
- APK：替换 `assets/scripts/*.gdc` → zipalign → apksigner 重签
- EXE：Node SEA（`sea-config.json`）+ postject 注入 + PE 子系统改 GUI（去控制台黑框）
- 中继：`relay/rank_relay.py` 白名单透传，详见 `relay/DEPLOY.md`

## ⚠️ 免责声明

本项目为**同人非官方汉化**，仅供学习交流使用。游戏原始素材、美术与程序版权归原作官方及原作者所有；请支持官方版本。汉化包不含任何付费内容修改。
