extends Resource
class_name CardData

# ============ DATA-DRIVEN CARD SYSTEM ============
# Define all upgrade cards here for easy expansion

# Card properties
var id: int
var name: String
var description: String
var emoji: String
var bonus_type: String  # "fish", "line", "money"
var bonus_amount: int
var bonus_multiplier: float  # For scaling bonuses

func _init(
	p_id: int = 0,
	p_name: String = "",
	p_description: String = "",
	p_emoji: String = "",
	p_bonus_type: String = "",
	p_bonus_amount: int = 0,
	p_bonus_multiplier: float = 1.0
) -> void:
	id = p_id
	name = p_name
	description = p_description
	emoji = p_emoji
	bonus_type = p_bonus_type
	bonus_amount = p_bonus_amount
	bonus_multiplier = p_bonus_multiplier

# Get the display text for this card
func get_display_text() -> String:
	return "%s %s\n%s" % [emoji, name, description]

# Get the upgrade message when purchased
func get_upgrade_message(current_level: int) -> String:
	var details = ""
	match bonus_type:
		"fish":
			details = "Spawn Bonus: +%d" % (bonus_amount * current_level)
		"line":
			details = "Depth: %d" % (250 * current_level)
		"money":
			details = "Multiplier: x%d" % current_level
	
	return "%s %s!\n%s" % [emoji, name, details]
