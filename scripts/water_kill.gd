extends Area2D

@onready var timer: Timer = $Timer
@onready var spawn_point: Marker2D = $"../SpawnPoint"


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and timer.is_stopped():
		print("Player died:", body.name)
		timer.start()

func _on_timer_timeout() -> void:
	for player in get_tree().get_nodes_in_group("Player"):
		player.global_position = spawn_point.global_position
