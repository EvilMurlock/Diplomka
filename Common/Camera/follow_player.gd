extends Node2D

@export var target:Node2D
@export var ratio:float
# Called when the node enters the scene tree for the first time.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if target!= null:
		var difference:Vector2 = target.global_position - global_position
		if difference.length() > 1000:
			global_position += difference
		else:
			global_position += difference*ratio
	
