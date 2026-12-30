extends RigidBody2D
var stretch = 1
const speed = 1 #10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for rootnode in get_tree().get_nodes_in_group("root"):
		global_position = rootnode.playerposition


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var velx = Input.get_axis("left", "right")
	if velx :
		apply_central_force(speed * Vector2(velx*375*mass,0)+Vector2(velx*250*mass,0).rotated(global_rotation))
		stretch = velx

	if Input.is_action_pressed("up"):
		apply_central_force(speed * Vector2(0,-625*mass))
		#apply_torque(stretch*-500)
		toangle(-0.5*stretch, 1000*mass)
	elif Input.is_action_pressed("down"):
		apply_central_force(speed * Vector2(0,625*mass))
		toangle(0.5*stretch, 1000*mass)
	else:
		toangle(0, 625*mass)
	$Icon/Fish.scale.x = move_toward($Icon/Fish.scale.x, stretch*0.1, delta)
	
	if rotation > 1.5 :
		toangle(1.5, 1000*mass)
	if rotation <- 1.5 :
		toangle(-1.5, 1000*mass)
		
	$CanvasModulate.color.b = clamp((128 - position.y / 50)/256,0,1)
	$CanvasModulate.color.r = clamp((64 - position.y / 50)/256,0,1)
	$CanvasModulate.color.g = clamp((64 - position.y / 50)/256,0,1)

func toangle(angle : float, torque : float):
	if angle > rotation:
		apply_torque(torque)
	else :
		apply_torque(-torque)
