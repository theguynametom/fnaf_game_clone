extends Node2D

@onready var camera_2d: Camera2D = $Camera2D
@onready var left_mouse: Area2D = $UI/left_mouse
@onready var right_mouse: Area2D = $UI/right_mouse
@onready var button_r: Area2D = $button_R
@onready var button_l: Area2D = $button_L
@onready var door_button_l: Area2D = $Door_button_L
@onready var door_button_r: Area2D = $Door_button_R
@onready var office: AnimatedSprite2D = $office
@onready var door_l: Sprite2D = $SdoorL
@onready var door_r: Sprite2D = $SdoorR
@onready var doorsound: AudioStreamPlayer = $sfx/doorsound
@onready var light: AudioStreamPlayer = $sfx/Light
@onready var cam_system: Node = $cam_system
@onready var global_ai: Node = $animatronic/global_ai
@onready var animatronic_door: AudioStreamPlayer = $sfx/AnimatronicInDoor
@onready var ambient_music: AudioStreamPlayer = $sfx/InTheDepths
@onready var jumpscared: AnimatedSprite2D = $jumpscared
@onready var ui: CanvasLayer = $UI
@onready var time: Label = $time
@onready var progress_bar: ProgressBar = $UI/ProgressBar
@onready var power_out: AudioStreamPlayer = $sfx/powerOut



var Scroll_direction: int
var right= 1
var left=-1
var hover_Lbutton: bool
var hover_Rbutton: bool
var doorR: bool
var doorL: bool
var Rhover_door_button: bool
var Lhover_door_button: bool
var office_state: String = ""
var is_jumpScared: bool=false
var gameTime: float
var hour: int
var power_drain:float=1
var power_out_trigger: bool =true

func _ready() -> void:
	ambient_music.play()
	right_mouse.mouse_entered.connect(go_right)
	left_mouse.mouse_entered.connect(go_left)
	button_r.mouse_entered.connect(hover_light)
	button_l.mouse_entered.connect(hover_light_left)
	door_button_l.mouse_entered.connect(Lhover_door)
	door_button_r.mouse_entered.connect(Rhover_door)
	
	right_mouse.mouse_exited.connect(exit_mouse)
	left_mouse.mouse_exited.connect(exit_mouse)
	button_r.mouse_exited.connect(exit_RBhover)
	button_l.mouse_exited.connect(exit_LBhover)
	door_button_l.mouse_exited.connect(exit_LDhover)
	door_button_r.mouse_exited.connect(exit_RDhover)
	jumpscared.hide()
	global_ai.jumpscared.connect(on_jumpScared)
#xac nhan nut
func _input(event: InputEvent) -> void:
	if cam_no_button():
		return
	if event is InputEventMouseButton and event.pressed and event.button_index==MOUSE_BUTTON_LEFT:
		if Rhover_door_button==true and progress_bar.value >0:
			toggle_doorR()
		if Lhover_door_button==true and progress_bar.value >0:
			toggle_doorL()


func _process(delta:float) -> void:
	energy(delta)
	global_ai.update_stop_door(delta)
	#time
	if gameTime<30.0:
		gameTime+=delta
	else:
		change_time()
		gameTime=0

	if is_jumpScared:
		camera_2d.offset = Vector2(randf_range(-20.0, 20.0), randf_range(-20.0, 20.0))
		return
#camera2D
	if cam_no_button():
		return
	if Scroll_direction == right:
		if camera_2d.position.x<1440.0:
			camera_2d.position.x += delta*1500
		else:
			camera_2d.position.x=1440
	elif Scroll_direction==left:
		if camera_2d.position.x>960.0:
			camera_2d.position.x -=delta*1500
		else:
			camera_2d.position.x=960
#door va light
	var pressed := Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	door_l.visible=doorL
	door_r.visible=doorR
	if pressed and hover_Lbutton and progress_bar.value>0:
		office_state = "lightR"
		if global_ai.bonnie_pos=="attack":
			animatronic_door.play()
			office_state= "lightRB"
		light.play()
	elif pressed and hover_Rbutton and progress_bar.value>0:
		office_state = "lightL"
		if global_ai.chica_pos=="attack":
			animatronic_door.play()
			office_state="lightLC"
		light.play()
	else:
		office_state = "default"
		light.stop()
	office.play(office_state)
	if not power_out_trigger:
		office.play(office_state)


#camera2D
func go_right()->void:
	Scroll_direction =right
func go_left()->void:
	Scroll_direction =left
func exit_mouse()->void:
	Scroll_direction =0
#light R
func exit_RBhover() -> void:
	hover_Lbutton = false
func hover_light() -> void:
	hover_Lbutton = true
#door R
func exit_RDhover()->void:
	Rhover_door_button=false
func Rhover_door()->void:
	Rhover_door_button=true
#light L
func exit_LBhover() -> void:
	hover_Rbutton = false
func hover_light_left() -> void:
	hover_Rbutton = true
#door L
func exit_LDhover() ->void:
	Lhover_door_button=false
func Lhover_door()->void:
	Lhover_door_button=true
#on-off door
func toggle_doorR() -> void:
	doorR= !doorR
	doorsound.play()
func toggle_doorL() -> void:
	doorL= !doorL
	doorsound.play()
#timeChange
func change_time()->void:
	hour+=1
	time.text=str(hour)+":00AM"
	
	if hour==6:
		var a: PackedScene = load("res://screen/win.tscn")
		get_tree().change_scene_to_packed(a)
#ngan viec bat cam dung cua
func cam_no_button()->bool:
	return cam_system.on_cam or cam_system.busy

func on_jumpScared(character:String)->void:
	is_jumpScared=true
	ui.hide()
	office.play("default")
	light.stop()
	jumpscared.show()
	jumpscared.play()
	await jumpscared.animation_finished
	var a: PackedScene = load("res://screen/game_over.tscn")
	get_tree().change_scene_to_packed(a)
#energy(aka pin)
func energy(delta:float)->void:
	#power out
	if progress_bar.value<=0:
		power_out_trigger= false
		power_out.play()
		doorL=false
		doorR=false
		office.play("powerOut")
		light.stop()
		ui.get_node("camera_UI").hide()
		ui.get_node("cameraHover").hide()
		return
	if not power_out_trigger:
		power_out_trigger = true
		office_state = "powerOut"
		office.play("powerOut")
		if ambient_music.playing:
			ambient_music.stop()
		if not power_out.playing:
			power_out.play()
	#tinh toan pin
	var drain: float =power_drain*delta
	if doorL:
		progress_bar.value=max(progress_bar.value-drain, 0.0)
	if doorR:
		progress_bar.value=max(progress_bar.value-drain, 0.0)
	if office_state !="default":
		progress_bar.value=max(progress_bar.value-drain, 0.0)
	if cam_system.on_cam:
		progress_bar.value=max(progress_bar.value-drain, 0.0)
