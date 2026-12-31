@tool

extends Node2D
class_name LevelEditor
@export var current_level:Node2D
@export var base_level:PackedScene
@export var save_window:Window
@export var load_window:Window
@export var save_file_name:LineEdit
@export var load_file_name:LineEdit

@export var object_cursor:ObjectCursor
var max_level_size:int = 512
var top_left_level_corner:Vector2 = Vector2(434,14) 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	new_level()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func within_bounds(global_position:Vector2):
	return (global_position.x > top_left_level_corner.x and global_position.y > top_left_level_corner.y and
			global_position.x < top_left_level_corner.x+512 and global_position.y < top_left_level_corner.y+512)
			
	
func new_level():
	var new_level:Node2D = base_level.instantiate()
	self.add_child(new_level)
	if current_level != null:
		current_level.queue_free()
	current_level = new_level
	current_level.position = top_left_level_corner
	
	
func save_level_popup():
	save_window.popup()
	object_cursor.set_place(false)
	
func save_level_popup_close():
	save_window.hide()
	object_cursor.set_place(true)
	
func set_ownership(p_owner, node):    
	for c in node.get_children():    
		c.owner = p_owner
		set_ownership(p_owner, c)
		
func save_level():
	var packed_level = PackedScene.new()
	set_ownership(current_level,current_level)
	#for c in current_level.get_children():
		#c.set_owner(self)
	packed_level.pack(current_level);
	var path = GameData.LEVEL_FOLDER_PATH+save_file_name.text+GameData.LEVEL_FILE_EXTENTION
	var error:Error = ResourceSaver.save(packed_level,path)
	print("Game saved on path: %s   -   error: %s   msg: %s" % [path, error, error_string(error)])
	
func load_level_popup():
	load_window.popup()
	load_window.popup_exclusive(self)
	object_cursor.set_place(false)
	
func load_level_popup_close():
	load_window.hide()
	object_cursor.set_place(true)	

func load_level():
	print("Loading level")
	current_level.queue_free()
	var path = GameData.LEVEL_FOLDER_PATH+load_file_name.text+GameData.LEVEL_FILE_EXTENTION
	print("Loading level2 path: %s" % path)
	var packed_level:PackedScene = ResourceLoader.load(path) #load(path)
	print("Loading level3 resource: %s" % packed_level)
	current_level = packed_level.instantiate()
	add_child(current_level)

func _draw():
	var line_width:int = 4
	var max_level_size_border_color:Color = Color.RED
	draw_rect(Rect2(top_left_level_corner.x-line_width/2, top_left_level_corner.y-line_width/2, max_level_size+line_width, max_level_size+line_width), max_level_size_border_color, false, line_width)
