extends Control

@onready var settings_menu = get_node_or_null("Settings2")

func _ready() -> void:
	if settings_menu:
		settings_menu.hide()
	
	# Play title music if available
	if EventBus:
		EventBus.play_music.emit("title", false)

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/dock/dock.tscn")

func _on_settings_pressed() -> void:
	if settings_menu:
		settings_menu.show()

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_close_settings_pressed() -> void:
	if settings_menu:
		settings_menu.hide()

func _on_back_pressed() -> void:
	if settings_menu:
		settings_menu.hide()
	else:
		get_tree().change_scene_to_file("res://scenes/title/title.tscn")
