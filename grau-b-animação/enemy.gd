extends CharacterBody3D
class_name NPC

@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D
@onready var npc_patrol_state: NPCPatrolState = $FSM/NPCPatrolState
@onready var fsm: StateMachine = $FSM
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var npc_iddle_state: NPCIddleState = $FSM/NPCIddleState
@onready var attack_state: NPC_attack_state = $FSM/attack_state
@onready var rotation_reference: Node3D = $"Rotation reference"
@onready var vision_area: Area3D = $"Vision area"

#@onready var animation_player: AnimationPlayer = $"character animations/AnimationPlayer"


var walk_speed: float = 5.0
var run_speed: float = 10.0
var seeing_a_target: bool
var spotted_enemies = []
var last_seen_location: Vector3


func _ready() -> void:
	animation_tree.active = true

func move_to_position(pos: Vector3):
	navigation_agent_3d.target_position = pos

func _physics_process(delta: float) -> void:
	var destination = navigation_agent_3d.get_next_path_position()
	var local_destination = destination - self.global_position
	var direction = local_destination.normalized()
	
	if fsm.Current_State == npc_patrol_state:
		velocity = direction * walk_speed
		look_at(Vector3(destination.x,1.0, destination.z))

	move_and_slide()

func update_animations():
	if fsm.Current_State == npc_iddle_state:
		animation_tree["parameters/conditions/Idle"] = true
		animation_tree["parameters/conditions/Moving"] = false
		animation_tree["parameters/conditions/Aim"] = false
	elif fsm.Current_State == npc_patrol_state:
		animation_tree["parameters/conditions/Idle"] = false
		animation_tree["parameters/conditions/Moving"] = true
		animation_tree["parameters/conditions/Aim"] = false
	elif fsm.Current_State == attack_state:
		animation_tree["parameters/conditions/Aim"] = true
		animation_tree["parameters/conditions/Moving"] = false
		animation_tree["parameters/conditions/Idle"] = false

func _on_fsm_state_transition() -> void:
	update_animations()

func _on_vision_area_body_entered(body: Node3D) -> void:
	print(body.name + " Has entered the detection area")
	if body.is_in_group("Target"):
		print("Target spotted!")
		seeing_a_target = true
		spotted_enemies.append(body) 
		fsm.Current_State.Transition.emit("attack_state")

func _on_vision_area_body_exited(body: Node3D) -> void:
	if body.is_in_group("Target"):
		print("target lost")
		seeing_a_target = false
		var pos = 0
		for i in spotted_enemies:
			if i == body:
				spotted_enemies.pop_at(pos)
			else:
				pos += 1
		last_seen_location = body.global_position
