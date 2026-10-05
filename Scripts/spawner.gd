extends Marker3D

@export var obj: PackedScene
@export var max_inimigos := 7

func _on_timer_timeout() -> void:
	var timer = $Timer
	if get_tree().get_nodes_in_group("inimigos").size() >= max_inimigos:
		return
	var clone = obj.instantiate()
	clone.add_to_group("inimigos")
	clone.position = position
	get_parent().add_child(clone)
	if timer.wait_time > 3:
		timer.wait_time -= 0.2
	
