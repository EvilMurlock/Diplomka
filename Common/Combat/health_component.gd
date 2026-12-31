extends Node
class_name HealthComponent


signal health_changed
signal dead
@export var maxHealth:float = 1

var health:float


func _ready() -> void:
	health = maxHealth
	health_changed.emit(health)
	$"../HurtboxComponent".hit_taken.connect(_on_hurtbox_component_hit_taken)
func applyDamage(damage:float) -> void:
	health -= damage
	if health>maxHealth:
		health = maxHealth
	health_changed.emit(health)
	if health <= 0:
		dead.emit()
		
	


func _on_hurtbox_component_hit_taken(attack_data:Attack_Data) -> void:
	# print("Took %d damage, health = %d" % [attack_data.damage, health])
	applyDamage(attack_data.damage)
