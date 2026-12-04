class_name StateMachine

extends Node

var Current_State: State
@export var initial_state: State
@export var active: bool = true
var states: Dictionary = {}
signal state_transition

func _ready() -> void:
	if active: 
		for child in get_children():
			if child is State:
				states[child.name] = child
				child.Transition.connect(_on_child_transition)
			else:
				push_warning("Incompatible state node found :" + str(child))
		
		if initial_state:
			initial_state.enter()
			Current_State = initial_state
		
		await owner.ready
		Current_State.enter()

func _process(delta):
	if active:
		Current_State.update(delta)

func _physics_process(delta):
	if active:
		Current_State._physics_update(delta)

func _on_child_transition(new_state_name: StringName):
	var next_state = states.get(new_state_name)
	if next_state != null:
		if next_state != Current_State:
			Current_State.exit()
			next_state.enter()
			Current_State = next_state
		emit_signal("state_transition")
	else:
		push_warning("State not found.")
