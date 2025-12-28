extends Area2D

@onready var jumpmushie: AudioStreamPlayer2D = $jumpmushie

@export var jumpHeight = 600

func _on_body_entered(body):
	if body is CharacterBody2D:
		body.velocity.y = -jumpHeight
		body.onAutoJumpObject = true
		jumpmushie.play()
