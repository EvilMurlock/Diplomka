extends Node2D

var can_place:bool = true
@onready var level = get_node("/root/main/Level")

var tile_mode:bool = true
var current_tile = null
var current_object = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position = get_global_mouse_position()
	
	if can_place and Input.is_action_just_pressed("mb_left"):
		pass
		#var new_item = current_item.instance()
		#level.add_child(new_item)
		#new_item.global_position = get_global_mouse_position()
		
	if can_place and Input.is_action_just_pressed("mb_right"):
		pass
