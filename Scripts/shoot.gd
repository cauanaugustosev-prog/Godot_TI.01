extends RigidBody3D
var SPEED = 35.0 #oque foi, só faz andar para frente no y

@export var direction = Vector3.UP
var timelive = 3




func _process(delta: float) -> void:
	timelive = timelive - delta
	if timelive < 0:
		$".".queue_free()
func _physics_process(delta: float) -> void:
	top_level = true
	linear_velocity = direction * SPEED 
	
