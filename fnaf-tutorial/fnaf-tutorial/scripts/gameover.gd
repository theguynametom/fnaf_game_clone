extends Node2D

@onready var btn_retry: Button = $UI/btn_retry
@onready var btn_tomenu: Button = $UI/btn_tomenu

func _ready() -> void:
	btn_retry.pressed.connect(change_scn.bind("res://scenes/maingame.tscn"))
	btn_tomenu.pressed.connect(change_scn.bind("res://scenes/mainmenu.tscn"))


func change_scn(pth: String) -> void:
	var a: PackedScene = load(pth)
	get_tree().change_scene_to_packed(a)
