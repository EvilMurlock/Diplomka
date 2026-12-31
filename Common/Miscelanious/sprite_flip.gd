extends Sprite2D


func _ready() -> void:
	$"../HurtboxComponent".hit_taken.connect(_on_hurtbox_component_hit_taken)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var character:CharacterBody2D = $".."
	if character.velocity.x > 0:
		flip_h = false
	if character.velocity.x < 0:
		flip_h = true
		
	if $"../../state".is_free():
		if character.velocity.length() > 0:
			$AnimationPlayer.play("run")
		else:
			$AnimationPlayer.play("idle")

func _on_hurtbox_component_hit_taken(attack_data:Attack_Data) -> void:
	if attack_data.hitstop > 0:
		material.set_shader_parameter("flash_value", 1)
		await get_tree().create_timer(attack_data.hitstop).timeout
		material.set_shader_parameter("flash_value", 0)
		
