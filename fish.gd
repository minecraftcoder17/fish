extends RigidBody2D
var stretch = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velx = Input.get_axis("left", "right")
	if velx :
		apply_central_force(Vector2(velx*50,0).rotated(global_rotation))
		stretch = velx

	if Input.is_action_pressed("up"):
		apply_central_force(Vector2(0,-50))
		#apply_torque(stretch*-500)
		toangle(-0.5*stretch, 80)
	elif Input.is_action_pressed("down"):
		apply_central_force(Vector2(0,50))
		toangle(0.5*stretch, 80)
	else:
		toangle(0, 50)
	$Icon/Fish.scale.x = move_toward($Icon/Fish.scale.x, stretch*0.1, delta)
	
	if rotation > 1.5 :
		toangle(1.5, 80)
	if rotation <- 1.5 :
		toangle(-1.5, 80)
func toangle(angle : float, torque : float):
	if angle > rotation:
		apply_torque(torque)
	else :
		apply_torque(-torque)
