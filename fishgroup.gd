extends RigidBody2D
var offset = 0.0
var inity = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	offset = randf_range(0, PI)
	inity = global_position.y

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	apply_central_force(Vector2(sin($Timer.time_left+offset)*100, (-5 if inity + 100*offset < global_position.y else 0)).rotated(global_rotation))
