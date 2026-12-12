extends Button

@export var cam_number: int
@export var room_container: Node2D
@export var room: AnimatedSprite2D
@export_group("Internal Refernce")
@export var number_laber: Label
@export var noicy_animated: AnimationPlayer
@onready var photo_click: AudioStreamPlayer = $"../../../../sfx/PhotoClick"


func _ready() -> void:
	pressed.connect(on_press)
	number_laber.text = "C" + str(cam_number)


func on_press() -> void:
	for i: Node2D in room_container.get_children():
		i.visible = false
	room.visible = true
	photo_click.play()
	noicy_animated.stop()
	noicy_animated.play(&"switch")
