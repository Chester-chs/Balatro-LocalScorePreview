# 小丑牌预估得分 · Local Score Preview

[English](README.md) · **简体中文**

选好手牌，左侧计分栏就会在筹码和倍率下方显示两行预估。**本次出牌得分**是所选手牌预计能拿到的分数，**出牌后总分**是加上这一手后，本回合预计达到的分数。

截图里本回合已经拿了 16 分，这一手预计拿 9,590 分，出牌后总分就是 **9,606**。

![游戏截图，左侧显示本次出牌得分 9,590，出牌后总分 9,606](docs/score-preview.png)

## 安装

适用于 Windows Steam 版《小丑牌》`1.0.1o-FULL`，使用 Lovely `0.10.0` 即可。

1. 退出游戏。如果还没安装 Lovely，下载它的 Windows x86_64 压缩包。在 Steam 库里右键《小丑牌》，选择「管理 → 浏览本地文件」，把压缩包里的 `winmm.dll` 放到 `Balatro.exe` 旁边。[Lovely 官方下载](https://github.com/ethangreen-dev/lovely-injector/releases/tag/v0.10.0)
2. 下载中文说明版，将里面的整个 `LocalScorePreview` 文件夹解压到 `%APPDATA%\Balatro\Mods`。如果还没有 `Mods` 文件夹，先建一个。解压后应能找到 `%APPDATA%\Balatro\Mods\LocalScorePreview\lovely.toml`。[下载中文说明版](https://github.com/Chester-chs/Balatro-LocalScorePreview/releases/download/v1.0.1/LocalScorePreview-1.0.1-zh-CN.zip)
3. 从 Steam 启动游戏，进入一局并选牌。想隐藏 Lovely 的黑色日志窗口，可以在游戏「属性 → 通用 → 启动选项」中添加 `--disable-console`。

## 游戏内表现

- 两行数字随选牌更新。没有选牌或遇到盖着的牌时显示短横线。
- 发牌和计分动画保持原速。Steam 成就沿用原版解锁规则。
- 预估面向原版牌组和小丑牌，复杂组合的实际得分可能有差异。
- 安装包有中、英文两种说明，任选一个安装即可。游戏内标签跟随《小丑牌》的语言设置，支持简体中文、繁体中文和英文。英文界面的两行是 **Hand score** 和 **Total after play**。

## 源码与致谢

项目按 GPL-3.0 发布。左侧计分栏集成在 `LocalScorePreview/preview.lua`。计分引擎来自 Divvy C. 及其贡献者的 Balatro Simulation，采用 Wangy-szu 在 FinalScorePreview 中适配的版本。[Divvy 的计分引擎](https://github.com/DivvyCr/Balatro-Simulation) · [FinalScorePreview](https://github.com/Wangy-szu/FinalScorePreview) · [第三方声明](LocalScorePreview/THIRD_PARTY_NOTICES.md) · [许可证](LICENSE)
