extends CharacterBody2D

var direction: Vector2 =  Vector2.ZERO

@export var speed: float = 150
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	direction = Vector2.ZERO
	
	direction.x = Input.get_axis("left","right")
	direction.y = Input.get_axis("up","down")
	if direction != Vector2.ZERO:
		direction = direction.normalized()
	
	if Input.is_action_pressed("shift"):
		speed = 200
	else:
		speed = 150
	
	velocity = direction * speed
	move_and_slide()
