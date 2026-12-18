extends Node2D
@onready var retry: Button = $UI/retry
@onready var cam_noisy: AnimatedSprite2D = $UI/cam_noisy
@export var noicy_animated: AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	noicy_animated.play(&"switch")
	retry.pressed.connect(change_to_menu)

func change_to_menu()->void:
	var a: PackedScene = load("res://screen/mainstart.tscn")
	get_tree().change_scene_to_packed(a)
