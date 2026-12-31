extends Node
class_name State
enum CharacterState {
	free,
	stunned,
	attacking
}
var state:CharacterState
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	state = CharacterState.free
	
func is_free() -> bool:
	return state == CharacterState.free
	
func change_state(new_state : CharacterState):
	state = new_state
