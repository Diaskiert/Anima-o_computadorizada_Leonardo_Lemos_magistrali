extends State
class_name NPC_attack_state
@onready var main: NPC = $"../.."
@onready var shoot_timer: Timer = $"../../shoot timer"
@onready var calm_timer: Timer = $"../../Calm timer"

var targets = []
var seeing_target = false
var current_target = null

func enter() -> void:
	print("entered attack state")
	targets = main.spotted_enemies
	seeing_target = main.seeing_a_target
	main.navigation_agent_3d.navigation_finished.emit()
	main.velocity = Vector3(0.0,0.0,0.0)
	current_target = targets[0]
	timed_shooting()
	
func shoot():
	if is_instance_valid(current_target):
		print("Shooting at the target!")
		main.look_at(current_target.global_position)
		main.animation_tree["parameters/conditions/Aim"] = false
		main.animation_tree["parameters/conditions/Fire"] = true
		
		current_target.get_parent().take_damage(25)
	else:
		targets.pop_at(0)

func timed_shooting():
	if current_target != null and is_instance_valid(current_target):
		shoot_timer.wait_time = 1
		shoot_timer.start()
		

func _on_shoot_timer_timeout() -> void:
	if len(targets) > 0:
		shoot()
		timed_shooting()
	else: 
		main.animation_tree["parameters/conditions/Aim"] = true
		main.animation_tree["parameters/conditions/Fire"] = false
		print("no targets")
		shoot_timer.stop()
		calm_timer.wait_time = 3
		calm_timer.start()

func _on_calm_timer_timeout() -> void:
	Transition.emit("NPCIddleState")

func exit() -> void:
	main.animation_tree["parameters/conditions/Aim"] = false

func _on_animation_tree_animation_finished(anim_name: StringName) -> void:
	if main.animation_tree["parameters/conditions/Fire"] == true:
		main.animation_tree["parameters/conditions/Fire"] = false
		main.animation_tree["parameters/conditions/Aim"] = true
