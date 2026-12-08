extends CharacterBody2D

@onready var movezone = $"../Player/Area2D/CollisionShape2D"
@onready var player = $"../Player"
@onready var flicker = $".."

@export var speed: float = 200.0
@export var initial_speed: float = 0
@export var throw_angle_degrees: float = 0
@export var gravity: float = 9.8
@export var time: float = 0.0
@export var max_distance: float = 100
@export var z_axis = 0.0 # Simulate throwing the projectile on the z-axis by adding the z-axis to the y-axis
@export var is_launch: bool = false
@export var time_mult: float = 6.0


var initial_position: Vector2 
var throw_direction: Vector2 
var distance
var mouse_l
var mouse_g
var picked_flicker

func create_follow_point() -> Vector2:
	var circle = movezone as CircleShape2D
	var grr = movezone.shape.radius
	var angle = randf() * TAU
	var distance = grr * sqrt(randf())
	var offset = Vector2.RIGHT.rotated(angle) * distance
	return movezone.global_position + offset


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("flickers")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	get_throw_variable(delta)
	throw()
	
	
func _physics_process(delta: float) -> void:
	#if !$NavigationAgent2D.is_target_reached():
		#var nav_point_direction = to_local($NavigationAgent2D.get_next_path_position()).normalized()
		#var new_velocity = nav_point_direction * speed
		#$NavigationAgent2D.set_velocity(new_velocity)
		#
		#move_and_slide()
		pass


func _on_timer_timeout() -> void:
	var follow_point = create_follow_point()
	$NavigationAgent2D.target_position = player.position


func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity
	pass
	
func get_throw_variable(delta):
	mouse_l = player.get_local_mouse_position()
	mouse_g = get_global_mouse_position()
	distance = player.position.distance_to(mouse_g)
	time += delta * time_mult

func throw():
	if Input.is_action_just_pressed("shift"):
		LaunchProjectile(player.position, mouse_l, distance, 60)
		
	if is_launch:
		z_axis = initial_speed * sin(deg_to_rad(throw_angle_degrees)) * time - 0.5 * gravity * pow(time, 2)
		
		# If has not touched the ground yet
		if z_axis > 0:
			var x_axis: float = initial_speed * cos(deg_to_rad(throw_angle_degrees)) * time
			global_position = initial_position + throw_direction * x_axis ## Move everything along the 'x-axis'
			
			$AnimatedSprite2D.position.y = -z_axis # Move only the projectile along the y axis based on the simulated z-axis
			#$Shadow.position.y = -z_axis # Move only the projectile along the y axis based on the simulated z-axis
			
		if z_axis < 0:
			$Shadow.position = $AnimatedSprite2D.position - Vector2(0,-1)
			
	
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
	remove_from_group("flickers")
