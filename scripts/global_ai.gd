extends Node

signal jumpscared(character: String)
@onready var maingame: Node2D = $"../.."
@onready var door_button_r: Area2D = $"../../Door_button_R"
@onready var knock: AudioStreamPlayer = $"../../sfx/DoorKnockingXzdHf4s"


var max_door_time: float=6.0
var door_time: float
func update_stop_door(delta: float)->void:
	if bonnie_pos=="attack" and not maingame.doorR:
		door_time+=delta
		if door_time>=max_door_time:
			if door_button_r.mouse_entered.is_connected(maingame.Rhover_door):
				door_button_r.mouse_entered.disconnect(maingame.Rhover_door)
				maingame.doorR=false
				print("cua da lock")
	else:
		door_time=0.0
#bonnie
var bonnie_difficulty: int=20
var bonnie_pos: String="attack"

#chica
var chica_difficulty: int=20
var chica_pos: String="attack"
