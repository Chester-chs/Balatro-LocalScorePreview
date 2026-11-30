# Third-party notices

This mod vendors and modifies source code from **Divvy's Simulation for Balatro**:

- Project: https://github.com/DivvyCr/Balatro-Simulation
- Upstream commit: `271fa1bba35815fcd9b2cad4cb35976fe07376c6`
- Copyright: Divvy C. and project contributors
- License: GNU General Public License version 3

Vendored files are under `lib/DVSimulate`. Local changes include guaranteed state restoration on simulation errors, preservation of selected-card order, blind trigger restoration, and poker-hand context restoration.

The full GPL v3 license text is included in `LICENSE`.

Local Score Preview uses the Divvy simulation files as adapted by
[Wangy-szu/FinalScorePreview](https://github.com/Wangy-szu/FinalScorePreview)
at commit `3b6daaceb5059845494832223febb6a16195a3fc`. The local integration
keeps the simulator private to the Lovely patch and adds a preview row to
the game's HUD.
