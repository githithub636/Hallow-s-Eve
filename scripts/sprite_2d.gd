extends Node2D

@onready var player = $"../Player"

@export var initial_speed: float = 0
@export var throw_angle_degrees: float = 0
@export var gravity: float = 9.8
@export var time: float = 0.0
@export var max_distance: float = 100



var initial_position: Vector2 
var throw_direction: Vector2 

var distance = 0

@export var z_axis = 0.0 # Simulate throwing the projectile on the z-axis by adding the z-axis to the y-axis
@export var is_launch: bool = false

@export var time_mult: float = 6.0

var mouse_l

var mouse_g

#func _ready() -> void:
	#initial_position = player.position
func _process(delta):
	mouse_l = player.get_local_mouse_position()
	mouse_g = get_global_mouse_position()
	distance = player.position.distance_to(mouse_g)
	time += delta * time_mult
	
	
	## PRESS L TO THROW THE BALL
	if Input.is_action_just_pressed("shift"):
		LaunchProjectile(player.position, mouse_l, distance, 60)
		
	if is_launch:
		z_axis = initial_speed * sin(deg_to_rad(throw_angle_degrees)) * time - 0.5 * gravity * pow(time, 2)
		
		# If has not touched the ground yet
		if z_axis >= 0:
			var x_axis: float = initial_speed * cos(deg_to_rad(throw_angle_degrees)) * time
			global_position = initial_position + throw_direction * x_axis ## Move everything along the 'x-axis'
			
			$Pikmin.position.y = -z_axis # Move only the projectile along the y axis based on the simulated z-axis
			

func LaunchProjectile(initial_pos: Vector2, direction: Vector2, desired_distance: float, desired_angle_deg: float):
	initial_position = initial_pos
	throw_direction = direction.normalized()
	if desired_distance > max_distance:
		desired_distance = max_distance
	
	throw_angle_degrees = desired_angle_deg
	# Find initial speed based on desired distance (R) and desired angle (theta)
	initial_speed = pow(desired_distance * gravity / sin(2 * deg_to_rad(desired_angle_deg)), 0.5)
	
	global_position = initial_position
	time = 0.0
	
	z_axis = 0
	is_launch = true
