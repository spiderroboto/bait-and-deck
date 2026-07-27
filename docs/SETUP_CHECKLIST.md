# 📋 Setup Checklist

## Godot Project Configuration

### 1. Add Autoload Singletons

In Godot editor:
- Go to `Project` → `Project Settings` → `Autoload` tab
- Add each script:

| Node Name   | Path                              |
|-------------|-----------------------------------|
| `Constants` | `res://scripts/Constants.gd`      |
| `EventBus`  | `res://scripts/EventBus.gd`       |
| `Global`    | `res://scripts/Global.gd`         |
| `AudioManager` | `res://scripts/AudioManager.gd` |

### 2. Create Audio Buses (Optional but Recommended)

In Godot editor:
- Open `AudioBusLayout` or right-click in bottom panel
- Create buses:
  - `SFX` (for sound effects)
  - `Music` (for background music)

If not created, AudioManager will use the Master bus.

### 3. Create Asset Directories

```
assets/
  ├── sfx/           ← Put .ogg sound effects here
  └── music/         ← Put .ogg background music here
```

### 4. Update Scene References

- **dock.tscn**: Ensure button is connected to `_on_go_fishing_pressed()`
- **title.tscn**: Ensure buttons are connected to:
  - `_on_start_pressed()`
  - `_on_settings_pressed()`
  - `_on_quit_pressed()`
  - `_on_close_settings_pressed()` (if settings panel)
  - `_on_back_pressed()`

### 5. Verify Card Setup in dock.tscn

Check that:
- `Cards/card1`, `card2`, `card3` exist
- Each has a `Control` script pointing to `card.gd`
- Each has child nodes:
  - `centertext` (Label for card text)
  - `debugnumber` (Label for card ID, can be hidden)
  - `Button` (for purchase)
- `upbox/line/limeamount/linenub` (Label for line length)
- `upbox/fish/fishamount/fishnub` (Label for points)

### 6. Verify Hook Setup in sea.tscn

Check that:
- Hook node has `hook.gd` script
- Hook has child: `Line2D` node
- Fish scene path: `res://scenes/entitys/fish.tscn`

### 7. Add Music/SFX Files

Create the directories if they don't exist:
```
assets/sfx/
  - catch.ogg          (Fish caught sound)
  - deny.ogg           (Cannot afford upgrade)
  - upgrade.ogg        (Upgrade purchased)
  - game_over.ogg      (Game over)

assets/music/
  - title.ogg          (Title screen music)
  - gameplay.ogg       (Fishing gameplay music)
  - dock.ogg           (Dock/upgrade menu music)
```

You can use silence if you don't have audio files yet - just create empty .ogg files.

---

## 🔍 Verification Steps

### Test in Editor

1. Run scene: `res://scenes/title/title.tscn`
   - Should see title screen
   - Check console: No error logs?

2. Press "Start" button
   - Should load dock scene
   - Check console: Stats displayed?

3. Press "Go Fishing" button
   - Should load sea scene
   - Fish should spawn and swim
   - Check console: Fish caught events?

4. Press "A"/"D" to rotate, "W"/"S" to move
   - Check console: Line collision working?

5. Catch a fish
   - Should see popup message
   - Check console: `[Global] Fish caught!`?

6. Click upgrade cards
   - Should show "Need X points" if insufficient
   - Should show upgrade message if successful
   - Check console: `[Global] Upgrade purchased!`?

### Debug Console Output

If all systems are working, you should see:

```
[EventBus] Ready
[Constants] Ready
[Global] Ready
[AudioManager] Ready
[Sea] Fish spawning...
[Global] Fish caught! Earned: +1 | Total: 1
[Global] Upgrade 1 purchased! Level: 2 | Points: -2 | Cost next: 6
```

If you see warnings like:
- `[AudioManager] SFX not found` → Create the audio files
- `[Sea] Fish scene not set!` → Check fish scene path

---

## 🚀 Quick Start

1. ✅ Add all 4 autoload scripts to Project Settings
2. ✅ Create `assets/sfx/` and `assets/music/` directories
3. ✅ Run the game!

Missing audio files? The system will print warnings but continue working.

---

## ❓ Troubleshooting

### "Global is not defined"
- Add `Global` to Autoload in Project Settings
- Restart editor

### Points don't increase when catching fish
- Check console for errors
- Verify `EventBus.fish_caught` signal is being emitted
- Check hook collision distance: `Constants.FISH_CATCH_DISTANCE`

### Upgrades not applying
- Check `Global.card_definitions` array
- Verify bonus_type matches the case in `buy_upgrade()`
- Check console for `[Global] Upgrade purchased!` log

### No audio playing
- Check if audio files exist in `assets/sfx/` and `assets/music/`
- Check console for `[AudioManager]` messages
- Verify audio bus names if you created custom buses

---

Done! 🎣
