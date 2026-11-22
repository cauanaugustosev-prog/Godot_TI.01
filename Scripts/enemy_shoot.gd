extends Node3D
@export var SPEED = -8 #oque foi, só faz andar para frente no -y
# esqueça o comentario acima, ja deixou de ser isto
var direction = 0

var timelive = 10

func _ready() -> void:
	direction = global_position - GlobalScript.player_position
	direction = direction.normalized()
func _process(delta: float) -> void:
	timelive = timelive - delta
	position.z = -19.3
	if timelive < 0:
		$".".queue_free()
func _physics_process(delta: float) -> void:
	position += direction * SPEED * delta


pass # Replace with function body.
