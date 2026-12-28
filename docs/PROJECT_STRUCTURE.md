# Project Structure

The repository uses a feature-oriented structure. Directories are introduced as their systems are implemented; empty placeholder folders are intentionally not committed.

```text
PKSimulator-Android/
├── project.godot
├── README.md
├── .gitignore
├── scenes/
│   └── main.tscn
├── scripts/
│   └── main.gd
├── assets/
│   ├── characters/
│   ├── environment/
│   ├── ui/
│   ├── items/
│   └── audio/
├── data/
│   ├── trees/
│   ├── items/
│   └── economy/
├── systems/
│   ├── time/
│   ├── inventory/
│   ├── rubber_trees/
│   ├── economy/
│   └── save/
├── scenes/
│   ├── world/
│   ├── characters/
│   ├── interactables/
│   └── ui/
├── scripts/
│   ├── player/
│   ├── world/
│   └── ui/
├── docs/
└── android/
```

## Directory responsibilities

- `assets/`: imported art, audio, fonts, and other source assets.
- `data/`: tunable resource data, separated from gameplay code.
- `systems/`: reusable gameplay logic that should not depend on a specific screen.
- `scenes/`: Godot scenes and reusable scene compositions.
- `scripts/`: scene-attached behavior and presentation controllers.
- `docs/`: design decisions, technical notes, and development plans.
- `android/`: Android-specific notes and build support files, if needed.

## Architecture guidelines

1. Keep tree state and latex production in a data/system layer, not in UI scripts.
2. UI requests actions through signals or public methods; it should not mutate unrelated systems directly.
3. Use Resources or data files for balancing values such as yield, recovery time, and item prices.
4. Keep each rubber tree instance independent, with its own state and in-game timers.
5. Prefer small scenes with one clear responsibility.
6. Add directories when their first real file is ready rather than committing empty folders.
