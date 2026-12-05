extends Node3D
@export_enum("vida", "escudo") var tipo: String = "vida"
@export var lifetime: float = 10.0


func _ready() -> void:
	await get_tree().create_timer(lifetime - 5).timeout
	$AnimationPlayer.play("dead")
	await $AnimationPlayer.animation_finished
	queue_free()

func collect() -> void:
	queue_free()
	
