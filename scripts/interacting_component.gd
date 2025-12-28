extends Node2D

@onready var interact_label: Label = $InteractLabel

var current_interactions: Array[Area2D] = []
var can_interact: bool = true


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and can_interact:
		if current_interactions.is_empty():
			return

		can_interact = false
		interact_label.hide()

		# Safely call interact
		if current_interactions[0].interact is Callable:
			await current_interactions[0].interact.call()

		can_interact = true


func _process(delta: float) -> void:
	if current_interactions.is_empty() or not can_interact:
		interact_label.hide()
		return

	current_interactions.sort_custom(_sort_by_nearest)

	if current_interactions[0].is_interactable:
		interact_label.text = current_interactions[0].interact_name
		interact_label.show()
	else:
		interact_label.hide()


func _sort_by_nearest(area1: Area2D, area2: Area2D) -> bool:
	var area1_dist := global_position.distance_to(area1.global_position)
	var area2_dist := global_position.distance_to(area2.global_position)
	return area1_dist < area2_dist


func _on_interact_range_area_entered(area: Area2D) -> void:
	if not current_interactions.has(area):
		current_interactions.push_back(area)


func _on_interact_range_area_exited(area: Area2D) -> void:
	current_interactions.erase(area)
