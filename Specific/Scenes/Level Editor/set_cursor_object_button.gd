extends Button

@onready var object_cursor = get_node("/root/main/ObjectCursor")

@export var object = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	pressed.connect(set_cursor_object)

func set_cursor_object():
	object_cursor
