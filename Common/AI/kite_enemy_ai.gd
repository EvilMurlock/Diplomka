extends Node

var aggro_tracker:AggroTracker
@export var strafing_distance_max:float = 500
@export var strafing_distance_min:float = 200
var strafing_distance:float

@export var steering_factor:float = 1

var ray:RayCast2D
var strafe_angle:float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	aggro_tracker = $"../aggro_tracker"
	ray = $"../body/SteeringRay"
	ray.add_exception($"../body/HurtboxComponent")
	_set_strafe_angle()
	_set_strafing_distance()
func _set_strafe_angle() -> void:
	strafe_angle = [90,-90].pick_random()
	await get_tree().create_timer(randf()*8+2).timeout
	_set_strafe_angle()
func _set_strafing_distance() -> void:
	var scale = strafing_distance_max-strafing_distance_min
	strafing_distance = randf()*scale+strafing_distance_min
	await get_tree().create_timer(randf()*8+2).timeout
	_set_strafing_distance()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var enemy_pos:Vector2
	var my_pos:Vector2 = $"../body".global_position
	var desired_dir:Vector2
	
	if aggro_tracker.chosen_enemy != null:
		enemy_pos = aggro_tracker.chosen_enemy.get_parent().global_position

	if aggro_tracker.chosen_enemy == null:
		desired_dir = Vector2.ZERO
	elif (enemy_pos-my_pos).length() < strafing_distance:
		desired_dir = (enemy_pos - my_pos).normalized().rotated(deg_to_rad(strafe_angle))
	else:
		desired_dir = (enemy_pos - my_pos).normalized()
		#print("Enemy pos: "+str(aggro_tracker.chosen_enemy.get_parent().position))
		#print("Enemy pos: "+str($"../body".position))
		#print("Move dir AI: "+str(move_dir))
		
	var angles:int = 16
	var angle_size:float = 360/angles
	for i in range(angles):
		var rads = deg_to_rad(angle_size*i)
		
		ray.global_rotation = rads
		ray.force_raycast_update()
		var result = ray.is_colliding()
		if result:
			var ray_size = ray.target_position.length()
			var distance = ray.global_transform.origin.distance_to(ray.get_collision_point())
			var closeness = 1-((distance*distance)/(ray_size*ray_size))
			var obstacle_direction = Vector2.from_angle(rads)
			var dir_change = -obstacle_direction*closeness*steering_factor
			desired_dir += dir_change
	#if desired_dir.length() > 1:
	desired_dir = desired_dir.normalized()
	var final_dir = lerp(desired_dir, $"../body/movement_container".value, 0.2)
	$"../body/movement_container".value  = final_dir
