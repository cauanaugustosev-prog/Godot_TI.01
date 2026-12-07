extends Area3D

var SPEED = 5.0
@export var rotationspeed: float = 360.0
@onready var explosion_shape = get_node_or_null("explosionrange/CollisionShape3D")
@export var direction: Vector3 = Vector3.UP
var timelive = 3
var explodindo = false

func _ready() -> void:
	explosion_shape.disabled = true
	$explosionrange.monitoring = false
	$AnimationPlayer.play("time")


func _process(delta: float) -> void:
	$"Uso-Bala/SpikyBomb".rotate_z(deg_to_rad(rotationspeed) * delta)
	if explodindo:
		return

	timelive -= delta

	if timelive <= 0:
		explodir()


func _physics_process(delta: float) -> void:
	if not explodindo:
		position += direction * SPEED * delta


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		return
	
	explodir()
	pass # Replace with function body.
	
func _on_area_entered(area: Area3D) -> void:
	if area.is_in_group("player"):
		return
	explodir()
	pass

func explodir() -> void:
	if explodindo:
		return

	explodindo = true

	$CPUParticles3D2.emitting = true
	$CPUParticles3D.emitting = true

	if explosion_shape != null:
		explosion_shape.disabled = false

	$explosionrange.monitoring = true

	await $CPUParticles3D.finished
	queue_free()
