extends Node2D

func _ready() -> void:
	var main = get_tree().get_first_node_in_group("root")
	if main.coins.has(global_position):
		call_deferred("queue_free")


func _on_area_2d_body_entered(_body: Node2D) -> void:
	var main = get_tree().get_first_node_in_group("root")

	var tween = create_tween()
	tween.tween_property($Blahaj, "modulate:a", 0, 0.3)
	tween.tween_property($Blahaj, "scale", $Blahaj.scale*1.5, 0.3)
	await tween.finished
	if not main.coins.has(global_position):
		main.coins.append(global_position)
	call_deferred("queue_free")
