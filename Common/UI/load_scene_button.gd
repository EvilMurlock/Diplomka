extends Button

@export var new_scene:PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	pressed.connect(_on_pressed)

func load_scene():
	get_tree().change_scene_to_packed(new_scene)

func _on_pressed() -> void:
	load_scene()
