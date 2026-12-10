extends Node3D
class_name Visualizer_instace
@onready var mesh_instance_3d: MeshInstance3D = $MeshInstance3D
@onready var Building: MeshInstance3D = $"Test building/Cube"
@export var Channel_name: String
var bus 
#func _ready() -> void:
#	change_color(mesh_instance_3d.mesh.material)

func change_color(new_material: Material):
	var random_red = randi_range(0, 255)
	var random_blue = randi_range(0, 255)
	var random_green = randi_range(0, 255)
	var new_color = Color8(random_red,random_blue,random_green,255)
	new_material.albedo_color = new_color

func _on_main_change_color() -> void:
	var material = Building.mesh.surface_get_material(1)
	print(material)
	change_color(material)
	
func _on_main_change_size(size: float, name: String) -> void:
	if name == Channel_name:
		Building.set_blend_shape_value(0,size)
