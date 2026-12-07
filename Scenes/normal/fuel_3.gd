extends Label


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = str(GlobalVars.fuel) + "/" + str(GlobalVars.max_fuel)
