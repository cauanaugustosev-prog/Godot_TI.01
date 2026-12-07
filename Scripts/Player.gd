extends CharacterBody3D


@export var SPEED = 6.0
@onready var PlayerBody = $"."
@onready var camera: Camera3D = $"../../Camera3D"
@export var shield_scene: PackedScene
var awaitbomb = true
var SpeedUp = false
var tempo_speed_up: float = 0.0
var shootloader = preload("res://Scenes/shoot.tscn")
var bombloader = preload("res://Scenes/bomba.tscn")
var waitRefillFuel = false
var FuelConsumMult = 1
func _ready() -> void:
	$"shot time".wait_time = GlobalVars.shootersWaitTime
	GlobalVars.lives = GlobalVars.limitlives
	GlobalVars.score = 0
	if GlobalVars.lives > GlobalVars.limitlives:
		GlobalVars.lives = GlobalVars.limitlives
	GlobalVars.score = 0
	GlobalVars.fuel = 0

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	GlobalScript.player_position = global_position
	

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept") and awaitbomb:
		start_bomba()
	if Input.is_action_pressed("Shift"):
		if waitRefillFuel == false:
			if not SpeedUp and GlobalVars.fuel > 1:
				SpeedUp = true
	else:
		SpeedUp = false
		
	if SpeedUp == false:
		if GlobalVars.fuel < GlobalVars.max_fuel:
			GlobalVars.fuel += delta / 5
			FuelConsumMult = 1
		else:
			GlobalVars.fuel = GlobalVars.max_fuel
	if GlobalVars.fuel < 0.1:
		waitRefillFuel = true
		SpeedUp = false
	if GlobalVars.fuel + 0.1 >= 2:
		waitRefillFuel = false
	if SpeedUp == true:
		GlobalVars.fuel -= delta * FuelConsumMult
		FuelConsumMult += delta / 50
		$CPUParticles3D.emitting = true
		$CPUParticles3D2.emitting = true
	else:
		$CPUParticles3D.emitting = false
		$CPUParticles3D2.emitting = false
		# toda esta parte serve para input de computador, pegando as teclas de setas
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction.x:
		
		if SpeedUp == true:
			velocity.x = direction.x * SPEED * 2
		else:
			velocity.x = direction.x * SPEED 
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
func start_bomba() -> void:
	awaitbomb = false

	var bombcreate = bombloader.instantiate()
	get_parent().add_child(bombcreate)
	bombcreate.global_position = global_position

	await get_tree().create_timer(6).timeout
	awaitbomb = true



func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("POWER UP"):
		match area.tipo:
			"vida":
				GlobalVars.lives = min(GlobalVars.lives + 1, GlobalVars.limitlives)
	
			"escudo":
				$Shieldplayer.ativar()
		area.collect()
		
	if $Shieldplayer.visible:
		return
	if area.is_in_group("enemy shoot") or area.is_in_group("enemy"):
		
		camera.shake(0.5, 0.5)
		GlobalVars.vibrar(200, 0.7)
		$"../reset collisor".start()
		GlobalScript.TimerMinTimeWait += 1
		if GlobalVars.lives > 0:
			GlobalVars.lives -= 1
			var animator = $AnimationPlayer
			animator.play("Imunity")
		if GlobalVars.lives <= 0:
			get_tree().change_scene_to_file("res://Scenes/normal/game_over.tscn")
		
	pass # Replace with function body.
	
func _on_reset_collisor_timeout() -> void:
	$Area3D/CollisionShape3D.disabled = false
	pass # Replace with function body.
	
	
	
