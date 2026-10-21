extends Node
@export var score:int = 0
var oldvalue:int = 0
func _process(delta: float) -> void:
	if score > oldvalue:
		changepoint()
		pass
	pass

func changepoint():
	oldvalue = score
	#var LebalPoints = $"CanvasLayer/panel R/points"
	#LebalPoints.text = "Points: " + str(score)
