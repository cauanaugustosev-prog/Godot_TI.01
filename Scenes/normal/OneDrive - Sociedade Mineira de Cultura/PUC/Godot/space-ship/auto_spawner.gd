extends Marker3D

@export var obj:PackedScene

func _on_timer_timeout() -> void:
	var clone = obj.instantiate()
	clone.position = position
	get_parent().add_child(clone)
pass
pass # Replace with function body.
