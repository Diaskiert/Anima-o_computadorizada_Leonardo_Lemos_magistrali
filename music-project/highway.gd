extends Node3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	animation_player.play("car loop")

func change_child_colors():
	for i in get_children():
		if i.is_in_group("Car"):
			i.change_color()
