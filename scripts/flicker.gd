extends CharacterBody2D

@export var speed: float = 200.0
@export var arrival_threshold: float = 4.0
@export var player: Player

var target_pos: Vector2


func _ready() -> void:
	target_pos = player.follow_point()


func _physics_process(delta: float) -> void:
	var distance := global_position.distance_to(target_pos)

	if distance > arrival_threshold:
		var direction := global_position.direction_to(target_pos)
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()
