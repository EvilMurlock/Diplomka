extends Node

@export var health_comp:HealthComponent
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	health_comp.dead.connect(_die)
	
func _die():
	get_parent().queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
