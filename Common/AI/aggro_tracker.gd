extends Node
class_name AggroTracker

var characters_in_range:Array[CharacterId]
var enemy_aggro:Dictionary[CharacterId,float]

var chosen_enemy
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	$"../body/HurtboxComponent".hit_taken.connect(_hit_aggro)
	chosen_enemy = null
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	var highest_aggro_enemy:CharacterId = null
	var highest_aggro:float = 0
	for enemy in enemy_aggro.keys():
		if enemy == null:
			#enemy_aggro.erase(enemy)
			continue
		var index = characters_in_range.find(enemy)
		if index < 0:
			enemy_aggro[enemy] -= 1*delta
			
		if enemy_aggro[enemy] > highest_aggro:
			highest_aggro = enemy_aggro[enemy]
			highest_aggro_enemy = enemy
			
	chosen_enemy = highest_aggro_enemy


func _hit_aggro(attack_data:Attack_Data):
	if attack_data.attacker in enemy_aggro.keys():
		enemy_aggro[attack_data.attacker] += attack_data.damage
	else:
		enemy_aggro[attack_data.attacker] = attack_data.damage

func _on_character_detector_area_entered(area: Area2D) -> void:
	if area is CharacterId:
		var id:CharacterId = area as CharacterId
		if id.faction != $"../body/CharacterId".faction:
			enemy_aggro[id] = 5	
			characters_in_range.append(id)
		
		


func _on_character_detector_area_exited(area: Area2D) -> void:
	if area is CharacterId:
		var id:CharacterId = area as CharacterId		
		var index = characters_in_range.find(id)
		if index >= 0:
			characters_in_range.remove_at(index)
