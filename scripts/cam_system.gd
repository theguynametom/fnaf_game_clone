extends Node

@onready var cam_animated: AnimatedSprite2D = $"../UI/cam_animated"
@onready var camera_ui: Control = $"../UI/camera_UI"
@onready var camera_hover: Area2D = $"../UI/cameraHover"
@onready var cam_bar: Label = $"../UI/cam_bar"
@onready var room: Node2D = $"../UI/camera_UI/room"
@onready var red_dot: AnimatedSprite2D = $"../UI/camera_UI/redDot"
@export var noicy_animated: AnimationPlayer
@onready var open_monitor: AudioStreamPlayer = $"../sfx/FlashCameraForHooddtrap"
@onready var bonnie_ai: Node2D = $"../animatronic/bonnie_ai"
@onready var global_ai: Node = $"../animatronic/global_ai"
@onready var jumpscared: AnimatedSprite2D = $"../jumpscared"
@onready var time: Label = $"../time"
@onready var maingame: Node2D = $".."


var on_cam:bool
var busy: bool=false
var gameTime: float
var hour: int
func _ready() -> void:
	camera_ui.hide()
	room.hide()
	cam_animated.stop()
	cam_animated.hide()
	camera_hover.mouse_entered.connect(toggle_monitor)
	camera_hover.mouse_exited.connect(exit_cam)
func _process(delta: float) -> void:
	update_camera()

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
		open_monitor.pitch_scale=1.05
		open_monitor.play()
		camera_ui.show()
		#redDot
		red_dot.play()
		red_dot.show()
		#noicy_cam
		noicy_animated.speed_scale = 1.25
		noicy_animated.stop()
		noicy_animated.play(&"switch")
		room.show()
		cam_animated.hide()
	else:
		cam_animated.show()
		cam_animated.play_backwards()
		camera_ui.hide()
		#redDot
		red_dot.stop()
		red_dot.hide()
		room.hide()
		await cam_animated.animation_finished
		cam_animated.hide()
	busy=false
func exit_cam()->void:
	cam_bar.show()

#animatronic move
func update_camera() -> void:
	var bonnie: String = global_ai.bonnie_pos
	var chica: String = global_ai.chica_pos
	
	room.get_node("stage").play("stage_noBC")
	room.get_node("main_hall").play("default")
	room.get_node("right_hall").play("default")
	room.get_node("right_room").play("default")
	room.get_node("kitchen_hall").play("default")
	room.get_node("left_room").play("default")
	#bonnie
	match bonnie:
		"stage":
			if chica == "stage":
				room.get_node("stage").play("full")
			else:
				room.get_node("stage").play("stage_noC")
		"main_hall":
			if chica == "main_hall":
				room.get_node("main_hall").play("BC")
			else:
				room.get_node("main_hall").play("bonnie")
		"janitor_room":
			room.get_node("right_hall").play("bonnie")
		"right_room":
			room.get_node("right_room").play("bonnie")

	#chica
	match chica:
		"stage":
			if bonnie == "stage":
				room.get_node("stage").play("full")
			else:
				room.get_node("stage").play("stage_noB")
		"main_hall":
			if bonnie == "main_hall":
				room.get_node("main_hall").play("BC")
			else:
				room.get_node("main_hall").play("chica")
		"kitchen":
			room.get_node("kitchen_hall").play("kitchen_C")
		"left_room":
			room.get_node("left_room").play("left_roomC")
