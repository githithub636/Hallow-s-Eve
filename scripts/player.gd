class_name Player
extends CharacterBody2D

@export var speed: float = 200.0
@export var arrival_threshold: float = 4.0
@export var player: Player

var target_pos: Vector2


func _ready() -> void:
	target_pos = get_random_point_in_circle(player.follow_area)


func get_random_point_in_circle(area: Area2D) -> Vector2:
	var collision: CollisionShape2D = area.get_node("CollisionShape2D")
	var circle := collision.shape as CircleShape2D

	var angle := randf() * TAU
	var radius := sqrt(randf()) * circle.radius

	var offset := Vector2(cos(angle), sin(angle)) * radius
	return collision.global_position + offset


func _physics_process(delta: float) -> void:
	var distance := global_position.distance_to(target_pos)

	if distance > arrival_threshold:
		var direction := global_position.direction_to(target_pos)
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()
