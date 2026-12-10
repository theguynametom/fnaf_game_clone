extends Node

@onready var cam_animated: AnimatedSprite2D = $"../UI/cam_animated"
@onready var camera_ui: Control = $"../UI/camera_UI"
@onready var camera_hover: Area2D = $"../UI/cameraHover"
@onready var cam_bar: Label = $"../UI/cam_bar"

var on_cam:bool
var busy: bool=false

func _ready() -> void:
	camera_ui.hide()
	cam_animated.stop()
	cam_animated.hide()
	camera_hover.mouse_entered.connect(toggle_monitor)
	camera_hover.mouse_exited.connect(exit_cam)

func toggle_monitor()->void:
	if busy:
		return
	busy=true
	cam_bar.hide()
	on_cam = not on_cam
	
	if on_cam:
		cam_animated.play()
		cam_animated.show()
		await cam_animated.animation_finished
		camera_ui.show()
		cam_animated.hide()
	else:
		cam_animated.show()
		cam_animated.play_backwards()
		camera_ui.hide()
		await cam_animated.animation_finished
		cam_animated.hide()
	busy=false
func exit_cam()->void:
	cam_bar.show()
