extends CharacterBody2D

# ============ MOVEMENT SETTINGS ============

@export var speed: float = Constants.HOOK_SPEED
@export var rotation_speed: float = Constants.HOOK_ROTATION_SPEED
@export var line_attach_offset: Vector2 = Constants.LINE_ATTACH_OFFSET
@export var debug_line_move_speed: float = 50.0

# ============ STATE TRACKING ============

var current_line_used: float = 0.0
var last_point_position: Vector2
var screen_size: Vector2

@onready var line_2d: Line2D = $Line2D

func _ready() -> void:
	line_2d.top_level = true 
	line_2d.clear_points()
	
	var adjusted_start = to_global(line_attach_offset)
	line_2d.add_point(adjusted_start)
	last_point_position = adjusted_start
	
	screen_size = get_viewport_rect().size

func _physics_process(delta: float) -> void:
	
	# 1. Handle rotation (A and D turn the hook left and right)
	var rotation_dir := 0.0
	if Input.is_key_pressed(KEY_A):
		rotation_dir -= 1.0
	if Input.is_key_pressed(KEY_D):
		rotation_dir += 1.0
	rotation += rotation_dir * rotation_speed * delta

	# 2. Handle movement (W moves backward, S moves forward)
	var move_dir := 0.0
	if Input.is_key_pressed(KEY_S):
		move_dir += 1.0 
	if Input.is_key_pressed(KEY_W):
		move_dir -= 1.0 

	# Calculate velocity based on current rotation angle
	var forward_vector = Vector2.UP.rotated(rotation) 
	velocity = forward_vector * move_dir * speed
	move_and_slide()

	# --- SCREEN BOUNDARY LOCK ---
	var padding: float = Constants.SCREEN_BOUNDARY_PADDING
	global_position.x = clamp(global_position.x, padding, screen_size.x - padding)
	global_position.y = clamp(global_position.y, padding, screen_size.y - padding)
	# ------- ------- ------- ----

	# Find where the line attachment tip sits in the world right now
	var current_attach_pos = to_global(line_attach_offset)

	# 3. Handle line drawing and tracking
	var distance_moved = current_attach_pos.distance_to(last_point_position)
	if distance_moved > 0:
		current_line_used += distance_moved
		
		# Check if ran out of line
		if current_line_used >= Global.max_line_length:
			_trigger_game_over("Out of line!")
			return
		
		# Check for self-collision
		if _check_line_collision(current_attach_pos):
			_trigger_game_over("Hit your own line!")
			return

		# Append points to create smooth line
		if distance_moved:
			line_2d.add_point(current_attach_pos)
			last_point_position = current_attach_pos
		else:
			if line_2d.get_point_count() > 1:
				line_2d.set_point_position(line_2d.get_point_count() - 1, current_attach_pos)
			else:
				line_2d.add_point(current_attach_pos)

# ============ COLLISION DETECTION ============

func _check_line_collision(head_pos: Vector2) -> bool:
	"""Check if hook head is crossing its own line."""
	var point_count = line_2d.get_point_count()
	if point_count < Constants.LINE_COLLISION_MIN_POINTS:
		return false
	
	for i in range(0, point_count - 5):
		var point = line_2d.get_point_position(i)
		if head_pos.distance_to(point) < Constants.LINE_COLLISION_CHECK_DISTANCE:
			return true
	return false

# ============ GAME OVER ============

func _trigger_game_over(reason: String) -> void:
	"""Handle game over state with smooth transition."""
	# Disable input immediately
	set_physics_process(false)
	
	# Emit event and play sound
	print("Game Over: %s | Total Points: %d" % [reason, Global.points])
	EventBus.game_over.emit(reason)
	EventBus.play_sfx.emit("game_over", 0.0)
	
	# Wait 2 seconds before returning to dock
	await get_tree().create_timer(2.0).timeout
	
	# Return to dock
	get_tree().change_scene_to_file("res://scenes/dock/dock.tscn")
