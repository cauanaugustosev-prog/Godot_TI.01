extends CharacterBody3D


@export var SPEED = 6.0
@onready var PlayerBody = $"."
@onready var camera: Camera3D = $"../../Camera3D"

var shootloader = preload("res://Scenes/shoot.tscn")
func _ready() -> void:
	$"shot time".wait_time = GlobalVars.shootersWaitTime
	if GlobalVars.lives > GlobalVars.limitlives:
		GlobalVars.lives = GlobalVars.limitlives
	GlobalVars.score = 0

func _process(delta: float) -> void:
	GlobalScript.player_position = global_position

func _physics_process(delta: float) -> void:
		# toda esta parte serve para input de computador, pegando as teclas de setas
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction.x:
		if Input.is_action_pressed("Shift"):
			velocity.x = direction.x * SPEED * 2
			$CPUParticles3D.emitting = true
			$CPUParticles3D2.emitting = true
		else:
			velocity.x = direction.x * SPEED 
			$CPUParticles3D.emitting = false
			$CPUParticles3D2.emitting = false
	else:
		velocity.x = 0
	if direction.y:
		velocity.y = direction.y * SPEED * 2
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()

func _on_timer_timeout() -> void:
	var shootcreate = shootloader.instantiate()
	add_child(shootcreate)
	
	pass # Replace with function body.



func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("enemy shoot") or area.is_in_group("enemy"):
		camera.shake(0.5, 0.5)
		$"../reset collisor".start()
		GlobalScript.TimerMinTimeWait += 1
		if GlobalVars.lives > 0:
			$Area3D/CollisionShape3D.disabled = true
			GlobalVars.lives -= 1
			var animator = $AnimationPlayer
			animator.play("Imunity")
		if GlobalVars.lives <= 0:
			get_tree().change_scene_to_file("res://Scenes/normal/game_over.tscn")
	pass # Replace with function body.
	


func _on_reset_collisor_timeout() -> void:
	$Area3D/CollisionShape3D.disabled = false
	pass # Replace with function body.
