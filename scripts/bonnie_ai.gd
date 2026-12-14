extends Node2D
@onready var timer: Timer = $Timer
@onready var global_ai: Node = $"../global_ai"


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
			global_ai.bonnie_pos=["office", "right_room"].pick_random()
	print("bonnie: ", global_ai.bonnie_pos)
	
