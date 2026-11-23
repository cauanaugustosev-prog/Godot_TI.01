extends Marker3D


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	global_position = GlobalScript.player_position
	pass
