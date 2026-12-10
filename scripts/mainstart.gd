extends Node2D

@export var PLAY: Button

func _ready() -> void:
	PLAY.pressed.connect(start_game)

func start_game() -> void:
	var a: PackedScene = load("res://screen/night_start.tscn")
	get_tree().change_scene_to_packed(a)
