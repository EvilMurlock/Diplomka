extends Node2D

@export var current_level:Node2D
@export var base_level:PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func new_level():
	var new_level:Node2D = base_level.instance()
	self.add_child(new_level)
	current_level.queue_free()
	current_level = new_level
	
func save_level(path:String):
	var packed_level = PackedScene.new()
	packed_level.pack(current_level);
	ResourceSaver.save(packed_level,path) 
	
func load_level(path:String):
	current_level.queue_free()
	var packed_level:PackedScene = load(path)
	current_level = packed_level.instantiate()
	add_child(current_level)
