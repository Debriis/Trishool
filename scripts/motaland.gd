extends CharacterBody2D

@export var speed: float = 35.0

var player: CharacterBody2D = null
var player_chase: bool = false


func _physics_process(delta: float) -> void:
	if player_chase and player:
		# 🔒 ONLY X DIRECTION
		var dir_x = sign(player.global_position.x - global_position.x)
		velocity.x = dir_x * speed
		velocity.y = 0

		# 🔄 Flip sprite based on player position
		if player.global_position.x - global_position.x < 0:
			$AnimatedSprite2D.flip_h = false
		else:
			$AnimatedSprite2D.flip_h = true

		$AnimatedSprite2D.play("walk")
	else:
		velocity = Vector2.ZERO
		$AnimatedSprite2D.play("idle")

	move_and_slide()


func _on_detection_area_body_entered(body: Node) -> void:
	if body is CharacterBody2D:
		player = body
		player_chase = true


func _on_detection_area_body_exited(body: Node) -> void:
	if body == player:
		player = null
		player_chase = false


func enemy():
	pass
