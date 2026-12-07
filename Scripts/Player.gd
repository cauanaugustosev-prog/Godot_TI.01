extends CharacterBody3D


@export var SPEED = 6.0
@onready var PlayerBody = $"."
@onready var camera: Camera3D = $"../../Camera3D"
@export var shield_scene: PackedScene
var awaitbomb = true
var SpeedUp = false
const duracao_turbo: float = 10.0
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
	if Input.is_action_just_pressed("ui_accept"):
		if GlobalVars.bombs <= 0:
			GlobalVars.mostrar_alerta_hud.emit("no_bombs")
		elif not awaitbomb:
			GlobalVars.mostrar_alerta_hud.emit("wait_bomb")
		else:
			start_bomba()
	if Input.is_action_just_pressed("Shift"):
		if SpeedUp:
			SpeedUp = false
		elif GlobalVars.fuel_atual > 0.0:
			SpeedUp = true
		else:
			GlobalVars.mostrar_alerta_hud.emit("no_recharge")
	if SpeedUp == true:
		GlobalVars.fuel_atual -= delta / duracao_turbo
		$CPUParticles3D.emitting = true
		$CPUParticles3D2.emitting = true
		if GlobalVars.fuel_atual <= 0.0:
			GlobalVars.fuel_atual = 0.0
			SpeedUp = false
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
	GlobalVars.bombs -= 1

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
	
	
	
