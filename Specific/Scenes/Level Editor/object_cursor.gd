extends Node2D
class_name ObjectCursor
@onready var level = get_node("/root/main/Level")
@export var level_editor:LevelEditor

var tile_mode:bool = true
var current_tile:Vector2 = Vector2(0,0) # atlas coords
var terrain_set:int = 0
var terrain:int = 0
var current_object = null
var can_place = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position = get_global_mouse_position()

	if can_place and level_editor.within_bounds(global_position) and Input.is_action_pressed("ui_accept"):
		
		if tile_mode:
			place_tile()
		#var new_item = current_item.instance()
		#level.add_child(new_item)
		#new_item.global_position = get_global_mouse_position()
		
	if can_place and level_editor.within_bounds(global_position) and Input.is_action_pressed("ui_cancel"):
		if tile_mode:
			erase_tile()
			
			
func _get_cell_coords(tilemap:Node2D):
	return floor((global_position-tilemap.global_position)/16)

func set_place(new_place:bool):
	can_place = new_place

func place_tile():
	var tilemap:TileMapLayer = level_editor.current_level.find_child("TileMapLayer")
	var coords = _get_cell_coords(tilemap)
	var source_id = 0
	var atlas_coords = current_tile
	#tilemap.set_cell(coords, source_id, atlas_coords)
	tilemap.set_cells_terrain_connect([coords],terrain_set, terrain)
	
func erase_tile():
	var tilemap:TileMapLayer = level_editor.current_level.find_child("TileMapLayer")
	var coords = _get_cell_coords(tilemap)

	tilemap.erase_cell(coords)
	var cells:Array = []
	for i in range(-1,2):
		for j in range(-1,2):
			var neighbour_coords:Vector2 = Vector2(coords.x+i, coords.y+j)
			if i == 0 and j == 0 or tilemap.get_cell_tile_data(neighbour_coords) == null:
				pass
				continue
			# print("Yea, %s" % tilemap.get_cell_tile_data(neighbour_coords))
			tilemap.erase_cell(neighbour_coords)
			
			cells.append(neighbour_coords)
	tilemap.set_cells_terrain_connect(cells,terrain_set, terrain)
	# tilemap.update(cells,terrain_set, terrain, ignore_empty_cells)
	#tilemap.set_cells_terrain_connect([coords],terrain_set, terrain)
	#(coords, source_id, atlas_coords)
