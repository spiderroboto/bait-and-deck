extends Node2D

# ============ FISH SPAWNING SYSTEM ============

@export var base_spawn_rate: float = 2.0  # Seconds between spawns
@export var fish_scene: PackedScene = preload("res://scenes/entitys/fish.tscn")

var spawn_timer: float = 0.0
var screen_size: Vector2

func _ready() -> void:
	screen_size = get_viewport_rect().size
	
	# Listen for game over to stop spawning
	if EventBus:
		EventBus.game_over.connect(_on_game_over)

func _physics_process(delta: float) -> void:
	# Update spawn timer
	spawn_timer -= delta
	
	# Spawn fish based on modifier
	if spawn_timer <= 0.0:
		_spawn_fish()
		# Recalculate spawn rate based on upgrade level
		var spawn_rate = base_spawn_rate / (1.0 + (Global.fish_spawn_modifier * 0.1))
		spawn_timer = spawn_rate

func _spawn_fish() -> void:
	"""Spawn a new fish at a random Y position on the left edge."""
	if not fish_scene:
		print("[Sea] Fish scene not set!")
		return
	
	var fish = fish_scene.instantiate()
	
	# Random Y position (with some padding)
	var padding = 100
	var spawn_y = randf_range(padding, screen_size.y - padding)
	
	fish.global_position = Vector2(-50, spawn_y)
	add_child(fish)

func _on_game_over(_reason: String) -> void:
	"""Stop spawning fish when game ends."""
	set_physics_process(false)
