# 官方基线记录（BASELINE）

> 汉化工程的"本地基线"以本文件为准，**不要**用 `zh/project/scripts/rank.gd` 的 `const VERSION`
> 判断新旧——那里刻意写成 `2099-12-31` 以压掉游戏内误报的「有新版本了！」弹窗（见 release body）。

| 项 | 值 |
|---|---|
| 官方 /version `latest` | **2026-12-04** |
| 官方 /version `name` | **1.5** |
| 汉化版本号 / 产物命名 | `1.5` → `MiniLuppyaZH-1.5.exe` / `.apk`，Release tag `v1.5` |
| APK 清单 | versionName=`1.5`，versionCode=`1005` |
| 记录时间 | 2026-12-07（版本检查自动化） |

## 基线文件指纹

| 文件 | 大小 | MD5 |
|---|---|---|
| `official/official_android_real.zip` | 87,793,589 | `4e0afc87ace53536dcf763e9181f4093` |
| `official/web/index.pck` | 42,410,048 | `8f0764e4a33fce56f62c62e3bab059b6` |
| `official/web/index.html` | — | `7e965d82f71cb4d967bbd201af37288a` |

## 官方公告（note.en）

> This is the last update! Big gifts are waiting
> From now on, the game will update automatically
> Please copy your recovery code in Settings first

即 1.5 之后官方转为**内置补丁自动更新**（`patch_boot.gd`，RSA 验签），后续不再发整包。
仍建议每次检查 `/version`，但补丁层面无需跟。
