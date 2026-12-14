extends Button

@export var glitch_strength: float = 3.0
@export var normal_text: String =""

@onready var hover_sound: AudioStreamPlayer = $HoverSound
@onready var select_sound: AudioStreamPlayer = $SelectSound

var original_position: Vector2
var glitching: bool = false
var hovering = false

func _ready() -> void:
	text = normal_text
	original_position = position
	mouse_entered.connect(_on_hover)
	mouse_exited.connect(_on_exit)
	pressed.connect(_on_select)

func _on_hover() -> void:
	glitching = true
	glitch_effect()
	hovering = true
	animate_text()
	hover_sound.play()

func _on_exit() -> void:
	glitching = false
	position = original_position	
	hovering = false
	text = normal_text

func glitch_effect() -> void:
	if not glitching:
		return

	var offset = Vector2(
		randf_range(-glitch_strength, glitch_strength),
		randf_range(-3.0, 3.0)	
	)

	var tween = create_tween()

	tween.tween_property(
		self,
		"position",
		original_position + offset,
		0.04
	)

	tween.tween_callback(glitch_effect)

func animate_text() -> void:
	while hovering:
		text = ">>  " + normal_text + "  <<"
		await get_tree().create_timer(0.35).timeout
		
		if not hovering:
			break
		
		text = ">>" + normal_text + "<<"
		await get_tree().create_timer(0.35).timeout

func _on_select() -> void:
	print("SELECT PRE")
	select_sound.play()
