extends CharacterBody2D

@onready var movezone = $"../Player/Area2D/CollisionShape2D"

func follow_point() -> Vector2:
	var circle = movezone as CircleShape2D
	var grr = movezone.shape.radius
	var angle = randf() * TAU
	var distance = grr * sqrt(randf())
	var offset = Vector2.RIGHT.rotated(angle) * distance
	return movezone.global_position + offset


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(follow_point())
	position = follow_point()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
