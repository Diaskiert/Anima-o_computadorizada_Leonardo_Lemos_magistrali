extends Node3D
@onready var cube: MeshInstance3D = $Cube
var curr_stretch: float


func _ready() -> void:
	pass
	
func change_color():
	var material = cube.mesh.surface_get_material(1)
	var random_red = randi_range(0, 255)
	var random_blue = randi_range(0, 255)
	var random_green = randi_range(0, 255)
	var new_color = Color8(random_red,random_blue,random_green,255)
	material.albedo_color = new_color
	car_stretch()
	
func car_stretch():
	cube.set_blend_shape_value(0, 2.0)
	var new_tween = get_tree().create_tween()
	new_tween.tween_property(cube, "blend_shapes/Key 1", 0.0, 1.0)
	#print(cube.get_blend_shape_value(0))
