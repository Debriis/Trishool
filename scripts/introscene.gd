extends Control
@onready var fade: ColorRect = $Fade_transition
@onready var anim: AnimationPlayer = $Fade_transition/AnimationPlayer



var next_scene = preload("res://scenes/game.tscn")

func _on_video_stream_player_finished() -> void:
	
	anim.play("fade_in")
	await anim.animation_finished
	get_tree().change_scene_to_packed(next_scene)
