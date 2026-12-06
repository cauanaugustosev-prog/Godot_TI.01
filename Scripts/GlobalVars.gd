extends Node
var score = 0 #0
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

func vibrar(duracao_ms: int = 100, forca_controle: float = 0.5) -> void:
	if not vibracao_ativa:
		print("Vibração bloqueada")
		return
	print("Vibrou!")
	Input.vibrate_handheld(duracao_ms)
	Input.start_joy_vibration(0, forca_controle, forca_controle, duracao_ms / 1000.0)
	
