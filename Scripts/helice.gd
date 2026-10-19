extends MeshInstance3D

@export var velocidade: float = 720.0

func _process(delta: float) -> void:
	rotate_z(deg_to_rad(velocidade) * delta)
