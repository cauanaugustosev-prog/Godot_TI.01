extends Area3D

var SPEED = 5.0 #oque foi, só faz andar para frente no y
@onready var explosion_shape = get_node_or_null("explosionrange/CollisionShape3D")
@export var direction = Vector3.UP
var timelive = 3
var explodindo = false

func _ready() -> void:
	explosion_shape.disabled = true
	$explosionrange.monitoring = false
	$AnimationPlayer.play("time")

func _process(delta: float) -> void:
	if explodindo:
		return
	
	timelive -= delta

	if timelive <= 0:
		$CPUParticles3D2.emitting = true
		explodindo = true
		$CPUParticles3D.emitting = true
		
		if explosion_shape != null:
			explosion_shape.disabled = false
			
		explosion_shape.disabled = false
		$explosionrange.monitoring = true
		
		await $CPUParticles3D.finished
		queue_free()

func _physics_process(delta: float) -> void:
	if not explodindo:
		position += direction * SPEED * delta
		
