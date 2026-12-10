extends Node3D
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
var spectrum_instance
var bars = []
var num_channels = 64
var max_freq = 1000	
var changed = false
var bass_average = 0.0
var color_change_cooldown = false
@onready var cooldown: Timer = $Timer

var bass
var mids 
var high_mids
var treble

signal change_color
signal change_size(size: float, name: String)
@onready var mids_visualizer: Visualizer_instace = $"mids visualizer"
@onready var bass_visualizer: Visualizer_instace = $"bass visualizer"
@onready var high_mid_visualizer: Visualizer_instace = $high_mid_visualizer
@onready var treble_visualizer: Visualizer_instace = $treble_visualizer
@onready var highway_left_to_right: Node3D = $Highway_left_to_right
@onready var highway_right_to_left: Node3D = $Highway_right_to_left

func _ready() -> void:
	audio_stream_player.play()
	spectrum_instance = AudioServer.get_bus_effect_instance(0,0)
	bass = return_frequency_energy(20.0, 250.0)
	mids = return_frequency_energy(250.0, 2000.0)
	high_mids = return_frequency_energy(2000.0, 6000.0)
	treble = return_frequency_energy(6000.0, 20000.0)


func _process(delta: float) -> void:
	detect_beat()
	
	get_channels()
	var bass_value = clampf(bass * 100, -1.0, 1.0)
	var mids_value = clampf(mids * 100, -1.0, 1.0)
	var high_mids_value = clampf(high_mids * 100, -1.0, 1.0)
	var treble_value = clampf(treble * 100, -1.0, 1.0)
	
	bass_visualizer.Building.set_blend_shape_value(0,bass_value)
	mids_visualizer.Building.set_blend_shape_value(0,mids_value)
	high_mid_visualizer.Building.set_blend_shape_value(0,high_mids_value)
	treble_visualizer.Building.set_blend_shape_value(0,treble_value)
	
func return_frequency_energy(from_hz: float, to_hz: float):
	var range = spectrum_instance.get_magnitude_for_frequency_range(from_hz, to_hz)
	"""In case you want to make it stereo, uncoment return range (Make sure to have enough buildings and set them up correctly)"""
	#return range
	return range.length()

func get_channels():
	bass = return_frequency_energy(20.0, 250.0)
	mids = return_frequency_energy(250.0, 2000.0)
	high_mids = return_frequency_energy(2000.0, 6000.0)
	treble = return_frequency_energy(6000.0, 20000.0)

func detect_beat():
	var threshold = bass_average * 1.8
	
	bass_average = lerpf(bass_average, bass, 1.0)
	
	if bass > threshold and bass > 0.001 and color_change_cooldown == false:
		print("stretch + color change")
		emit_signal("change_color")
		color_change_cooldown = true
		highway_left_to_right.change_child_colors()
		highway_right_to_left.change_child_colors()
		cooldown.start()
		
func _on_timer_timeout() -> void:
	color_change_cooldown = false
