extends Node2D
@onready var retry: Button = $UI/retry


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	retry.pressed.connect(change_to_menu)

func change_to_menu()->void:
	var a: PackedScene = load("res://screen/mainstart.tscn")
	get_tree().change_scene_to_packed(a)
