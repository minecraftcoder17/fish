extends Node2D
var world1 = preload("res://home.tscn")
var currentscene = "res://home.tscn"
var playerposition = Vector2(0,0)
var coins = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var scene = world1.instantiate()
	add_child(scene)
	var tween2 = create_tween()
	tween2.tween_property($CanvasLayer/ColorRect, "color:a", 0, 0.5)
	await tween2.finished

func reload() -> void:
	var tween = create_tween()
	tween.tween_property($CanvasLayer/ColorRect, "color:a", 1, 0.5)
	await tween.finished
	for worldnode in get_tree().get_nodes_in_group("world"):
		worldnode.call_deferred("queue_free")
	var scene = load(currentscene).instantiate()
	add_child(scene)
	var tween2 = create_tween()
	tween2.tween_property($CanvasLayer/ColorRect, "color:a", 0, 0.5)
	await tween2.finished

func set_scene(setscene : String) -> void:
	var tween = create_tween()
	tween.tween_property($CanvasLayer/ColorRect, "color:a", 1, 0.5)
	await tween.finished
	currentscene = setscene
	for worldnode in get_tree().get_nodes_in_group("world"):
		worldnode.call_deferred("queue_free")
	var scene = load(currentscene).instantiate()
	call_deferred("add_child", scene)
	var tween2 = create_tween()
	tween2.tween_property($CanvasLayer/ColorRect, "color:a", 0, 0.5)
	await tween2.finished
	
func _process(_delta: float) -> void:

	$CanvasLayer/Label.text = "Coins : "+str(coins.size())+"/15"
	$CanvasLayer/Label.visible = coins.size()>= 1 and coins.size()< 15
	if coins.size() == 15 and currentscene != "res://end.tscn":
		currentscene = "res://end.tscn"
		set_scene("res://end.tscn")
