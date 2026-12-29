extends Node2D
@export_file("*.tscn") var file : String = "res://world.tscn"

func _on_area_2d_body_entered(body: Node2D) -> void:
	for rootnode in get_tree().get_nodes_in_group("root"):
		rootnode.playerposition = body.global_position
		rootnode.set_scene(file)
	call_deferred("queue_free")
