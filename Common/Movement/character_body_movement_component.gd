extends Node
class_name CharacterbodyMovementComponent

@export var movement_input:Vector2Container

var body:CharacterBody2D

@export var acceleration:float = 50
@export var deceleration:float = 100
var movement_dir:Vector2 = Vector2.ZERO
@export var maximum_speed:float = 10
@export var speed:float = 10
var movement_locked:Array[Node] = []

func _ready():

	body = $".."
	# if 1 != multiplayer.get_unique_id():
	#	set_process(false)
	#	set_physics_process(false)
	
func _physics_process(delta: float) -> void:

	updateMovementDirection()
	if movement_locked.size() == 0:
		if not $"../../state".is_free():
			movement_dir = Vector2.ZERO
		# body.apply_impulse(movement_dir.normalized()*acceleration) # already applies delta internaly
		var velocity = body.velocity
		var desired_velocity = movement_dir*maximum_speed
		var change_desired_velocity = desired_velocity - velocity
		var change_direction = change_desired_velocity.normalized()


		
		if (change_direction.x > 0 and velocity.x >= 0
		or change_direction.x < 0 and velocity.x <= 0):
			if abs(change_desired_velocity.x) < change_direction.x*acceleration:
				velocity.x = desired_velocity.x
			else:
				velocity.x += change_direction.x*acceleration
		elif (change_direction.x > 0 and velocity.x <= 0
		or change_direction.x < 0 and velocity.x >= 0):
			if abs(change_desired_velocity.x) < change_direction.x*deceleration:
				velocity.x = desired_velocity.x
			else:
				velocity.x += change_direction.x*deceleration
			
		if (change_direction.y > 0 and velocity.y >= 0
		or change_direction.y < 0 and velocity.y <= 0):
			if abs(change_desired_velocity.y) < change_direction.y*acceleration:
				velocity.y = desired_velocity.y
			else:
				velocity.y += change_direction.y*acceleration
		elif (change_direction.y > 0 and velocity.y <= 0
		or change_direction.y < 0 and velocity.y >= 0):
			if abs(change_desired_velocity.y) < change_direction.y*deceleration:
				velocity.y = desired_velocity.y
			else:
				velocity.y += change_direction.y*deceleration
			
		#velocity += change_direction*acceleration
		
		if velocity.length() > 2000:
			velocity = velocity*0.8
		body.velocity = velocity
		
		for i in body.get_slide_collision_count():
			var c:KinematicCollision2D = body.get_slide_collision(i)
			
			if c.get_collider() is RigidBody2D:
				c.get_collider().apply_force(-c.get_normal() * 5000)
			if c.get_collider() is CharacterBody2D:
				var push_dir:Vector2 = -c.get_normal()
				var velocity_dif:float = body.velocity.dot(push_dir) - c.get_collider().velocity.dot(push_dir)
				velocity_dif = max(0, velocity_dif)
				
				#var mass_ratio:float = min (1, body.mass/c.get_collider().mass)
				var push_force:float = 8#mass_ratio
				
				var velocity_change:Vector2 = push_dir * velocity_dif * push_force
				#if c.get_collider().velocity < velocity:
				c.get_collider().velocity += velocity_change
				# print(str(velocity_change)+ " BODY: " +str($"../..".name))
			
		body.move_and_slide()
func updateMovementDirection():
	movement_dir = movement_input.value	
