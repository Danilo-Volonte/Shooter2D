extends Node2D

var throotle: float = 0.0 # Acceleratore
var velocity: float = 0.0
var steer: float = 4.0
var acceleration: float = 100.0
var friction: float = 150.0
var steerStrengt: float = 4.0

func _physics_process(delta: float) -> void:
	throotle = Input.get_action_strength("go")
	steer = Input.get_axis("left", "right") #se schiacci tutte e due soltanto la prima a essere schiacciata funziona
	apply_throotle(delta)
	apply_rotation(delta)
	position += transform.x * velocity * delta


func apply_throotle(delta: float) -> void:
	if throotle > 0:
		velocity += acceleration * delta
	else:
		velocity -= friction * delta

	velocity = clampf(velocity, 0, 300)

func apply_rotation(delta: float) -> void:
	rotate(steerStrengt * delta * steer)
