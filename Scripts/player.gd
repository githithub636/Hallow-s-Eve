extends CharacterBody2D

var direction: Vector2 =  Vector2.ZERO



@export var speed: float = 150
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	direction = Vector2.ZERO
	
	direction.x = Input.get_axis("left","right")
	direction.y = Input.get_axis("up","down")
	if direction != Vector2.ZERO:
		direction = direction.normalized()
	
	if Input.is_action_pressed("shift"):
		speed = 200
		throw_flicker()
	else:
		speed = 150
	
	velocity = direction * speed
	move_and_slide()

func throw_flicker():
	if not get_tree().get_nodes_in_group("flickers").is_empty():
		var target_flicker = get_tree().get_first_node_in_group("flickers")
		print(target_flicker)
