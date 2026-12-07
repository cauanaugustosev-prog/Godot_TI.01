extends TextureProgressBar


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	max_value = GlobalVars.max_fuel
	value = GlobalVars.fuel_atual
