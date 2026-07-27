extends Node

# ============ EVENT SYSTEM FOR DECOUPLED COMMUNICATION ============
# This allows different game systems to communicate without hard dependencies

# Game state events
signal fish_caught(payout: int)
signal upgrade_purchased(card_id: int, message: String)
signal game_over(reason: String)
signal scene_changed(scene_name: String)

# Audio events
signal play_sfx(sound_name: String, volume_db: float)
signal play_music(music_name: String, fade_in: bool)
signal stop_music(fade_out: bool)

# UI events
signal show_popup_message(message: String, position: Vector2, duration: float)

# Stats events
signal stats_changed()

func _ready() -> void:
	name = "EventBus"
	if not is_in_group("singletons"):
		add_to_group("singletons")
