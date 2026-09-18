extends Marker3D

@export var obj: PackedScene
@export var max_inimigos := 10

func _on_timer_timeout() -> void:
	$Timer.wait_time = randf_range(0.5, 5)
	if get_tree().get_nodes_in_group("inimigos").size() >= max_inimigos:
		return
	var clone = obj.instantiate()
	clone.add_to_group("inimigos")
	clone.position = position
	get_parent().add_child(clone)
