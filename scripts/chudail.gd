extends CharacterBody2D

@onready var speech_sound = preload("res://assets/SFX/annother_text.mp3")

const lines: Array[String] = [
	"What lies ahead is harder",
	"Yet you will far grow stronger",
	"To be a star, you must burn",
	"And lies ahead is what you yearn "
]

var player_in_range: bool = false

func _on_dialog_finished():
	queue_free()


func _physics_process(delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("interact"): # it is v
		DialogManager.start_dialog(global_position,lines, speech_sound) 
		DialogManager.dialog_finished.connect(_on_dialog_finished, CONNECT_ONE_SHOT)


func _on_inetraction_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		player_in_range = true
		print("PLayer in range, press I to interact")
	

func _on_inetraction_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = false
		print("Player left NPC range")
		
