extends Node2D


func _ready() -> void:
	await get_tree().create_timer(3.0).timeout
	var a: PackedScene = load("res://scenes/mainmenu.tscn")
	get_tree().change_scene_to_packed(a)
