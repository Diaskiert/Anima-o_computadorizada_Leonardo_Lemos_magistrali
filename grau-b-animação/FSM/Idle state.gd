extends State
class_name NPCIddleState
@onready var main: NPC = $"../.."
@onready var patrol_timer: Timer = $"../../patrol timer"

#Play Idle animation
signal endIdle


func enter() -> void:
	#var new_tween = create_tween()
#	new_tween.tween_property(main,"velocity", Vector3(0.0,0.0,0.0), 0.1)
	main.velocity = Vector3(0.0,0.0,0.0)
	print("idle entered")
	patrol_timer.wait_time = 5
	patrol_timer.start()
	#main.play_animation("Idle")

func _on_end_idle() -> void:
	print("idle ended")
#	if main.spotted_an_enemy == false:
	Transition.emit("NPCPatrolState")

func _on_timer_timeout() -> void:
	emit_signal("endIdle")

func exit() -> void:
	patrol_timer.stop()
