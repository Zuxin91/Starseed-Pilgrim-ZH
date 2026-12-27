# 星种朝圣者 · 简体中文汉化

**Starseed Pilgrim — Simplified Chinese Fan Localization**

> 为 Droqen 的像素诗篇《Starseed Pilgrim》制作的非官方简体中文补丁。  
> 适配 Steam / Adobe AIR 1.0 版（游戏内版本信息：`updated: apr 08 2013`）。

![汉化后的游戏主菜单](docs/images/main-menu.png)

## 简介

《星种朝圣者》是一款把平台跳跃、种植与碎片化叙事藏在一起的老游戏：天空正在死去，玩家要用星种在黑暗中生长出道路，也在家园里一点点拼回十段残缺的诗。

本仓库提供完整、可恢复的简体中文汉化：

- `release/Starseed Pilgrim.swf`：可以直接替换使用的正式中文补丁。
- `release/星种朝圣者_汉化补丁_v1.0.0.zip`：面向玩家的发布压缩包，内含中文补丁、使用说明和字体许可。
- `source/`：汉化后的 ActionScript 源码、点阵字库资源、构建与排版校验脚本。
- `docs/`：实机截图与排版校样。
- `fonts/`：重建字库所需的 Fusion Pixel Font 字体及 OFL 许可。

## 汉化内容

| 位置 | 内容 |
| --- | --- |
| 窗口与菜单 | 中文窗口标题、右键菜单（色盲模式、缩放、全屏 / 窗口切换）、待机提示 |
| 主菜单 | 两首开场诗、制作人员署名、方向键操作说明 |
| 局内提示 | “轻触 space 让种子生长”、“你永远以家为归途”、“按住 h，便会迷失归途” |
| 家园诗句 | 十组碎片诗的全部基础诗句、集齐星星后追加的诗句，以及隐藏的试玩文案 |
| 终局 | 渐进显现的三行警告、四角竖排词“忘记 / 谎言”“真相 / 泯灭”、整块“无知即是福”文字墙 |
| 彩蛋 | 成就提示与 F1 隐藏版本信息 |

保留原样的部分：

- 开发者姓名保留拉丁字母原文，如 `droqen`、`renton`、`ryan roth`。
- 原有英文像素字体继续负责拉丁字母、数字、标点和方向箭头。
- 没有修改游戏图片、音乐、音效、关卡布局、可执行文件或存档格式。

## 获取与安装

请先拥有并安装正版《Starseed Pilgrim》。本仓库不包含游戏安装程序或 `Starseed Pilgrim.exe`。

只想下载一个整包时，可以直接取 [release/星种朝圣者_汉化补丁_v1.0.0.zip](release/星种朝圣者_汉化补丁_v1.0.0.zip)，解压后按包内 `使用说明.txt` 操作。

### 方式一：手动替换

1. 完全关闭游戏。
2. 将 `release/Starseed Pilgrim.swf` 复制到游戏安装目录，覆盖同名文件。  
   Steam 默认路径通常是：
   `Steam\steamapps\common\Starseed Pilgrim\`
3. 正常启动游戏。窗口标题应显示 **星种朝圣者**，进入主菜单即可看到中文。

### 方式二：使用安装脚本

仓库就在游戏目录下时：

```powershell
powershell -ExecutionPolicy Bypass -File ".\tools\install.ps1"
```

仓库放在别处时，显式指定游戏目录：

```powershell
powershell -ExecutionPolicy Bypass -File ".\tools\install.ps1" -GameDir "D:\SteamLibrary\steamapps\common\Starseed Pilgrim"
```

脚本会寻找 `Starseed Pilgrim.exe`，并自动备份识别到的英文原版 SWF 到本地 `backup/`（该目录已写入 `.gitignore`）。

### 恢复英文原版

```powershell
powershell -ExecutionPolicy Bypass -File ".\tools\restore.ps1"
```

也可以手动把原版 `Starseed Pilgrim.swf` 覆盖回去，或在 Steam 中执行“验证游戏文件完整性”。  
注意：Steam 验证会重新下载英文原版；再次运行 `tools\install.ps1` 即可恢复汉化。

## 效果预览

| 主菜单 | 局内提示（测试存档） |
| --- | --- |
| <img src="docs/images/main-menu.png" width="430" alt="中文主菜单"> | <img src="docs/images/in-game-prompts.png" width="430" alt="中文局内提示"> |

终局文字墙的排版校样（全收集状态，深色字与灰色字对应原版的两种状态）：

<img src="docs/images/ending-wall-full.png" width="640" alt="终局文字墙全收集排版校样">

更多校样：

- [未完成状态的文字墙](docs/images/ending-wall-incomplete.png)
- [诗句排版校样 0–3](docs/images/poems-0-3.png)
- [诗句排版校样 4–9](docs/images/poems-4-9.png)
- [全收集终局的游戏内截图（调试存档）](docs/images/ending-in-game.png)

## 项目结构

```text
.
├─ README.md
├─ NOTICE.md
├─ release/
│  ├─ Starseed Pilgrim.swf          # 正式中文补丁
│  ├─ 星种朝圣者_汉化补丁_v1.0.0.zip  # 发布用整包
│  ├─ 使用说明.txt
│  └─ SHA256SUMS.txt
├─ source/
│  ├─ Main.as                       # 右键菜单、窗口标题、隐藏版本信息
│  ├─ Startext.as                   # 中英混排点阵文字渲染器
│  ├─ Limbo*.as                     # 主菜单、提示、十段诗、终局
│  ├─ build_assets.py               # 生成中文点阵图集
│  ├─ preview_text.py               # 离线排版校样
│  └─ assets/
│     ├─ 94_Startext_FONT_zh.png    # 120×516 合并点阵图集
│     ├─ glyph_map.json
│     └─ 94_Startext_FONT_original.png
├─ fonts/
│  ├─ fusion-pixel-12px-proportional-zh_hans.ttf
│  └─ OFL.txt
├─ tools/
│  ├─ install.ps1
│  └─ restore.ps1
└─ docs/images/
```

## 技术说明

### 1. 让中文进入原版像素渲染器

原版 `Startext` 只认识一张 80×60 的 8×12 英文点阵图，字符集固定为大写字母、数字、少量标点与 `RULD` 方向箭头，因此无法直接显示汉字。

汉化版做了三件事：

1. **扩大图集**：保留原有 50 个 8×12 英文字形，把它们放进 12×12 的单元；后面追加 374 个非 ASCII 字形，生成 120×516 的新图集。
2. **12px 中文点阵**：使用 [Fusion Pixel Font](https://github.com/TakWolf/fusion-pixel-font) 的 12px 简体中文比例字体渲染字模，并做横向 1px 加粗，让较细的中文笔画在视觉重量上接近原版厚重的英文像素字。
3. **改写排版引擎**：ASCII 继续按 8px 步进，中文按 12px 步进；同时保留原版 `*RRGGBB` 行内换色、文本测宽、居中和颜色缓存接口。字形在构建时已烘进 SWF，运行时不依赖系统字体。

### 2. 诗句的双栏与终局文字墙

- 第 5 组诗保留原版“左句 + 右列关键词”的双栏结构，并针对中文宽度重新计算了列位置。
- 终局文字墙按原版轮廓重排为 14 行：首尾行各 13 字、中间行 14–15 字，右侧对齐，保留未完成 / 全收集两种状态。
- 四角词改为竖排“忘记 / 谎言”与“真相 / 泯灭”，对应原版的 *forget the lie / the truth dies*。
- 全收集前的提示仍由十颗星逐字解锁；缺失部分用全角空格占位，所以已出现的字不会随收集进度漂移。

### 3. 适配范围

- 只修改 `Starseed Pilgrim.swf`，不修改 `Starseed Pilgrim.exe`。
- 适用于 Steam / Adobe AIR 1.0 原版 SWF；其它移植版或重打包版本未测试。
- 已实机确认：正式补丁启动、中文窗口标题、主菜单全部中文。
- 已用测试存档确认：局内提示、家园第 0 组诗句、全收集终局在游戏内正常渲染。
- 已离线校样：其余诗句、双栏、终局与未完成状态。
- 右键菜单文本已编译替换，但未逐项截图验证；也没有完整手动通关一遍。

## 重建补丁

### 生成字库资源

需要 Python 3 与 Pillow：

```powershell
python .\source\build_assets.py
```

脚本会重新收集 `source/*.as` 中用到的全部非 ASCII 字符，更新 `Startext.as` 的 `CJK_GLYPHS` 常量，并重建 `source/assets/94_Startext_FONT_zh.png` 与 `glyph_map.json`。

可选的离线排版校样：

```powershell
python .\source\preview_text.py
```

### 重新编译 SWF

需要以下外部工具（仓库不打包它们）：

- 原始 Steam 版 `Starseed Pilgrim.swf`
- [JPEXS Free Flash Decompiler](https://github.com/jindrapetrik/jpexs-decompiler) 26.6.0
- Java 17（例如 Temurin JRE 17）

把下列 6 个脚本复制到一个临时目录：`Main.as`、`Startext.as`、`Limbo.as`、`Limbo_Menu.as`、`Limbo_Menu_First.as`、`Limbo_Idle.as`。其余样式和依赖保留在原版 SWF 中。

```powershell
$java = "C:\path\to\java.exe"
$ffdec = "C:\path\to\ffdec.jar"
$original = "C:\path\to\original\Starseed Pilgrim.swf"
$scripts = "C:\temp\changed-scripts"

& $java -Djava.awt.headless=true -Dfile.encoding=UTF-8 -Xmx2g -jar $ffdec `
  -air -importScript $original ".\build-scripts.swf" $scripts

& $java -Djava.awt.headless=true -Dfile.encoding=UTF-8 -Xmx2g -jar $ffdec `
  -replace ".\build-scripts.swf" ".\Starseed Pilgrim.swf" 94 `
  ".\source\assets\94_Startext_FONT_zh.png" lossless2
```

新 SWF 的 SHA-256 应为：

```text
449551E031B0377B3049667645FAA0868428035EA774627E77C90ED3547DCEB0
```

## 翻译摘录

| 原文 | 汉化 |
| --- | --- |
| starseed pilgrim, the sky is dying | 星种朝圣者，天空正在死去 |
| take its hand and take it flying | 牵起它的手，带它一起飞翔 |
| i broke our heart to keep the sky from coming apart | 我碎了我们的心，只为让这片天不致分崩离析 |
| i fell into dusk / my dreams were dust / abandoned by birds and sky | 我坠入暮色 / 我的梦化作尘埃 / 被飞鸟与天空遗弃 |
| run away from this place, from the truth we forgot: it will destroy you. | 快些远离这地方，我们早已遗忘的真相：它将毁灭你。 |
| ignorance is bliss. | 无知即是福。 |

翻译采用偏诗性的现代中文，同时尽量保留原文的短行、停顿、双关和冷峻的节奏。

## 致谢与声明

- 原版游戏：game by **droqen**，art by **renton**，sound design by **ryan roth**。请通过 Steam 购买正版支持作者。
- 中文字形：[Fusion Pixel Font](https://github.com/TakWolf/fusion-pixel-font)（TakWolf），SIL Open Font License 1.1，许可全文见 [fonts/OFL.txt](fonts/OFL.txt)。
- 反编译与重打包：[JPEXS Free Flash Decompiler](https://github.com/jindrapetrik/jpexs-decompiler)。
- 本项目是非官方的爱好者汉化，与原作者及发行方无关。原版游戏代码、名称、美术、音乐与文本的版权归各自权利人所有；补丁仅供已合法拥有游戏的玩家使用。完整声明见 [NOTICE.md](NOTICE.md)。
