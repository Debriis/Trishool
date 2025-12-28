extends Node2D

@onready var music_player: AudioStreamPlayer = $MusicPlayer
@onready var respawn: Marker2D = $Respawn

var current_music := ""

func get_spawn_position()-> Vector2:
	return respawn.global_position

func _ready():
	music_player.finished.connect(_on_music_finished)

func play_music(id: String, stream: AudioStream):
	if music_player == null:
		push_error("MusicPlayer not found!")
		return

	if current_music == id:
		return

	current_music = id
	music_player.stop()
	music_player.stream = stream
	music_player.play()

func _on_music_finished():
	music_player.play()
