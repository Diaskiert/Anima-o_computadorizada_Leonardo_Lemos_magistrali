extends CharacterBody3D
@onready var camera_3d: Camera3D = $Camera3D
@onready var ray_cast_3d: RayCast3D = $RayCast3D
const VISUAL_TARGET = preload("uid://krpodbw2mf2y")

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
signal create_target(target: Object, position: Vector3)

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "backwards")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	if Input.is_action_just_pressed("zoom_out"):
		position.y += 1
		position.y = clampf(position.y, 1.0, 30)
		print(position.y)
	if Input.is_action_just_pressed("zoom_in"):
		position.y -= 1
		position.y = clampf(position.y, 1.0, 30)
		print(position.y)
	
	if Input.is_action_just_pressed("add visual clue"):
		var mouse_position = return_raycast_position().position
		create_target.emit(VISUAL_TARGET, mouse_position)
	
	if Input.is_action_just_pressed("add sound clue"):
		return_raycast_position()
		
	move_and_slide()
	
func return_raycast_position():
	var mouse_position = get_viewport().get_mouse_position()
	var ray_lenght = 1000.0
	var space_state = camera_3d.get_world_3d().direct_space_state
	var origin_point = camera_3d.project_ray_origin(mouse_position)
	var end_point = origin_point + camera_3d.project_ray_normal(mouse_position) * ray_lenght
	var querry = PhysicsRayQueryParameters3D.create(origin_point, end_point)
	querry.collide_with_bodies = true
	var result = space_state.intersect_ray(querry)
	return result

	
