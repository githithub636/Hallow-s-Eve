extends CharacterBody2D

@onready var movezone = $"../Player/Area2D/CollisionShape2D"

@onready var player = $"../Player"

@onready var flicker = $"."

@export var speed: float = 200.0


func create_follow_point() -> Vector2:
	var circle = movezone as CircleShape2D
	var grr = movezone.shape.radius
	var angle = randf() * TAU
	var distance = grr * sqrt(randf())
	var offset = Vector2.RIGHT.rotated(angle) * distance
	return movezone.global_position + offset


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_collision_exception_with(flicker)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	if !$NavigationAgent2D.is_target_reached():
		var nav_point_direction = to_local($NavigationAgent2D.get_next_path_position()).normalized()
		var new_velocity = nav_point_direction * speed
		$NavigationAgent2D.set_velocity(new_velocity)
		
		move_and_slide()
		


func _on_timer_timeout() -> void:
	var follow_point = create_follow_point()
	$NavigationAgent2D.target_position = player.position


func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity
	pass
