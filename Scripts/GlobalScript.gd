extends Node

var DieMonster:int = 0
var player_position: Vector3
var TimerMinTimeWait = 3 #3
var howmanyHards = 0

func ContolerVibration(controler: int, weak: float, high: float, duration: float):
	Input.start_joy_vibration(controler,weak,high,duration)
