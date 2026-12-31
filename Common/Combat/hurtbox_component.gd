extends Area2D
class_name HurtboxComponent

signal hit_taken(attack_data:Attack_Data)


func hit_detected(attack_data:Attack_Data):
	hit_taken.emit(attack_data)		
