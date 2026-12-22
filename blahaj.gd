extends RigidBody2D
var offset = 0.0
var inity = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	offset = randf_range(0, PI)
	inity = global_position.y

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	apply_central_force(Vector2(sin($Timer.time_left/2+offset)*30, (-2 if inity + 100*offset < global_position.y else 0)).rotated(global_rotation))
	var target = 1 if sin($Timer.time_left/2+offset) > 0 else -1
	$Icon/Fish.scale.x = move_toward($Icon/Fish.scale.x, -0.7 * target, delta)
	toangle(sin($Timer.time_left/5+offset)*0.1, 50)
	if rotation > 0.2 :
		toangle(0, 100)
	if rotation <- 0.2 :
		toangle(0, 100)
func toangle(angle : float, torque : float):
	if angle > rotation:
		apply_torque(torque)
	elif angle < rotation :
		apply_torque(-torque)
