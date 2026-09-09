extends CharacterBody3D
@export var SPEED = 5.0 #oque foi, só faz andar para frente no y

var direction = Vector3.UP
var timelive = 6




func _process(delta: float) -> void:
	timelive = timelive - delta
	if timelive < 0:
		$".".queue_free()
func _physics_process(delta: float) -> void:
	top_level = true
	velocity = direction * SPEED 
	move_and_slide()
