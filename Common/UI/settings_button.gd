extends Button
@export var settings_scene:PackedScene
@export var canvas_layer:Node
var settings:AudioSettings
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func close_settings():
	settings.queue_free()
	get_tree().paused = false
	settings = null
func open_settings():

	settings = settings_scene.instantiate()
	settings.close_settings.connect(close_settings)
	canvas_layer.add_child(settings);
	get_tree().paused = true
func _on_pressed() -> void:
	open_settings()

func _unhandled_key_input(input_event: InputEvent) -> void:
	if input_event is InputEventKey:
		if input_event.pressed and input_event.keycode == Key.KEY_P:
			if settings == null:
				open_settings()
			elif settings != null:
				close_settings()
