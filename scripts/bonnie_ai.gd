extends Node2D
@onready var timer: Timer = $Timer
@onready var global_ai: Node = $"../global_ai"
@onready var maingame: Node2D = $"../.."
@onready var js_sound: AudioStreamPlayer = $"../../sfx/JS_sound"


func _ready() -> void:
	$Timer.timeout.connect(bonnieChange)
	$Timer.start()


func bonnieChange()->void:
	if randi_range(1	, 20) <= global_ai.bonnie_difficulty:
		bonnieMove()

func bonnieMove()->void:
	match global_ai.bonnie_pos:
		"stage":
			global_ai.bonnie_pos=["main_hall", "stage"].pick_random()
		"main_hall":
			global_ai.bonnie_pos=["janitor_room", "main_hall", "stage"].pick_random()
		"janitor_room":
			global_ai.bonnie_pos=["right_room", "janitor_room", "main_hall"].pick_random()
		"right_room":
			global_ai.bonnie_pos=["attack", "right_room"].pick_random()
		"attack":
			var next_step=["jumpScared","attack"].pick_random()
			if next_step =="jumpScared":
				if maingame.doorR==true:
					global_ai.bonnie_pos="main_hall"
					global_ai.knock.play()
				else:
					timer.stop()
					js_sound.play()
					global_ai.jumpscared.emit("bonnie jumpScared")
	print("bonnie: ", global_ai.bonnie_pos)
	
