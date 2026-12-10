extends Node2D

@export var btn_start: Button


func _ready() -> void:
	btn_start.pressed.connect(start_game)
	
func start_game() -> void:
	var a: PackedScene = load("res://scenes/night_start.tscn")
	get_tree().change_scene_to_packed(a)
