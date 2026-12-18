extends Node2D

@onready var timer: Timer = $Timer
@onready var global_ai: Node = $"../global_ai"
@onready var maingame: Node2D = $"../.."
@onready var jumpscared: AnimatedSprite2D = $"../../jumpscared"
@onready var js_sound: AudioStreamPlayer = $"../../sfx/JS_sound"

func _ready() -> void:
	$Timer.timeout.connect(chicaChange)
	$Timer.start()

func chicaChange()->void:
	if randi_range(1	, 20) <= global_ai.chica_difficulty:
		chicaMove()

func chicaMove()->void:
	match global_ai.chica_pos:
		"stage":
			global_ai.chica_pos=["main_hall", "stage"].pick_random()
		"main_hall":
			global_ai.chica_pos=["kitchen", "main_hall", "stage"].pick_random()
		"kitchen":
			global_ai.chica_pos=["kitchen", "left_room", "main_hall"].pick_random()
		"left_room":
			global_ai.chica_pos=["attack", "left_room"].pick_random()
		"attack":
			var next_step=["jumpScared","attack"].pick_random()
			if next_step =="jumpScared":
				if maingame.doorL==true:
					global_ai.knock.play()
					global_ai.chica_pos="main_hall"
				else:
					timer.stop()
					js_sound.play()
					global_ai.jumpscared.emit("chica jumpScared")
	print("chica: ",global_ai.chica_pos)
