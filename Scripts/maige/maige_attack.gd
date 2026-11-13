extends RigidBody3D
@onready var animator = $AnimationPlayer
var Itsready:bool = false
var direction = -1
var speed = 5
var timer = 10
var goaway = false

func _physics_process(delta: float) -> void:
	if Itsready == true:
		if goaway == false:
			direction = global_position.direction_to(GlobalScript.player_position)
		global_position += delta * speed * direction
		
func _process(delta: float) -> void:
	timer -= delta
	if  timer < 0:
		self.queue_free()


func _ready() -> void:
	await animator.animation_finished
	Itsready = true
	$return.start()
	pass


func _on_return_timeout() -> void:
	speed = 10
	goaway = true
	pass # Replace with function body.



func _on_area_3d_area_entered(area: Area3D) -> void:
	goaway = true
	pass # Replace with function body.
