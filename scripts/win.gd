extends Node2D
@onready var children: AudioStreamPlayer = $sound/children
@onready var label: Label = $UI/Label


func _ready() -> void:
	children.play()
	
	var tween := create_tween().set_loops()
	tween.tween_property(label, "modulate:a", 0.0, 0.25)
	tween.tween_property(label, "modulate:a", 1.0, 0.25)
	await get_tree().create_timer(3.0).timeout
	var a: PackedScene = load("res://screen/mainstart.tscn")
	get_tree().change_scene_to_packed(a)
