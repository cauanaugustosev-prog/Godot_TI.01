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
	$"CanvasLayer/panel R/points".text = str(score)
	
