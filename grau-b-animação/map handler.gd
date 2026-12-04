extends NavigationRegion3D

func _on_character_body_3d_create_target(target: Object, position: Vector3) -> void:
	var new_target = target.instantiate()
	new_target.position = position
	print("Spawning " + str(new_target) + " at position " + str(position))
	self.add_child(new_target)
