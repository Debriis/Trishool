extends Area2D

@onready var timer: Timer = $Timer
@onready var spawn: Marker2D = $"../spawn"


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and timer.is_stopped():
		print("Player died:", body.name)
		timer.start()

func _on_timer_timeout() -> void:
	for player in get_tree().get_nodes_in_group("Player"):
		player.global_position = spawn.global_position
	
