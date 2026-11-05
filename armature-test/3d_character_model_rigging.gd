extends Node3D

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	animation_tree.active = true
	print(typeof(animation_tree.get("parameters/Transition/current_state")))

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Defeated"):
		animation_tree["parameters/Transition/transition_request"] = "Defeat"
	if Input.is_action_just_pressed("Pray"):
		animation_tree["parameters/Transition/transition_request"] = "Pray"
	if Input.is_action_just_pressed("Push jump"):
		animation_tree["parameters/Transition/transition_request"] = "Jump push"
		
		


func _on_animation_tree_animation_finished(anim_name: StringName) -> void:
	animation_tree["parameters/Transition/transition_request"] = "Idle"
	print("in idle now :3")
