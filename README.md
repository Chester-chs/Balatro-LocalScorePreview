# Local Score Preview for Balatro

**English** · [简体中文](README.zh-CN.md)

Select cards to see two estimates beneath the chips and multiplier on the left. **Hand score** shows how many points the selected hand is expected to add. **Total after play** shows the round score you would reach by playing it.

In the screenshot, the round already has 16 points. The selected hand adds an estimated 9,590, bringing the projected total to **9,606**.

![Balatro's left panel with a hand score of 9,590 and a total after play of 9,606](docs/score-preview-en.png)

## Installation

Tested with the Windows Steam version of Balatro `1.0.1o-FULL` and Lovely `0.10.0`.

1. Close Balatro. If you need Lovely, download its Windows x86_64 archive. In your Steam library, right-click Balatro and choose **Manage → Browse local files**. Place `winmm.dll` from the archive next to `Balatro.exe`. [Download Lovely](https://github.com/ethangreen-dev/lovely-injector/releases/tag/v0.10.0)
2. Download the English package and extract its `LocalScorePreview` folder into `%APPDATA%\Balatro\Mods`. Create the `Mods` folder if needed. The resulting path should be `%APPDATA%\Balatro\Mods\LocalScorePreview\lovely.toml`. [Download the English package](https://github.com/Chester-chs/Balatro-LocalScorePreview/releases/download/v1.0.1/LocalScorePreview-1.0.1-en.zip)
3. Launch the game from Steam, enter a run and select a hand. To hide Lovely’s log window, add `--disable-console` under **Properties → General → Launch Options** in Steam.

## In play

- The estimates update as you select cards. Both rows show a dash when the selection is empty or a card is face down.
- Dealing and scoring animations run at their usual speed. Steam achievements follow the base game’s unlock rules.
- The simulator models vanilla cards and Jokers. Some combinations can score differently in play.
- Install either package. They contain the same mod with installation notes in English or Chinese. The in-game labels follow Balatro’s language setting and support English, Simplified Chinese and Traditional Chinese.

## Source and credits

Local Score Preview is licensed under GPL-3.0. The left-panel integration is in `LocalScorePreview/preview.lua`. The scoring engine comes from Divvy C. and the Balatro Simulation contributors, using Wangy-szu’s adaptation for FinalScorePreview. [Balatro Simulation](https://github.com/DivvyCr/Balatro-Simulation) · [FinalScorePreview](https://github.com/Wangy-szu/FinalScorePreview) · [Third-party notices](LocalScorePreview/THIRD_PARTY_NOTICES.md) · [License](LICENSE)
