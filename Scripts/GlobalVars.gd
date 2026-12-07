extends Node
var score = 0 #0
var last_score: int = 0
var dificuty = 1 #1
var limitlives = 15 #3
var lives = 15 #3
var money = 0 #0
var howManyShooters = 0 #0
var shootersWaitTime = 0.6 #0.6
var LockAim = true #false
var livesbuy = 0 #0
var tela_cheia: bool = false
var joystick_ativo: bool = true
var vibracao_ativa: bool = true
var HUD_nivel: int = 1
var fuel_atual: float = 3
var max_fuel: float = 3
var bombs: int = 1
var max_bombs: int = 3
signal mostrar_alerta_hud(tipo: String)
func vibrar(duracao_ms: int = 100, forca_controle: float = 0.5) -> void:
	if not vibracao_ativa:
		return
	Input.vibrate_handheld(duracao_ms)
	Input.start_joy_vibration(0, forca_controle, forca_controle, duracao_ms / 1000.0)
var regenerateLife = false
var cheats = false
var coin_scene: PackedScene = preload("res://Scenes/coin.tscn")
var coin_lifetime: float = 1.5
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if cheats == true:
		if Input.is_action_just_pressed("C Dificult down"):
			if dificuty > 0.7:
				dificuty -= 0.5
		if Input.is_action_just_pressed("C Dificult up"):
			dificuty += 0.5
		if Input.is_action_just_pressed("C Imortal"):
			regenerateLife = not regenerateLife
		if Input.is_action_just_pressed("C Money"):
			money += 2000
		if Input.is_action_just_pressed("C Shooter"):
			howManyShooters += 2
		if regenerateLife == true:
			lives = limitlives
	if Input.is_action_just_pressed("Cheats"):
		cheats = true
	

func is_night() -> bool:
	return HUD_nivel % 2 == 0   
	
