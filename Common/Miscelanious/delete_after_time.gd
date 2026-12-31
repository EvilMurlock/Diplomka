extends Node

@export var life_span:float
var life_duration
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	life_duration = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	life_duration+=delta
	if life_duration > life_span:
		get_parent().queue_free()
