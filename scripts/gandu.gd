extends CharacterBody2D

var speed = 120
var player_chase = false
var player: Node2D = null
@onready var spawn: Marker2D = $"../spawn"
@onready var timer: Timer = $Timer


func _physics_process(delta: float) -> void:
	if player_chase and player:
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()


func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		player = body
		player_chase = true


func _on_detection_area_body_exited(body: Node2D) -> void:
	if body == player:
		player = null
		player_chase = false


func _on_gaandu_kill_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		print("you died")
		player = body
		timer.start()



func _on_timer_timeout() -> void:
	player.global_position = spawn.global_position
