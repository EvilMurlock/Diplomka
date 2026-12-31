extends VBoxContainer

@export var window:Window
@export var line_edit:LineEdit

func _ready() -> void:
	window.about_to_popup.connect(find_saved_games)
	
func find_saved_games():
	var dir := DirAccess.open(GameData.LEVEL_FOLDER_PATH)
	if dir == null: printerr("Could not open folder"); return
	dir.list_dir_begin()
	for file: String in dir.get_files():
		var lenght_without_extention = len(file) - len(GameData.LEVEL_FILE_EXTENTION)
		var file_name:String = file.substr(0, lenght_without_extention)
		var new_button:Button = Button.new()
		add_child(new_button)
		new_button.text = file_name
		new_button.pressed.connect(change_displayed_name.bind(file_name))
		#var resource := load(dir.get_current_dir() + "/" + file)
		print("Loading %s" % file_name)
		
		
func change_displayed_name(name:String):
	line_edit.text = name
