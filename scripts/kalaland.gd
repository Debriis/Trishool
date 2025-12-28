extends Area2D

@export var jump_force: float = -500.0

func _on_body_entered(body):
	if body is CharacterBody2D:
		body.velocity.y = jump_force
