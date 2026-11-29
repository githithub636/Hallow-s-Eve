
extends CharacterBody2D




@export var speed: float = 200.0
@export var arrival_threshold: float = 4.0


@export var player: Node2D
# Called when the node enters the scene tree for the first time.
	
var target_pos = player.follow_point

func _ready() -> void:
	print(player.follow_point)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	var distance := global_position.distance_to(target_pos)

	if distance > arrival_threshold:
		var direction := global_position.direction_to(target_pos)
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()
