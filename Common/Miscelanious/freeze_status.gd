extends Node2D


@export var duration:float = 5
var time_elapsed
var body:Node2D
var speed
var weapon
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	time_elapsed = 0
	
	body = get_parent()
	if body.get_parent().name == "GeneralCas":
		duration = 1
	if body.get_parent().find_child("TimeDrop") != null:
		queue_free()
		return
	var mov_in = body.find_child("movement_controller")
	if mov_in == null:
		# we are attacking food:
		return
	body.set_modulate(Color.AQUA)
	speed = body.find_child("movement_controller").maximum_speed
	body.find_child("movement_controller").maximum_speed = 0
	body.find_child("Sprite").set_modulate(Color.AQUA)
	weapon = body.get_parent().find_child("BulletWeapon")
	if weapon != null:
		weapon.frozen = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_elapsed += delta
	if time_elapsed > duration:
		body.set_modulate(Color.WHITE)
		body.find_child("Sprite").set_modulate(Color.WHITE)
		body.find_child("movement_controller").maximum_speed = speed
		if weapon != null:
			weapon.frozen = false
		queue_free()
