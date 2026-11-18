extends Node3D
@export var SPEED = 3.0 #oque foi, só faz andar para frente no -y
# esqueça o comentario acima, ja deixou de ser isto
var direction = 0

var timelive = 10

func _ready() -> void:
	look_at(GlobalScript.player_position,Vector3(0,0,1))
	direction = position.direction_to(GlobalScript.player_position)

func _process(delta: float) -> void:
	timelive = timelive - delta
	if timelive < 0:
		$".".queue_free()
func _physics_process(delta: float) -> void:
	position += direction * SPEED * delta


pass # Replace with function body.
