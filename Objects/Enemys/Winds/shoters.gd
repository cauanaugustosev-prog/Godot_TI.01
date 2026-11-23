extends Node3D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(GlobalScript.player_position, Vector3(0,-1,0))
	pass
