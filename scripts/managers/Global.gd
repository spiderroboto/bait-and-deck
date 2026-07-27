extends Node

# ============ CORE GAME STATE ============

var points: int = 0
var player_money: int = 0

# ============ UPGRADE TRACKING ============

var upgrade_levels: Dictionary = {
	1: 1,  # More Fish (starts at level 1)
	2: 1,  # Longer Line (starts at level 1)
	3: 1,  # More Money (starts at level 1)
}

var upgrade_costs: Dictionary = {
	1: Constants.CARD_BASE_COST,
	2: Constants.CARD_BASE_COST,
	3: Constants.CARD_BASE_COST,
}

# ============ CACHED COMPUTED STATS ============

var max_line_length: float = 1500.0
var fish_spawn_modifier: int = 1
var money_multiplier: int = 1

# ============ CARD DEFINITIONS ============
# Add new cards here to expand the game!

var card_definitions: Array[CardData] = [
	CardData.new(
		1,
		"More Fish",
		"Attract more fish",
		"🐟",
		"fish",
		3
	),
	CardData.new(
		2,
		"Longer Line",
		"Cast farther",
		"🎣",
		"line",
		250
	),
	CardData.new(
		3,
		"More Money",
		"Earn more per catch",
		"💰",
		"money",
		1
	),
	# NEW CARDS CAN BE EASILY ADDED HERE!
	# CardData.new(4, "Speed Boost", "Move faster", "⚡", "speed", 30),
	# CardData.new(5, "Better Hook", "Catch more easily", "🪝", "catch_range", 5),
]

func _ready() -> void:
	name = "Global"
	add_to_group("singletons")
	
	# Listen to upgrade events
	if EventBus:
		EventBus.fish_caught.connect(_on_fish_caught)
		EventBus.upgrade_purchased.connect(_on_upgrade_purchased)

# ============ GET CARD DATA ============

func get_card(card_id: int) -> CardData:
	"""Get card definition by ID."""
	for card in card_definitions:
		if card.id == card_id:
			return card
	return null

func get_all_cards() -> Array[CardData]:
	"""Get all available cards."""
	return card_definitions

# ============ UPGRADE SYSTEM ============

func buy_upgrade(card_id: int) -> String:
	"""Purchase an upgrade card. Returns message to display."""
	
	var card = get_card(card_id)
	if not card:
		return "Unknown Upgrade"
	
	var current_cost = upgrade_costs[card_id]
	
	# Check if player can afford
	if points < current_cost:
		return "Need %d points!" % current_cost
	
	# Deduct cost
	points -= current_cost
	
	# Apply upgrade
	upgrade_levels[card_id] += 1
	var new_level = upgrade_levels[card_id]
	
	# Update stats based on card type
	match card.bonus_type:
		"fish":
			fish_spawn_modifier += card.bonus_amount
		"line":
			max_line_length += card.bonus_amount
		"money":
			money_multiplier += 1
	
	# Double the cost for next purchase
	upgrade_costs[card_id] *= 2
	
	# Emit event
	var message = card.get_upgrade_message(new_level)
	EventBus.upgrade_purchased.emit(card_id, message)
	EventBus.stats_changed.emit()
	
	print("[Global] Upgrade %d purchased! Level: %d | Points: %d | Cost next: %d" % 
		[card_id, new_level, points, upgrade_costs[card_id]])
	
	return message

# ============ EVENT HANDLERS ============

func _on_fish_caught(payout: int) -> void:
	"""Handle fish catch event."""
	points += payout
	EventBus.stats_changed.emit()
	print("[Global] Fish caught! Earned: +%d | Total: %d" % [payout, points])

func _on_upgrade_purchased(_card_id: int, _message: String) -> void:
	"""Handle upgrade purchase event."""
	# Stats updated in buy_upgrade
	pass

# ============ UTILITY ============

func reset_game() -> void:
	"""Reset all game progress (for new game)."""
	points = Constants.STARTING_POINTS
	player_money = Constants.STARTING_MONEY
	max_line_length = 1500.0
	fish_spawn_modifier = 5
	money_multiplier = 1
	upgrade_levels = {1: 1, 2: 1, 3: 1}
	upgrade_costs = {
		1: Constants.CARD_BASE_COST,
		2: Constants.CARD_BASE_COST,
		3: Constants.CARD_BASE_COST,
	}
	EventBus.stats_changed.emit()
