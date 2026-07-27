extends Control

# ============ UI REFERENCES ============

@onready var center_text = $centertext
@onready var debug_number = $debugnumber
@onready var button = $Button

# ============ CARD STATE ============

var card_id: int = 0
var current_cost: int = 0

func _ready() -> void:
	button.pressed.connect(_on_button_pressed)
	if EventBus:
		EventBus.stats_changed.connect(_on_stats_changed)

# ============ CARD SETUP ============

func set_data(card_text: String, id: int) -> void:
	"""Initialize card with text and ID."""
	center_text.text = card_text
	debug_number.text = str(id)
	card_id = id
	current_cost = Global.upgrade_costs.get(id, Constants.CARD_BASE_COST)
	_update_visual_state()

func _update_visual_state() -> void:
	"""Update button visual state based on affordability."""
	if Global.points >= current_cost:
		button.modulate = Color.WHITE
	else:
		button.modulate = Color.DIM_GRAY

# ============ BUTTON INTERACTIONS ============

func _on_button_pressed() -> void:
	"""Handle card purchase."""
	current_cost = Global.upgrade_costs.get(card_id, Constants.CARD_BASE_COST)
	
	if Global.points < current_cost:
		_show_popup("Need %d points!" % current_cost)
		EventBus.play_sfx.emit("deny", -5.0)  # Negative cost feedback
		return
	
	# Purchase upgrade
	var message = Global.buy_upgrade(card_id)
	_show_popup(message)
	current_cost = Global.upgrade_costs.get(card_id, Constants.CARD_BASE_COST)
	EventBus.play_sfx.emit("upgrade", 0.0)
	_update_visual_state()

func _on_stats_changed() -> void:
	"""Called when game stats change (points earned, etc)."""
	current_cost = Global.upgrade_costs.get(card_id, Constants.CARD_BASE_COST)
	_update_visual_state()

# ============ POPUP MESSAGE ============

func _show_popup(message: String) -> void:
	"""Show upgrade message popup."""
	var parent = get_parent()
	if parent and parent.has_method("show_upgrade_text"):
		parent.show_upgrade_text(message)
