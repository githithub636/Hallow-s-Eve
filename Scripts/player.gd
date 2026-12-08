extends CharacterBody2D

var direction: Vector2 =  Vector2.ZERO

var flickers

var target_flicker
var mouse_l
var mouse_g
var distance

@export var speed: float = 150
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	flickers = get_tree().get_nodes_in_group("flickers")
	throw_flicker()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mouse_l = get_local_mouse_position()
	mouse_g = target_flicker.get_global_mouse_position()
	distance = position.distance_to(mouse_g)
	if Input.is_action_just_pressed("LMB"):
		throw_flicker()
		if get_tree().get_nodes_in_group("flickers").size() > 0:
			target_flicker.LaunchProjectile(position, mouse_l, distance, 60)
	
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
	
	
func throw_flicker():
	if not get_tree().get_nodes_in_group("flickers").is_empty():
		target_flicker = get_tree().get_first_node_in_group("flickers")
		
	
