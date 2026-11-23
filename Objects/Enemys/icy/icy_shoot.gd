extends Area3D

@export var direction: Vector3 
@export var speed = 5
var timeLive = 5
func _ready() -> void:
	direction = direction.normalized()
	



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	direction = direction.normalized()
	global_position.z = -19
	timeLive -=  delta
	position += direction * delta * speed * -1
	if timeLive <= 0:
		queue_free()
