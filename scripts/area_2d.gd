extends Area2D

@export var jumpHeight = 500
@export var jumpDistance = 0

func _on_body_entered(body):
	if body is CharacterBody2D:
		body.velocity.y = -jumpHeight
		body.onAutoJumpObject = true

		if jumpDistance != 0:
			var dir = sign(body.velocity.x)
			body.velocity.x = dir * jumpDistance

		if has_node("AnimationPlayer"):
			$AnimationPlayer.play("activate")
