extends Node2D
@export_file("*.tscn") var file : String = "res://world.tscn"

func _on_area_2d_body_entered(_body: Node2D) -> void:
	get_tree().call_deferred("change_scene_to_file", file)
