extends RigidBody3D
@onready var animator = $AnimationPlayer
var Itsready:bool = false
var direction = -1
var speed = 5
var timer = 10
func _physics_process(delta: float) -> void:
	if Itsready == true:
		linear_velocity.y += delta * speed * direction
		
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
	speed = 15
	direction = 1
	pass # Replace with function body.
