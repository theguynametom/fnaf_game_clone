extends Node

@export var cam_btns: Array [Button]

@onready var monitor_anim: AnimatedSprite2D = $"../UI/monitor_anim"
@onready var camera_ui: Control = $"../UI/CAMERA UI"
@onready var area_camera_hover: Area2D = $"../UI/area_cameraHover"
@onready var lb_camera_bar: Label = $"../UI/lb_cameraBar"
@onready var camrooms: AnimatedSprite2D = $"../UI/CAMERA UI/camrooms"
@onready var _static: AnimatedSprite2D = $"../UI/CAMERA UI/static"
@onready var enemy_ai: Node = $"../enemy_ai"



var on_monitor: bool
var cam_index: int = 1

func _ready() -> void:
	camera_ui.hide()
	monitor_anim.hide()
	monitor_anim.stop()
	area_camera_hover.mouse_entered.connect(toggle_monitor)
	area_camera_hover.mouse_exited.connect(exit_hover)
	change_camera()
	
	for c in cam_btns.size():
		cam_btns[c].pressed.connect(switch_camera.bind(c+1))
		
func _process(delta: float) -> void:
	if _static.modulate.a > 0.1:
		_static.modulate.a -= delta * 4
		
func toggle_monitor() -> void:
	if monitor_anim.is_playing():
		return
	lb_camera_bar.hide()
	on_monitor = !on_monitor
	
	if on_monitor:
		$"../grp_sfx/monitor_flipDown".stop()
		$"../grp_sfx/monitor_flip".play()
		monitor_anim.play()
		monitor_anim.show()
		await monitor_anim.animation_finished
		camera_ui.show()
		monitor_anim.hide()
	else:
		$"../grp_sfx/monitor_flip".stop()
		$"../grp_sfx/monitor_flipDown".play()
		monitor_anim.show()
		monitor_anim.play_backwards()
		camera_ui.hide()
		await monitor_anim.animation_finished
		monitor_anim.hide()
		
func exit_hover() -> void:
	lb_camera_bar.show()
	
func switch_camera(val: int) -> void:
	cam_index = val
	change_camera()
	$"../grp_sfx/camera_blip".play()
	
func change_camera() -> void:
	_static.modulate.a = 1.0
	match cam_index:
		1:
			if enemy_ai.enemy_posIndex == 0:
				camrooms.play("C1")
			else:
				camrooms.play("C1_null")
		2:
			if enemy_ai.enemy_posIndex == 1:
				camrooms.play("C2_enemy")
			else:
				camrooms.play("C2")
