extends State
class_name NPCPatrolState
@onready var main: NPC = $"../.."

var current = false

func enter() -> void:
	print("Patroling")
	#20x 24z
	var rand_vec3 = Vector3(randf_range(-10, 10), 0, randf_range(-10, 10))
	main.move_to_position(rand_vec3)
	current = true


func _on_navigation_agent_3d_navigation_finished() -> void:
	if current: 
		Transition.emit("NPCIddleState")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
#	main.play_animation("Walk forward")
	pass

func exit() -> void:
	current = false
