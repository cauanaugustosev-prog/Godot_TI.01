extends Area3D
@export_enum("vida", "escudo") var tipo: String = "escudo"
@export var lifetime: float = 10.0


func _ready() -> void:
	await get_tree().create_timer(lifetime - 5).timeout
	$AnimationPlayer.play("dead")
	await $AnimationPlayer.animation_finished
	queue_free()
	
func _process(delta: float) -> void:
	$Shield2.rotate_y(2.0 * delta)

func collect() -> void:
	queue_free()
