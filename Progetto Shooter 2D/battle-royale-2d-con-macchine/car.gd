extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("go")):
		position.y += 1
	else:
		if(Input.is_action_just_pressed("brake")):
			position.y -= 1
		else:
			if(Input.is_action_just_pressed("left")):
				position.x -= 1
			else:
				if(Input.is_action_just_pressed("rigth")):
					position.x += 1
