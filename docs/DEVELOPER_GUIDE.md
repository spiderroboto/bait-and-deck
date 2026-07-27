# 🛠️ Developer's Quick Reference

## Adding Sound Effects

### Step 1: Add the audio file
- Place `.ogg` file in `res://assets/sfx/your_sound.ogg`

### Step 2: Emit the event
```gdscript
# Anywhere in your script
EventBus.play_sfx.emit("your_sound", 0.0)  # 0.0 dB = normal volume
EventBus.play_sfx.emit("catch", -5.0)      # -5 dB = quieter
EventBus.play_sfx.emit("upgrade", 5.0)     # +5 dB = louder
```

### Step 3: Done!
AudioManager automatically loads and plays it.

---

## Adding Background Music

### Step 1: Add the audio file
- Place `.ogg` file in `res://assets/music/your_music.ogg`

### Step 2: Emit the event
```gdscript
# Play immediately
EventBus.play_music.emit("your_music", false)

# Play with fade in (2 seconds)
EventBus.play_music.emit("your_music", true)
```

### Step 3: Stop music
```gdscript
EventBus.stop_music.emit(false)  # Stop immediately
EventBus.stop_music.emit(true)   # Fade out (2 seconds)
```

---

## Adding a New Upgrade Card

### Step 1: Add to Global.gd
```gdscript
var card_definitions: Array[CardData] = [
    # ... existing cards ...
    CardData.new(
        4,                    # Unique ID
        "My Upgrade",         # Display name
        "Does cool thing",    # Description
        "🌟",                 # Emoji icon
        "my_type",            # Bonus type
        10                    # Bonus amount
    ),
]
```

### Step 2: Handle bonus in Global.buy_upgrade()
```gdscript
match card.bonus_type:
    # ... existing types ...
    "my_type":
        # Apply your bonus
        my_stat += card.bonus_amount
```

### Step 3: Done!
The card will automatically appear in the UI (if 3 cards visible, replace one).

---

## Listening to Events

### Listen to fish caught
```gdscript
func _ready():
    EventBus.fish_caught.connect(_on_fish_caught)

func _on_fish_caught(payout: int):
    print("Earned %d points!" % payout)
    # Do something when fish is caught
```

### Listen to upgrade purchased
```gdscript
func _ready():
    EventBus.upgrade_purchased.connect(_on_upgrade)

func _on_upgrade(card_id: int, message: String):
    print("Upgrade %d: %s" % [card_id, message])
```

### Listen to game over
```gdscript
func _ready():
    EventBus.game_over.connect(_on_game_over)

func _on_game_over(reason: String):
    print("Game ended: %s" % reason)
    # Reset stuff, show game over screen, etc
```

### Listen to stats changed
```gdscript
func _ready():
    EventBus.stats_changed.connect(_update_ui)

func _update_ui():
    # Refresh any UI that shows Global values
    points_label.text = str(Global.points)
```

---

## Adjusting Game Balance

Edit `Constants.gd`:

```gdscript
# Fish settings
const FISH_MIN_SPEED: float = 50.0          # Slower = easier
const FISH_MAX_SPEED: float = 120.0         # Faster = harder
const FISH_CATCH_DISTANCE: float = 35.0     # Larger = easier to catch

# Hook settings
const HOOK_SPEED: float = 230.0             # Player move speed
const HOOK_ROTATION_SPEED: float = 3.0      # Rotation speed
const LINE_STRETCH_DISTANCE: float = 5.0    # Smoother line = 5.0

# Upgrade costs
const CARD_BASE_COST: int = 3               # Starting cost (doubles each level)
```

Changes take effect immediately - no restart needed!

---

## Common Patterns

### Emit a custom event
```gdscript
# In EventBus.gd, add:
signal combo_achieved(combo_count: int)

# In your script:
EventBus.combo_achieved.emit(5)

# In another script:
EventBus.combo_achieved.connect(_on_combo)
func _on_combo(count: int):
    print("Combo x%d!" % count)
```

### Get all cards
```gdscript
var all_cards = Global.get_all_cards()
for card in all_cards:
    print(card.name, " - ", card.description)
```

### Check upgrade level
```gdscript
var fish_level = Global.upgrade_levels[1]
print("Fish upgrade level: %d" % fish_level)
```

### Check upgrade cost
```gdscript
var next_cost = Global.upgrade_costs[1]
if Global.points >= next_cost:
    print("Can afford fish upgrade!")
```

---

## Debug Tips

### Check game state
```gdscript
print("Points: %d" % Global.points)
print("Max line: %d" % int(Global.max_line_length))
print("Fish spawner: +%d" % Global.fish_spawn_modifier)
print("Money multiplier: x%d" % Global.money_multiplier)
```

### Monitor events
```gdscript
# In _ready():
EventBus.fish_caught.connect(func(payout): print("[DEBUG] Fish: +%d" % payout))
EventBus.upgrade_purchased.connect(func(id, msg): print("[DEBUG] Upgrade: %s" % msg))
EventBus.game_over.connect(func(reason): print("[DEBUG] Game Over: %s" % reason))
```

### Test audio
```gdscript
# In _ready() temporarily:
EventBus.play_sfx.emit("catch", 0.0)
EventBus.play_music.emit("gameplay", false)

# Then remove before shipping!
```

---

## File Locations

```
scripts/
  └── All game scripts

scenes/
  ├── title/title.tscn          (Game menu)
  ├── dock/dock.tscn            (Upgrade menu)
  └── sea/sea.tscn              (Fishing gameplay)

assets/
  ├── sfx/                       (Sound effects .ogg files)
  └── music/                     (Background music .ogg files)
```

---

## Next Steps

1. ✅ Add sound effects to `assets/sfx/`
2. ✅ Add music to `assets/music/`
3. ✅ Add new upgrade cards
4. ✅ Implement combo system with new event
5. ✅ Add achievements with EventBus signals
6. ✅ Create visual effects on events

All possible without modifying core systems! 🚀
