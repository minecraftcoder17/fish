extends RigidBody2D
var offset = 0.0
var inity = 0.0

func _ready() -> void:
	offset = randf_range(0, PI)
	inity = global_position.y

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	apply_central_force(Vector2(0, (-0.02 * (global_position.y - inity))).rotated(global_rotation))
	#var target = 1 if sin($Timer.time_left+offset) > 0 else -1
	#$Icon/Fish.scale.x = move_toward($Icon/Fish.scale.x, target, delta*3)
	toangle(sin($Timer.time_left/5+offset)*0.1, 100)
	if rotation > 0.1 :
		toangle(0, 450)
	if rotation <- 0.1 :
		toangle(0, 450)
func toangle(angle : float, torque : float):
	if angle > rotation:
		apply_torque(torque)
	elif angle < rotation :
		apply_torque(-torque)
