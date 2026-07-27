extends Node2D

# ============ UI REFERENCES ============

@onready var card1 = $Cards/card1
@onready var card2 = $Cards/card2
@onready var card3 = $Cards/card3

@onready var linenub = $upbox/line/limeamount/linenub
@onready var fishnub = $upbox/fish/fishamount/fishnub

func _ready() -> void:
	# Initialize cards with data
	card1.set_data("🐟 More Fish\nAttract more fish", 1)
	card2.set_data("🎣 Longer Line\nCast farther", 2)
	card3.set_data("💰 More Money\nEarn more per catch", 3)

	# Listen for stat changes
	if EventBus:
		EventBus.stats_changed.connect(_on_stats_changed)
		EventBus.upgrade_purchased.connect(_on_upgrade_purchased)
	
	_update_ui()

func _process(_delta: float) -> void:
	_update_ui()

func _update_ui() -> void:
	"""Update displayed stats."""
	fishnub.text = str(Global.points)
	linenub.text = str(int(Global.max_line_length))

func _on_stats_changed() -> void:
	"""Called when game stats change."""
	_update_ui()

func _on_upgrade_purchased(_card_id: int, message: String) -> void:
	"""Called when an upgrade is purchased."""
	show_upgrade_text(message)

func show_upgrade_text(message: String) -> void:
	"""Display upgrade message with animation."""
	var popup = Label.new()
	popup.text = message
	popup.position = Vector2(1540, 510)
	popup.add_theme_font_size_override("font_size", 28)
	popup.modulate = Color.DIM_GRAY
	add_child(popup)

	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(popup, "position:y", popup.position.y - 100, 1.0)
	tween.tween_property(popup, "modulate:a", 0, 1.0)
	tween.finished.connect(popup.queue_free)

func _on_go_fishing_pressed() -> void:
	"""Handle 'Go Fishing' button press."""
	EventBus.play_music.emit("gameplay", true)
	get_tree().change_scene_to_file("res://scenes/sea/sea.tscn")
