# 源码与资源

本目录只保存汉化涉及的 6 个脚本和生成资源，不需要把整个反编译工程上传到仓库。

## 文件

- `Startext.as`：中英混排点阵文本渲染器。保留原版 `*RRGGBB` 换色和测宽接口，新增 12×12 中文字模支持。
- `Main.as`：本地化右键菜单、窗口标题、隐藏版本信息。
- `Limbo.as`：局内提示、家园十组诗句与终局文字墙。
- `Limbo_Menu_First.as`：主菜单两首开场诗与操作说明。
- `Limbo_Menu.as`：终局 / 重置提示和制作人员署名。
- `Limbo_Idle.as`：待机提示。
- `assets/94_Startext_FONT_original.png`：原版 80×60、8×12 英文点阵图，只用于重建合并图集。
- `assets/94_Startext_FONT_zh.png`：生成的 120×516 合并点阵图（10 列 × 12px 单元）。
- `assets/glyph_map.json`：字形顺序、图集尺寸和字体来源元数据。
- `build_assets.py`：收集文本中的非 ASCII 字符，渲染中文并生成图集。
- `preview_text.py`：按 `Startext` 的步进规则生成离线排版校样。

## 生成资源

```powershell
python .\build_assets.py
python .\preview_text.py
```

`build_assets.py` 会就地更新 `Startext.as` 的 `CJK_GLYPHS` 常量与 `assets/` 下的图集。`preview_text.py` 的输出位于 `preview/`，该目录已在 `.gitignore` 中忽略。

字形渲染参数：

```text
字体：../fonts/fusion-pixel-12px-proportional-zh_hans.ttf
大小：12px
基线偏移：y = -3
加粗：与向右平移 1px 的字模逐像素取并集
颜色：纯白不透明，由游戏运行时的 *RRGGBB 着色
```

## 重新编译 SWF

需要原始 Steam 版 SWF、JPEXS Free Flash Decompiler 26.6.0 和 Java 17。把本目录的 6 个 `.as` 文件复制到临时目录，然后执行：

```powershell
java -Djava.awt.headless=true -Dfile.encoding=UTF-8 -Xmx2g -jar ffdec.jar `
  -air -importScript "原版.swf" "build-scripts.swf" "临时脚本目录"

java -Djava.awt.headless=true -Dfile.encoding=UTF-8 -Xmx2g -jar ffdec.jar `
  -replace "build-scripts.swf" "Starseed Pilgrim.swf" 94 `
  "assets\94_Startext_FONT_zh.png" lossless2
```

不要对整份反编译源码执行批量导入。原版部分第三方库的默认参数无法被 FFDec 重新编译，只应导入本目录中实际修改过的 6 个类。

## 文本布局约定

- ASCII 字符步进 8px，非 ASCII 字符步进 12px。
- `*` 后跟 6 位十六进制颜色，颜色控制本身不占宽度。
- 全角空格 U+3000 是 12px 占位符，用于终局逐字显现时保持已出现字符的位置。
- 换行仍由各个 `Startext` 实体的坐标决定；`widthOfString()` 返回含 1px 尾边距的宽度，原版居中逻辑继续适用。

