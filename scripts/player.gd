class_name Player
extends CharacterBody2D

var direction: Vector2 =  Vector2.ZERO

@onready var follow_area: Area2D = $FollowArea

@export var speed: float = 150

@export var target_node: CharacterBody2D # You can also specify the exact type, like Sprite2D or CharacterBody2D

func _ready():
	if target_node:
		target_node.get_random_follow_point()
# Called when the node enters the scene tree for the first time.



func get_random_follow_point() -> Vector2:
	var collision: CollisionShape2D = follow_area.get_node("CollisionShape2D")
	var circle := collision.shape as CircleShape2D
	var angle := randf() * TAU
	var radius := sqrt(randf()) * circle.radius
	return collision.global_position + Vector2(cos(angle), sin(angle)) * radius



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	direction = Vector2.ZERO
	
	direction.x = Input.get_axis("left","right")
	direction.y = Input.get_axis("up","down")
	if direction != Vector2.ZERO:
		direction = direction.normalized()
	
	if Input.is_action_pressed("shift"):
		speed = 200
		print(get_random_follow_point())
	else:
		speed = 150
	
	velocity = direction * speed
	move_and_slide()
