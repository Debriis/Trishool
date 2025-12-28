extends Area2D



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		# Get all nodes in the "Player" group
		var players = get_tree().get_nodes_in_group("Player")
		
		# Teleport all players to the destination
		for player in players:
			if player is Node2D:  # Ensure it's a Node2D
				player.global_position = $Destination.global_position
		
		print("Both players teleported")
