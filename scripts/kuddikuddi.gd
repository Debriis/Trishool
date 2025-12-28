extends StaticBody2D

@export var jumpHeight = 1000
@export var jumpDistance = 200
@export var flipH = false


func _ready():
	$Sprite2D.flip_h = flipH


func _on_area_2d_body_entered(body):
	if "Player" in body.name:
		var jumpDirection = -1 if $Sprite2D.flip_h else 1
		body.velocity = Vector2(jumpDistance * jumpDirection, -jumpHeight)
		body.onAutoJumpObject = true
