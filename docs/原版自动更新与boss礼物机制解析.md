# 未汉化原版：自动更新 / Boss / 礼物机制解析

> 证据来源：`work/official_true.apk`（官方 1.5 真包）、`official/web/index.pck`（官方 Web 版）、
> `work/dec15b/rank.gd`（1.5 反编译）、`work/dec112b/rank.gd`（1.1.2 反编译）、
> `zh/project/scripts/{patch_boot,boss,rank,main,tuning}.gd`（当前汉化主线源码）。
> 核验日期：2026-12-02。全程未对设备执行任何 adb 操作。

---

## 一、未汉化原版有没有自动更新？

**结论：分平台。Web/PC 版有真正的热更新，Android 版没有。**

| 平台 | 自动更新 | 证据 |
|---|---|---|
| Web / PC | **有** | 官方 `index.pck` 内确认存在 `patch_boot.gdc`（偏移 37378877）及 `patch_boot` 字符串 |
| Android 1.5 真包 | **没有** | `work/official_true.apk` 共 586 项、18 个脚本，无任何 `patch*` 脚本；脚本清单里只有 backup/cling/dig/gazua/goguma_door/goguma_trip/jar/lang/lang_text/lang_text_ja/launch_look/licenses/main/rank/sound/touch_keys/tower/tuning |

### 官方热更新机制（patch_boot.gd，Web/PC 用）

- 启动入口先跑 `patch_boot`，再加载 `res://scenes/main.tscn`。
- 拉取 `https://mini-luppya-rank.febrero0713.workers.dev/patches/list.json`，按 `{平台}_{版本号}`（如 `apk_1.5` / `pc_1.5`）取条目。
- 条目必须含 `n / size / sha256 / sig / url`；下载 PCK（上限 25MB）后三重校验：
  1. URL 必须以 `/patches/` 开头且不含 `..`；
  2. RSA 公钥验签（`minilupya-patch|n|build|plat|size|sha256` 的 SHA256）；
  3. SHA256 与声明一致。
- 通过后 `load_resource_pack(path, true)` 热加载，`confirm()` 在退出/暂停时确认；连续 2 次启动失败自动回滚（`tries >= 2` 触发 `_drop`）。

### 汉化主线为什么没有

`zh/project/scripts/patch_boot.gd` 源码虽在，但三重保险确保它不生效：
1. `_ready()` 里 `if OS.has_feature("web") or OS.has_feature("android"): _finish(); return` —— 原生直接跳过；
2. 全项目无任何脚本调用 `patch_boot`；
3. 发布包 `MiniLuppyaZH-1.5-noupdate.apk` 内无 patch 相关文件。

屏蔽理由：① 官方补丁会覆盖汉化注入的脚本/字体；② 原生 GLES3 下那个更新界面会卡在米色空白页。

### “更新提示”的真身：不是热更新，是版本日期弹窗

`rank.check_version()` 拿服务器 `/version` 的 `latest` 与本地 `VERSION` 做**字符串比较**：
```gdscript
outdated = status == 200 and latest.length() == VERSION.length() and latest > VERSION
```
版本号是日期格式。实测反编译版本：
- 官方 1.5 真包：`VERSION = "2026-12-02"`（就是今天）
- 1.1.2 反编译：`VERSION = "2026-12-03"`
- 汉化主线：`VERSION = "2099-12-31"`（人为屏蔽误报）

`outdated == true` 时，`_gift_watch()` 把它伪装成一个“礼物弹窗”（`gift_win = {"kind": "update"}`），点确认打开 `rank.update_url`。**这就是你之前看到的更新提示，与热更新无关。**

---

## 二、Boss 机制详细解析

### 2.1 来源：不是 1.5 新增，是 1.1.2 基线自带的

| 版本 | boss.gdc | boss 贴图 | 说明 |
|---|---|---|---|
| 官方 1.5 真包 | ❌ 无 | ✅ 有（在 `goguma.pck`，1031 资源逐字节同 1.1.2） | 官方 1.5 砍掉了 boss 脚本，只留贴图 |
| 1.1.2 汉化包 | ✅ 有 | ✅ 有 | boss 玩法完整 |
| 当前汉化 1.5 | ✅ 有（保留 1.1.2 基线） | ✅ 有 | 我们保住了官方砍掉的玩法 |

`zh/project/scripts/boss.gd` 共 447 行，是完整实现。

### 2.2 数据结构（`boss.clean()` 清洗后的 info）

| 字段 | 含义 |
|---|---|
| `stage` | `call`（募集期）/ `hit`（讨伐期） |
| `need / given` | 募集目标 / 已募集量 |
| `hp / hit` | Boss 血量 / 已造成伤害 |
| `calm / caught` | 平息度 / 已捕获次数 |
| `people / givers / tappers` | 参与人数 / 捐赠榜 / 输出榜（各取前 3） |
| `me` | 自己的 give/tap 数值与排名 |
| `prizes` | 待领奖励（week/n/lumps/shields/rebirths） |
| `next` | 下一阶段的 need/hp |
| `ends` | 结束时间戳 |

### 2.3 两个阶段的玩法

**募集期（call）**——全体玩家共同“喂”Boss：
- 玩家通过 `give(amount)` 投喂，`give_wait` 先本地累加（乐观更新），`send_give()` 每批 POST `/boss_give`。
- 服务端返回 `used`（实际接受量），少收的部分 `m._boss_refund(n - used)` 退还玩家。
- `give_room()` 计算还能投多少：`ceil(need - given - give_wait - give_fly)`。
- 快速连点：`BOSS_GIVE_SMALL=0.01` / `BOSS_GIVE_BIG=0.1` 两个额度档。

**讨伐期（hit）**——全体玩家共同打：
- 每次点击 `tap()`：`taps += 1`，并累计 fever 槽。
- **Fever 机制**：每点一次 `fever_gauge += 1`，满 `BOSS_FEVER_FILL=500` 点触发 `fever_left = BOSS_FEVER_TIME=8` 秒，期间每次点击伤害 ×`BOSS_FEVER_MULT=5`。停手 `BOSS_FEVER_IDLE=0.6` 秒后槽以 `BOSS_FEVER_DRAIN=8`/秒衰减。
- 伤害还要乘狩猎加成 `(1 + m.boss_hunt())`。
- `flush()` 每 `BOSS_SEND_EVERY=10` 秒批量 POST `/boss_tap`，带 `taps / fever / since / calm / hunt`；网络失败则 `taps += n` 回滚重发。

### 2.4 Boss 数值（tuning.gd）

| 参数 | 值 | 含义 |
|---|---|---|
| `BOSS_FIRST_HP` | 30000 | 首只血量 |
| `BOSS_HP_MOST` | 2000000 | 血量上限 |
| `BOSS_GROW` | 1.5 | 每轮成长倍数 |
| `BOSS_EVERY` / `BOSS_EVERY_LATE` | 60 / 40 秒 | 出现间隔（后期更快） |
| `BOSS_SHIELD_AT` / `BOSS_REBIRTH_AT` | 5 / 10 | 防御券/重生相关阈值 |
| `BOSS_SPLIT_N` | 10 | 分裂阶段数 |

### 2.5 奖励与排行榜

- `claim()` POST `/boss_claim`（week + n），成功后 `m._boss_prize(got)` 发奖，奖励含地瓜块、防御券、重生券。
- `fetch_week()` GET `/boss_week`，按 `give`（贡献）和 `tap`（输出）两个维度出周榜，各取前 100。
- **Boss 画像**：服务端下发 16 位十六进制 `art` 哈希，客户端 GET `/boss_art?h=` 拉 PNG，校验签名头/尺寸/宽高比（≤2048、≤1.6 比例），缩放到 1024 存 `user://boss_art/`，最多保留 3 张，失败 60 秒内不重试。

---

## 三、礼物机制详细解析

### 3.1 三种礼物（`GIFT_KINDS`）

| kind | 名称 | 实际效果 |
|---|---|---|
| `rebirth` | 重生 1 次券 | `add_rebirth_tickets(amount)`；若重生已满则折算成重生点 |
| `week_food` | 本周地瓜 +N% | `gift_week_bonus += 0.1 × amount`，上限 `GIFT_WEEK_MOST=0.5`（+50%） |
| `shield` | 防御券 | `add_shields(amount)`；满仓部分折算成地瓜块 `_add_food(lumps × clear_food())` |

### 3.2 领取链路（rank.gd）

1. **触发时机**：
   - 游戏启动时 `rank.check_gifts()`（第 1129 行）；
   - 每次 App 回到前台（`NOTIFICATION_APPLICATION_RESUMED`）再查一次（第 931 行）。
   - 注意：`gift_time(delta)` 里有 `GIFT_EVERY=300` 秒的节流常量，但当前主线并未在 `_process` 中调用它，实际靠启动/前台恢复驱动。
2. **查询**：GET `/gifts?device=<设备ID>&ver=<VERSION>`。返回 `gifts` 数组，每项含 `id / kind / amount / note / note_en / note_ja`。
3. **过滤**：只认 `GIFT_KINDS` 三种 kind，`id` 必须是数字，且不在本地 `gifts_wait`（已领队列）里。
4. **逐个领取**：`_claim_next()` 逐个 POST `/claim`（device + id + ver），成功后写入 `data.gifts_wait` 并 `save_file()` 持久化到 `user://rank.json`。
5. **失败处理**：status 0 / 429 / ≥500 时中止本轮（下次再试）；其余 4xx 跳过该项继续下一个。

### 3.3 弹出与消费（main.gd `_gift_watch()`）

- 优先级：`update` 弹窗 > 礼物弹窗；且必须满足 `gift_shown()`（在主界面、无 Boss 战、无小游戏、无其他弹窗）。
- `_gift_watch()` 只在主循环末尾（第 19669 行）调用，即回到主界面时才弹。
- 领取时**立即生效并落盘**：`add_rebirth_tickets` / `gift_week_bonus` / `add_shields`，然后 `rank.gift_done(id)` 从等待队列移除，最后填入 `gift_win` 显示弹窗（含多语言 note）。
- 点 `gift_ok` 关闭；`kind == "update"` 时点确认会打开 `rank.update_url`。

### 3.4 如何触发（给你的实操答案）

礼物**不是游戏内行为触发的**，是**服务端按设备 ID 下发**的运营奖励。玩家侧能做的只有：
1. 保持联网，且 `rank.live = true`（非 dev 模式）；
2. 启动游戏或切回前台 → 自动 GET `/gifts` → 自动 POST `/claim`；
3. 回到主界面 → 自动弹窗展示已到账礼物。

想验证是否收到：看 `user://rank.json` 里的 `gifts_wait` 数组；或抓包看 `/gifts` 与 `/claim` 的响应。设备 ID 由 `rank.device()` 生成，换设备/清数据会变。

---

## 四、一句话总结

- **自动更新**：官方 Web/PC 版有 RSA 验签热更新；Android 版（含原版 1.5）没有。你看到的“更新提示”只是日期版本号比较弹窗，汉化版已用 `2099-12-31` 屏蔽。
- **Boss**：是 1.1.2 基线的玩法，官方 1.5 删了脚本只留贴图；我们的汉化 1.5 把它保住了。两阶段（募集 call / 讨伐 hit）+ Fever 五倍伤害 + 周榜 + 奖励。
- **礼物**：服务端按设备 ID 下发的三种运营奖励（重生券/本周地瓜加成/防御券），启动和回前台自动领取，回主界面弹窗展示，与游戏内操作无关。
