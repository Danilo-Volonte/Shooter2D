extends Node2D

const bullet = preload("res://bullet.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	rotation_degrees = wrap(rotation_degrees, 0, 360)
	if(rotation_degrees > 90 or rotation_degrees < 270):
		scale.y = -1
	else:
		scale.y = 1
		
	if(Input.is_action_pressed("shoot")):
		var bulletInstance = bullet.instantiate()
		get_tree().root.add_child(bulletInstance)
		bulletInstance.global_position = global_position
		bulletInstance.rotation = rotation
