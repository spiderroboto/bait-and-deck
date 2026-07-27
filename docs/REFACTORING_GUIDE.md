# 🎣 Bait and Deck - Code Refactoring Guide

## Overview

The codebase has been refactored for **maintainability**, **scalability**, and **ease of expansion**. The new architecture uses:

- **Event-driven communication** (EventBus) for decoupled systems
- **Data-driven card system** (CardData) for easy card addition
- **Centralized constants** (Constants.gd) for game balance
- **Centralized audio** (AudioManager.gd) for sound effects and music

---

## Architecture Overview

### Core Systems

1. **Global.gd** - Game state and upgrade management
   - Tracks points, upgrades, and computed stats
   - Manages card definitions (easy to add new cards!)
   - Emits events for other systems

2. **EventBus.gd** - Event-driven communication
   - Decouples game systems
   - Signals: `fish_caught`, `upgrade_purchased`, `game_over`, `play_sfx`, `play_music`
   - Usage: `EventBus.signal_name.emit(args)`

3. **Constants.gd** - All magic numbers in one place
   - Game balance values
   - Export to adjust difficulty without touching code

4. **AudioManager.gd** - Sound and music management
   - Plays SFX and music from `res://assets/sfx/` and `res://assets/music/`
   - Listens to EventBus for audio events
   - Supports fade in/out for music

### Game Scripts

5. **card.gd** - Upgrade card UI
   - Uses CardData to define cards
   - Connects to EventBus for updates

6. **fish.gd** - Fish behavior
   - Spawns with random speeds
   - Emits `fish_caught` event on hook collision
   - Auto-calculates payout based on multiplier

7. **hook.gd** - Player controller and line drawing
   - Emits `game_over` event
   - Uses Constants for all values

8. **sea.gd** - Fish spawning manager
   - **NEW**: Automatically spawns fish based on upgrade level
   - Adjusts spawn rate from fish_spawn_modifier

9. **dock.gd** - Main UI
   - Listens to EventBus for updates
   - Shows popup messages

10. **title.gd** - Title screen
    - Plays background music

---

## 🚀 How to Expand

### Add a New Upgrade Card

In `Global.gd`, add to the `card_definitions` array:

```gdscript
CardData.new(
    4,                          # Card ID (unique)
    "Speed Boost",              # Display name
    "Move faster",              # Description
    "⚡",                        # Emoji icon
    "speed",                    # Bonus type
    30                          # Bonus amount
)
```

Then in `Global.buy_upgrade()`, handle the new bonus_type:

```gdscript
"speed":
    hook_speed += card.bonus_amount
```

**That's it!** The UI will automatically display the new card.

### Add Sound Effects

1. Place audio file in `res://assets/sfx/` (e.g., `catch.ogg`)
2. In your script, emit the event:

```gdscript
EventBus.play_sfx.emit("catch", 0.0)  # sound_name, volume_db
```

The AudioManager will automatically find and play it!

### Add Background Music

1. Place audio file in `res://assets/music/` (e.g., `gameplay.ogg`)
2. Emit the event:

```gdscript
EventBus.play_music.emit("gameplay", true)  # music_name, fade_in
```

### Adjust Game Balance

Edit `Constants.gd`:

```gdscript
const FISH_MIN_SPEED: float = 50.0      # Slower fish = easier
const HOOK_SPEED: float = 230.0          # Player movement speed
const CARD_BASE_COST: int = 3            # Starting upgrade cost
```

Changes instantly affect the game!

### Add New Game Features

Use the EventBus pattern:

```gdscript
# In EventBus.gd, add new signal:
signal combo_achieved(combo_count: int)

# In your script, emit it:
EventBus.combo_achieved.emit(5)

# In another script, listen:
EventBus.combo_achieved.connect(_on_combo)
func _on_combo(count: int):
    print("Combo of %d!" % count)
```

---

## 📁 File Structure

```
scripts/
  ├── Constants.gd          ← Game balance values
  ├── EventBus.gd           ← Event system
  ├── AudioManager.gd       ← Sound & music
  ├── CardData.gd           ← Card definition class
  ├── Global.gd             ← Game state & upgrades
  ├── card.gd               ← Card UI
  ├── fish.gd               ← Fish behavior
  ├── hook.gd               ← Player controller
  ├── sea.gd                ← Fish spawning
  ├── dock.gd               ← Main UI
  ├── title.gd              ← Title screen
  └── line.gd               ← (Empty, for future use)
```

---

## 🔧 Setup Instructions

### Autoload Requirements

Add these singletons to your `project.godot`:

```ini
[autoload]
EventBus="res://scripts/EventBus.gd"
Global="res://scripts/Global.gd"
AudioManager="res://scripts/AudioManager.gd"
Constants="res://scripts/Constants.gd"
```

Or in VS Code at runtime, the systems will auto-register themselves.

### Audio Bus Setup

In Godot's Audio Mixer, create buses:
- `SFX` (for sound effects)
- `Music` (for background music)

If not present, AudioManager will use the master bus.

---

## 📝 Common Tasks

### Change spawn rate
`Constants.FISH_MIN_SPEED` and `Constants.FISH_MAX_SPEED`

### Change line length
`Global.max_line_length` (initialized at 1500.0)

### Show debug output
All major events print to console:
```
[Global] Upgrade 1 purchased!
[AudioManager] SFX not found: res://assets/sfx/catch.ogg
```

### Listen to game events
```gdscript
func _ready():
    EventBus.fish_caught.connect(_on_fish_caught)
    EventBus.game_over.connect(_on_game_over)

func _on_fish_caught(payout: int):
    print("Got %d points!" % payout)
```

---

## 🎯 Future Expansion Ideas

- **Combo system**: Track consecutive catches, emit combo event
- **Power-ups**: Fish worth more, temporary speed boost
- **Achievements**: Track stats, unlock badges
- **Leaderboard**: Save high scores
- **More cards**: Hook size, line elasticity, fish attraction
- **Mini-games**: Patterns to catch more fish
- **Visual effects**: Particle explosions on catch
- **Mobile support**: Touch controls

All can be added without modifying core systems, using EventBus!

---

## 🐛 Debugging Tips

Enable `print()` output to console:
1. Godot editor → Output → DebugMonitor
2. Check for `[SystemName]` prefixes in logs

Use Constants.gd to quickly test balance changes without restarting.

All major systems log what they're doing for easy troubleshooting.

---

**Happy coding! 🚀**
