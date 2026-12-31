extends AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	AudioManager.pitch_change.connect(change_pitch)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func change_pitch(value):
	pitch_scale = value
	
