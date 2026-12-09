extends Label

func _process(delta: float) -> void:
	text = str(GlobalVars.bombs) + "/" + str(GlobalVars.max_bombs)
