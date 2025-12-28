extends Node2D

@onready var spawn_point: Marker2D = $SpawnPoint

func get_spwan_position() -> Vector2:
	return spawn_point.global_position
