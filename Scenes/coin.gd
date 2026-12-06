extends Node3D

func _ready() -> void:
	await get_tree().create_timer(GlobalVars.coin_lifetime).timeout

	var tween = create_tween()
	tween.tween_property(self, "global_position", Vector3(12, 22, global_position.z), 0.5)

	await tween.finished
	queue_free()

func _process(delta: float) -> void:
	rotate_z(3.0 * delta)
