extends Control
class_name AudioSettings

signal close_settings

@export var funny_mode_button:CheckButton
@export var talking_speed_slider:HSlider
@export var voice_volume_slider:HSlider
@export var music_volume_slider:HSlider
@export var effect_volume_slider:HSlider

@export var talking_speed_label:Label
@export var voice_volume_label:Label
@export var music_volume_label:Label
@export var effect_volume_label:Label



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = PROCESS_MODE_WHEN_PAUSED
	funny_mode_button.button_pressed = AudioManager.get_fun_mode()
	talking_speed_slider.value = AudioManager.get_pitch()
	voice_volume_slider.value = AudioManager.get_voices_volume()
	music_volume_slider.value = AudioManager.get_music_volume()
	effect_volume_slider.value = AudioManager.get_effects_volume()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_funny_mode_toggled(toggled_on: bool) -> void:
	AudioManager.set_fun_mode(toggled_on)


func _on_talking_speed_value_changed(value: float) -> void:
	AudioManager.set_pitch(value)
	talking_speed_label.text = str(value)

func _on_voice_audio_value_changed(value: float) -> void:
	AudioManager.set_voices_volume(value)
	voice_volume_label.text = str(value)

func _on_music_audio_value_changed(value: float) -> void:
	AudioManager.set_music_volume(value)
	music_volume_label.text = str(value)

func _on_sfx_audio_value_changed(value: float) -> void:
	AudioManager.set_effects_volume(value)
	effect_volume_label.text = str(value)

func _on_exit_settings_pressed() -> void:
	_close_settings_signal_emit()
func _close_settings_signal_emit():
	close_settings.emit()
	
func _input(input_event: InputEvent) -> void:
	if input_event is InputEventKey:
		if input_event.pressed and input_event.keycode == Key.KEY_P:
			_close_settings_signal_emit()
			get_viewport().set_input_as_handled()
	
