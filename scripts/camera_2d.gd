extends Camera2D

@export var isha_path: NodePath
@export var shiva_path: NodePath

@export var follow_speed := 5.0
@export var min_zoom := 5   # paas = zoom in
@export var max_zoom := 1  # door = zoom out
@export var zoom_distance := 600.0

func _process(delta):
	var isha = get_node_or_null(isha_path)
	var shiva = get_node_or_null(shiva_path)
	if not isha or not shiva:
		return

	# Camera position (midpoint)
	var mid = (isha.global_position + shiva.global_position) / 2.0
	global_position = global_position.lerp(mid, follow_speed * delta)

	# Distance based zoom
	var dist = isha.global_position.distance_to(shiva.global_position)
	var t = clamp(dist / zoom_distance, 0.0, 1.0)

	var target_zoom = lerp(min_zoom, max_zoom, t)
	zoom = zoom.lerp(Vector2(target_zoom, target_zoom), follow_speed * delta)
