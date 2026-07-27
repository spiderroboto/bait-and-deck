extends CharacterBody2D

# ============ MOVEMENT SETTINGS ============

@export var min_speed: float = Constants.FISH_MIN_SPEED
@export var max_speed: float = Constants.FISH_MAX_SPEED

var swim_speed: float = 0.0
var swim_direction: float = 1.0
var screen_size: Vector2

# ============ CATCH SETTINGS ============

const CATCH_DISTANCE: float = Constants.FISH_CATCH_DISTANCE
var payout: int = Constants.BASE_FISH_PAYOUT

func _ready() -> void:
	# Randomize this fish's swimming speed
	swim_speed = randf_range(min_speed, max_speed)
	
	# Get screen boundaries
	screen_size = get_viewport_rect().size
	
	# Calculate payout based on money multiplier
	payout = Constants.BASE_FISH_PAYOUT * Global.money_multiplier

func _physics_process(_delta: float) -> void:
	# Swimming movement
	velocity.x = swim_direction * swim_speed
	velocity.y = 0.0
	move_and_slide()

	# Screen wrap-around
	if global_position.x < -50.0 and swim_direction == -1.0:
		global_position.x = screen_size.x + 50.0

	# Hook collision detection
	var hook = _find_hook()
	if hook:
		var distance = global_position.distance_to(hook.global_position)
		if distance < CATCH_DISTANCE:
			_on_caught()

# ============ HELPER FUNCTIONS ============

func _find_hook() -> Node:
	"""Find the hook in the scene."""
	var hook = get_parent().get_node_or_null("hook")
	if hook == null:
		hook = get_node_or_null("/root/sea/hook")
	return hook

func _on_caught() -> void:
	"""Handle being caught by the hook."""
	EventBus.fish_caught.emit(payout)
	EventBus.play_sfx.emit("catch", 2.0)
	queue_free()
