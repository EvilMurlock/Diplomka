extends Node

var master_bus_name = "Master"
var voices_bus_name = "Voices"
var music_bus_name = "Music"
var effects_bus_name = "Effects"

var master_bus_index
var voices_bus_index
var music_bus_index
var effects_bus_index

var fun_mode:bool = false
var base_pitch:float = 1
var pitch:float = 1
var pitch_offset:float = 0
var pitch_fun_mode_direction_high:bool
var pitch_fun_mode_change_speed_positive:float = 0.2
var pitch_fun_mode_change_speed_negative:float = 0.1
var pitch_fun_mode_change_speed_centre_scaling:float = 2

var pitch_fun_mode_upper:float = 1.5
var pitch_fun_mode_lower:float = -0.4

signal pitch_change
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	master_bus_index = AudioServer.get_bus_index(master_bus_name)
	voices_bus_index = AudioServer.get_bus_index(voices_bus_name)
	music_bus_index = AudioServer.get_bus_index(music_bus_name)
	effects_bus_index = AudioServer.get_bus_index(effects_bus_name)
	
	set_voices_volume(5)
	set_music_volume(0.3)
	set_effects_volume(1)
func _process(delta: float) -> void:
	if fun_mode:
		var change_speed:float
		if pitch_offset > 0:
			change_speed = pitch_fun_mode_change_speed_positive
			
		else:
			change_speed = pitch_fun_mode_change_speed_negative
		if pitch_offset > pitch_fun_mode_lower/2 and pitch_offset<pitch_fun_mode_upper/2:
			change_speed = change_speed * pitch_fun_mode_change_speed_centre_scaling
		
		if pitch_fun_mode_direction_high:
			pitch_offset += delta*change_speed*pitch
			if pitch_offset > pitch_fun_mode_upper:
				pitch_fun_mode_direction_high = false
		else:
			pitch_offset -= delta*change_speed*pitch
			if pitch_offset < pitch_fun_mode_lower:
				pitch_fun_mode_direction_high = true
	pitch = base_pitch+pitch_offset
	pitch_change.emit(pitch)

func set_voices_volume(value):
	AudioServer.set_bus_volume_db(voices_bus_index, linear_to_db(value))
	
func set_music_volume(value):
	AudioServer.set_bus_volume_db(music_bus_index, linear_to_db(value))
	
func set_effects_volume(value):
	AudioServer.set_bus_volume_db(effects_bus_index, linear_to_db(value))
func set_fun_mode(value:bool):
	
	fun_mode = value
	if fun_mode == false:
		pitch_offset = 0
	
func get_voices_volume() -> float:
	return AudioServer.get_bus_volume_linear(voices_bus_index)
	
func get_music_volume() -> float:
	return AudioServer.get_bus_volume_linear(music_bus_index)
	
func get_effects_volume() -> float:
	return AudioServer.get_bus_volume_linear(effects_bus_index)
	
func get_fun_mode() -> bool:
	
	return fun_mode
	
func set_pitch(value:float):
	base_pitch = value
	pitch_change.emit(base_pitch+pitch_offset)
	
func get_pitch() -> float:
	return base_pitch
