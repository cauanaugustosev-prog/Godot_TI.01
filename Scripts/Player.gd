extends CharacterBody3D


@export var SPEED = 5.0
@onready var PlayerBody = $"."


var shootloader = preload("res://Scenes/shoot.tscn")

#pega o objeto de limite de distancia aqui



func _physics_process(delta: float) -> void:

	

		# toda esta parte serve para input de computador, pegando as teclas de setas
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.y = direction.y * SPEED 
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()
		

func _on_virtual_joystick_flicked(input_vector: Vector2) -> void:
	
	#movimentação para input do joystick 
	var input_dir := input_vector

func _on_timer_timeout() -> void:
	var shootcreate = shootloader.instantiate()
	add_child(shootcreate)
	
	pass # Replace with function body.


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemy Shoot"):
		print("foi")
		get_tree().quit()
		pass
	pass # Replace with function body.


func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("enemy shoot"):
		print("foi")
		get_tree().quit()
	pass # Replace with function body.
	
