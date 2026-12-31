extends Node


func _ready() -> void:
	$"../body/HurtboxComponent".hit_taken.connect(freeze_frame.bind(0.0,0.0))

func freeze_frame(attack_data:Attack_Data,timescale: float, duration: float) -> void:
	Engine.time_scale = timescale
	await get_tree().create_timer(duration, true, false, true).timeout
	Engine.time_scale = 1.0
	
