extends Node2D

@export var button_1: Node2D
@export var button_2: Node2D
@export var exit_block: Node2D

var active_buttons := 0


func _ready() -> void:
	if button_1:
		button_1.state_changed.connect(_on_button_state_changed)
	if button_2:
		button_2.state_changed.connect(_on_button_state_changed)


func _on_button_state_changed(active: bool) -> void:
	if active:
		active_buttons += 1
	else:
		active_buttons -= 1

	if active_buttons >= 2:
		exit_block.open()
	else:
		exit_block.close()
