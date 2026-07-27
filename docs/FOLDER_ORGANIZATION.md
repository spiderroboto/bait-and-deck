# 📁 Project Folder Organization

## Folder Structure

```
bait-and-deck/
├── assets/
│   ├── button/              ← Button sprites
│   ├── music/               ← Background music (.ogg files)
│   ├── sfx/                 ← Sound effects (.ogg files)
│   └── l0_players*.png      ← Player assets
│
├── scripts/
│   ├── systems/             ← Core game systems (autoload singletons)
│   │   ├── Constants.gd
│   │   ├── EventBus.gd
│   │   ├── AudioManager.gd
│   │   └── CardData.gd
│   │
│   ├── managers/            ← Game state managers
│   │   └── Global.gd
│   │
│   ├── ui/                  ← UI scripts
│   │   ├── card.gd
│   │   ├── dock.gd
│   │   └── title.gd
│   │
│   ├── entities/            ← Game entity scripts
│   │   ├── fish.gd
│   │   ├── hook.gd
│   │   └── sea.gd
│   │
│   └── [Old scripts]        ← Original locations (can be kept or moved)
│
├── scenes/
│   ├── dock/
│   ├── entitys/
│   ├── sea/
│   ├── title/
│   └── ui/
│
├── docs/                    ← Documentation
│   ├── REFACTORING_GUIDE.md
│   ├── SETUP_CHECKLIST.md
│   ├── DEVELOPER_GUIDE.md
│   └── REFACTORING_SUMMARY.md
│
├── main/                    ← Main scene assets
├── systems/                 ← (Empty, can be used for future systems)
│
└── project.godot
```

## How to Organize Existing Scripts

### Option A: Move scripts to new folders (Recommended)

Move these files:
- `Constants.gd` → `scripts/systems/Constants.gd`
- `EventBus.gd` → `scripts/systems/EventBus.gd`
- `AudioManager.gd` → `scripts/systems/AudioManager.gd`
- `CardData.gd` → `scripts/systems/CardData.gd`
- `Global.gd` → `scripts/managers/Global.gd`
- `card.gd` → `scripts/ui/card.gd`
- `dock.gd` → `scripts/ui/dock.gd`
- `title.gd` → `scripts/ui/title.gd`
- `fish.gd` → `scripts/entities/fish.gd`
- `hook.gd` → `scripts/entities/hook.gd`
- `sea.gd` → `scripts/entities/sea.gd`

Then update `project.godot` autoload paths:
```ini
[autoload]
Constants="*res://scripts/systems/Constants.gd"
EventBus="*res://scripts/systems/EventBus.gd"
Global="*res://scripts/managers/Global.gd"
AudioManager="*res://scripts/systems/AudioManager.gd"
```

### Option B: Keep current locations

If you prefer to keep scripts in root `scripts/` folder, that's fine too. The folders are already created for future organization.

## Documentation Location

Move or copy these files to `docs/`:
- REFACTORING_GUIDE.md
- SETUP_CHECKLIST.md
- DEVELOPER_GUIDE.md
- REFACTORING_SUMMARY.md

## Where to Add Audio Files

- **Sound Effects** → `assets/sfx/` (catch.ogg, deny.ogg, etc.)
- **Background Music** → `assets/music/` (title.ogg, gameplay.ogg, etc.)

## Benefits of This Structure

✅ **Clear organization** - Easy to find scripts by category
✅ **Scalability** - Easy to add new systems, managers, UI, entities
✅ **Professional** - Industry-standard folder structure
✅ **Collaboration** - New developers understand the layout instantly
✅ **Maintenance** - Easy to refactor and update code

---

**Ready to organize?** You can move scripts manually or use a subagent if you need help with the refactoring!
