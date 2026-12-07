extends Node3D
@export_enum("vida", "escudo") var tipo: String = "vida"
@export var lifetime: float = 10.0


func _ready() -> void:
	var tween = create_tween().set_loops()

	tween.tween_property($Hearth_2/Life, "scale", Vector3(2, 2, 2), 0.5)
	tween.tween_property($Hearth_2/Life, "scale", Vector3(1, 1, 1), 0.5)
	
	await get_tree().create_timer(lifetime - 5).timeout
	$AnimationPlayer.play("dead")
	await $AnimationPlayer.animation_finished
	queue_free()

	
func collect() -> void:
	queue_free()
	
