extends Node2D

@onready var cam: Camera2D = $cam
@onready var sc_l: Area2D = $UI/sc_L
@onready var sc_r: Area2D = $UI/sc_R
@onready var area_door: Area2D = $area_door
@onready var office: AnimatedSprite2D = $office
@onready var camera_system: Node = $camera_system
@onready var enemy_ai: Node = $enemy_ai
@onready var anim_jmp: AnimatedSprite2D = $UI/anim_jmp
@onready var lb_time: Label = $UI/lb_time
@onready var pb_power: ProgressBar = $UI/pb_power







var scroll_direction: int
var office_state: String = ""
var door: bool
var hover_DoorButton: bool
var on_jmp: bool

var gametime: float
var hour: int

func _ready() -> void:
	sc_l.mouse_entered.connect(hover_left)
	sc_r.mouse_entered.connect(hover_right)
	sc_l.mouse_exited.connect(exit_mouse)
	sc_r.mouse_exited.connect(exit_mouse)
	area_door.mouse_entered.connect(hover_door)
	area_door.mouse_exited.connect(exit_hover_door)
	anim_jmp.hide()
	anim_jmp.stop()
	
func _process(delta: float) -> void:
	if not on_jmp:
		scrolling(delta)
		office_mechanic(delta)
		door_input()
		
		if gametime < 5.0:
			gametime += delta
		else:
			changetime()
			gametime = 0
	else:
		office.rotation_degrees = randi_range(-2,2)
		office_state = "default"
		camera_system.area_camera_hover.hide()
		camera_system.lb_camera_bar.hide()
		if camera_system.on_monitor:
			camera_system.toggle_monitor()
	office.play(office_state)
	
func hover_right() -> void:
	scroll_direction = 1
	
func hover_left() -> void:
	scroll_direction = -1
	
func exit_mouse() -> void:
	scroll_direction = 0
	
func toggle_door() -> void:
	door = !door
	$grp_sfx/door.stop()
	$grp_sfx/door.play()
	
func hover_door() -> void:
	hover_DoorButton = true
	
func exit_hover_door() -> void:
	hover_DoorButton = false
	
func door_input() -> void:
	if camera_system.on_monitor or not hover_DoorButton:
		return
	if Input.is_action_just_pressed("left click") and pb_power.value > 0:
		toggle_door()
		
func office_mechanic(d: float) -> void:
	if not door:
		if Input.is_action_pressed("flashlight") and not camera_system.on_monitor:
			if not $grp_sfx/light.playing:
				$grp_sfx/light.play()
				
			if enemy_ai.enemy_posIndex == 2:
				office_state = "light_on_enemy"
			else:
				office_state = "light_on"
		else:
			office_state = "default"
			$grp_sfx/light.stop()
	else:
		office_state = "door"
		if pb_power.value > 0:
			pb_power.value -= d
		else:
			pb_power.value = 0
			toggle_door()
		
	
func scrolling(d: float) -> void:
	if not camera_system.on_monitor:
		if scroll_direction == 1:
			if cam.position.x < 960:
				cam.position.x += d* 500
			else:
				cam.position.x = 960
		elif scroll_direction == -1:
			if cam.position.x > 640:
				cam.position.x -= d * 500
			else:
				cam.position.x = 640
				
func jmp_trigger() -> void:
	$grp_sfx/jmp.play()
	anim_jmp.play()
	anim_jmp.show()
	on_jmp = true
	await anim_jmp.animation_finished
	var a: PackedScene = load("res://scenes/gameover.tscn")
	get_tree().change_scene_to_packed(a)
	
func changetime() -> void:
	hour += 1
	lb_time.text = str(hour)+"AM"
	
	if hour == 6:
		var a: PackedScene = load("res://scenes/victory.tscn")
		get_tree().change_scene_to_packed(a)
