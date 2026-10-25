extends CharacterBody3D


@export var SPEED = 5.0
@onready var PlayerBody = $"."


var shootloader = preload("res://Scenes/shoot.tscn")



func _physics_process(delta: float) -> void:
		# toda esta parte serve para input de computador, pegando as teclas de setas
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		if Input.is_action_pressed("Shift"):
			velocity.x = direction.x * SPEED * 2
		else:
			velocity.x = direction.x * SPEED
		velocity.y = direction.y * SPEED 
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)
	if velocity.x > 0:
		velocity.x -= 0.5
	elif velocity.x < 0:
		velocity.x += 0.5

	move_and_slide()

func _on_timer_timeout() -> void:
	var shootcreate = shootloader.instantiate()
	add_child(shootcreate)
	
	pass # Replace with function body.



func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("enemy shoot") or area.is_in_group("enemy"):
		
		if GlobalVars.lives > 0:
			GlobalVars.lives -= 1
			print(GlobalVars.lives)
			var animator = $AnimationPlayer
			animator.play("Imunity")
		if GlobalVars.lives <= 0:
			get_tree().change_scene_to_file("res://Scenes/normal/game_over.tscn")
	pass # Replace with function body.
	
