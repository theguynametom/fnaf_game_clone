extends Node

signal jumpscared(character: String)
@onready var maingame: Node2D = $"../.."
@onready var door_button_r: Area2D = $"../../Door_button_R"
@onready var knock: AudioStreamPlayer = $"../../sfx/DoorKnockingXzdHf4s"
@onready var door_button_l: Area2D = $"../../Door_button_L"


var max_door_time: float=6.0
var door_time: float
#bonnie_lock
func update_stop_door(delta: float)->void:
	if bonnie_pos=="attack":
		if bonnie_pos=="attack" and not maingame.doorR:
			door_time+=delta
			if door_time>=max_door_time:
				if door_button_r.mouse_entered.is_connected(maingame.Rhover_door):
					door_button_r.mouse_entered.disconnect(maingame.Rhover_door)
					maingame.doorR=false
					print("cua da lock R")
		else:
			door_time=0.0
	elif chica_pos=="attack":
		if chica_pos=="attack" and not maingame.doorL:
			door_time+=delta
			if door_time>=max_door_time:
				if door_button_l.mouse_entered.is_connected(maingame.Lhover_door):
					door_button_l.mouse_entered.disconnect(maingame.Lhover_door)
					maingame.doorL=false
					print("cuar da lock L")
		

#bonnie
var bonnie_difficulty: int=0
var bonnie_pos: String="stage"

#chica
var chica_difficulty: int=0
var chica_pos: String="stage"
