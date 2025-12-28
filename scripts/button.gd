extends Area2D

signal pressed(is_pressed: bool)

var players_on := 0


func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _on_body_entered(body):
	if body.is_in_group("player"):
		players_on += 1
		emit_signal("pressed", true)


func _on_body_exited(body):
	if body.is_in_group("player"):
		players_on -= 1
		if players_on <= 0:
			emit_signal("pressed", false)
