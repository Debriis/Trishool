extends StaticBody2D

@onready var sprite := $Sprite2D
@onready var collision := $CollisionShape2D

func open():
	sprite.hide()
	collision.disabled = true   # block off

func close():
	sprite.show()
	collision.disabled = false  # block on
