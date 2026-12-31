extends Area2D
class_name HitboxComponent

@export var attack_data:Attack_Data

signal hit

var hurtboxes: Array[HurtboxComponent] = []


func _on_area_entered(area: Area2D) -> void:
	if area is HurtboxComponent:
		var hurtbox:HurtboxComponent = area as HurtboxComponent
		
		if !hurtboxes.has(hurtbox):
			hit.emit(hurtbox)
			hurtbox.hit_detected(attack_data)
			hurtboxes.append(hurtbox)
			


func _on_area_exited(area: Area2D) -> void:
	if area is HurtboxComponent:
		var hurtbox:HurtboxComponent = area as HurtboxComponent
		
		var index = hurtboxes.find(hurtbox)
		if index >= 0:
			hurtboxes.remove_at(index)
