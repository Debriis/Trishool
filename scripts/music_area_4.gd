extends Area2D

@export var music_id: String
@export var music: AudioStream

func _on_body_entered(body):
	if not body.is_in_group("Player"):
		return

	var game = get_tree().get_first_node_in_group("Game")
	if game:
		game.play_music(music_id, music)
		print("playing main level")
		

		
