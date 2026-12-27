# 版权与第三方声明

## 原版游戏

**Starseed Pilgrim** 是一款由 droqen 制作、renton 负责美术、ryan roth 负责声音设计的商业游戏。  
本项目是非官方的爱好者汉化，与原作者、发行方及 Valve / Steam 均无关联，也未获得其背书。

本仓库不包含：

- `Starseed Pilgrim.exe`
- 原版游戏安装程序或 Steam 清单
- 未修改的完整原版 SWF 备份
- 由本仓库分发的其他付费游戏内容

`release/Starseed Pilgrim.swf` 是针对已安装游戏的替换补丁，其中仍包含原版受版权保护的运行时代码与音频等资源。请只对已合法拥有的游戏使用它，不要把补丁当作独立游戏再分发或销售。

原版游戏、角色、名称、美术、音乐、音效及相关素材的一切权利归其各自权利人所有。

## 本项目的汉化贡献

本项目新增或改写的内容包括：

- 简体中文翻译文本与终局文字墙重排；
- `Startext.as` 的中英混排、中文测宽与字形图集支持；
- 由开源字体渲染得到的 `94_Startext_FONT_zh.png` 中文字模；
- 字库生成、离线校对、安装与恢复脚本及说明文档。

这些贡献不改变原版代码与素材的版权归属。除 `fonts/` 中明确附带 SIL Open Font License 的字体外，本仓库未另行声明一个覆盖全部文件的开放源代码许可证；如需再利用，请同时遵守原版游戏及字体的权利要求。

## 第三方组件

### Fusion Pixel Font

- 项目：<https://github.com/TakWolf/fusion-pixel-font>
- 作者：TakWolf
- 许可：SIL Open Font License 1.1
- 许可全文：`fonts/OFL.txt`

发布包中保留了完整的 OFL 许可与字体版权声明。

### JPEXS Free Flash Decompiler

- 项目：<https://github.com/jindrapetrik/jpexs-decompiler>
- 用途：反编译 ActionScript、导入修改后的脚本、替换字体资源并重新打包 SWF
- 许可：LGPL；仅作为构建工具使用，不随本仓库分发

### Python / Pillow

- 用途：生成中文字模图集和离线排版校样
- 仅作为构建依赖使用，不随本仓库分发

## 侵权处理

若权利人对本仓库的内容有异议，请通过仓库所在平台联系维护者；维护者会在核实后移除相关内容。

