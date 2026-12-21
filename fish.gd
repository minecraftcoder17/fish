extends RigidBody2D
var stretch = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velx = Input.get_axis("left", "right")
	if velx :
		apply_central_force(Vector2(velx*500,0).rotated(global_rotation))
		stretch = velx

	if Input.is_action_pressed("up"):
		apply_central_force(Vector2(0,-200))
		#apply_torque(stretch*-500)
		toangle(-0.5*stretch, 800)
	elif Input.is_action_pressed("down"):
		apply_central_force(Vector2(0,500))
		toangle(0.5*stretch, 800)
	else:
		toangle(0, 500)
	$Icon/Fish.scale.x = move_toward($Icon/Fish.scale.x, stretch*0.1, delta)
	
func toangle(angle : float, torque : float):
	if angle > rotation:
		apply_torque(torque)
	else :
		apply_torque(-torque)
