extends Node

@onready var move_time: Timer = $move_time
@onready var camera_system: Node = $"../camera_system"
@onready var maingame: Node2D = $".."



var enemy_difficulty: int = 10
var enemy_posIndex: int
var atkTimer: float
var blkTimer: float 

func _ready() -> void:
	move_time.timeout.connect(enemymove)
	
func _process(delta: float) -> void:
	if enemy_posIndex == 2:
		if maingame.door:
			blkTimer += delta
			if blkTimer >= 3.0:
				blkTimer = 0
				atkTimer = 0
				enemy_posIndex = 0
				camera_system.change_camera()
				print("enemy blocked")
		else:
			atkTimer += delta
			if atkTimer >= 6.0:
				atkTimer = 0
				blkTimer = 0
				maingame.jmp_trigger()

func enemymove() -> void:
	if randi_range(0, 20) <= enemy_difficulty:
		if enemy_posIndex < 2:
			enemy_posIndex += 1
			camera_system.change_camera()
			
