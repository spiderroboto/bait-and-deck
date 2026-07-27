extends Node

# ============ CENTRALIZED AUDIO MANAGER ============
# Handles all sound effects and music for easy expansion

# SFX storage
var sfx_players: Dictionary = {}
var music_player: AudioStreamPlayer = null
var is_music_playing: bool = false

func _ready() -> void:
	name = "AudioManager"
	if not is_in_group("singletons"):
		add_to_group("singletons")
	
	# Create music player
	music_player = AudioStreamPlayer.new()
	music_player.bus = "Music"
	add_child(music_player)
	
	# Listen for audio events
	if EventBus:
		EventBus.play_sfx.connect(_on_play_sfx)
		EventBus.play_music.connect(_on_play_music)
		EventBus.stop_music.connect(_on_stop_music)

# ============ SOUND EFFECT SYSTEM ============

func play_sfx(sound_name: String, volume_db: float = 0.0) -> void:
	"""Play a sound effect. Creates AudioStreamPlayer on demand."""
	var sfx_path = "res://assets/sfx/%s.ogg" % sound_name
	
	# Check if file exists
	if not ResourceLoader.exists(sfx_path):
		print("[AudioManager] SFX not found: %s" % sfx_path)
		return
	
	# Create or reuse player
	if not sfx_players.has(sound_name):
		var player = AudioStreamPlayer.new()
		player.bus = "SFX"
		add_child(player)
		sfx_players[sound_name] = player
	
	var player = sfx_players[sound_name]
	player.stream = load(sfx_path)
	player.volume_db = volume_db
	player.play()

func _on_play_sfx(sound_name: String, volume_db: float) -> void:
	play_sfx(sound_name, volume_db)

# ============ MUSIC SYSTEM ============

func play_music(music_name: String, fade_in: bool = false) -> void:
	"""Play music track. Can fade in if desired."""
	var music_path = "res://assets/music/%s.ogg" % music_name
	
	if not ResourceLoader.exists(music_path):
		print("[AudioManager] Music not found: %s" % music_path)
		return
	
	if music_player.playing:
		music_player.stop()
	
	music_player.stream = load(music_path)
	
	if fade_in:
		music_player.volume_db = -80.0
		music_player.play()
		var tween = create_tween()
		tween.tween_property(music_player, "volume_db", 0.0, 2.0)
	else:
		music_player.play()
	
	is_music_playing = true

func stop_music(fade_out: bool = false) -> void:
	"""Stop music with optional fade out."""
	if not is_music_playing:
		return
	
	if fade_out:
		var tween = create_tween()
		tween.tween_property(music_player, "volume_db", -80.0, 2.0)
		tween.finished.connect(func(): music_player.stop())
	else:
		music_player.stop()
	
	is_music_playing = false

func _on_play_music(music_name: String, fade_in: bool) -> void:
	play_music(music_name, fade_in)

func _on_stop_music(fade_out: bool) -> void:
	stop_music(fade_out)

# ============ UTILITY ============

func set_sfx_volume(volume_db: float) -> void:
	"""Set volume for all SFX (bus level)."""
	AudioServer.set_bus_mute(AudioServer.get_bus_index("SFX"), false)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), volume_db)

func set_music_volume(volume_db: float) -> void:
	"""Set volume for music (bus level)."""
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"), false)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), volume_db)
