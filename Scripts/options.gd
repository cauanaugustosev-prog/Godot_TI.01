extends Control

@export var on: Texture2D
@export var off: Texture2D
@onready var botao_tela_cheia: Button = $FullScream
@onready var botao_joystick: Button = $Joystick
@onready var botao_vibracao: Button = $Vibration

func _ready() -> void:
	GlobalVars.tela_cheia = DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
	botao_tela_cheia.icon = on if GlobalVars.tela_cheia else off
	botao_joystick.icon = on if GlobalVars.joystick_ativo else off
	botao_vibracao.icon = on if GlobalVars.vibracao_ativa else off
	
func _on_full_scream_pressed() -> void:
	GlobalVars.tela_cheia = not GlobalVars.tela_cheia
	if GlobalVars.tela_cheia:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		botao_tela_cheia.icon = on
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		botao_tela_cheia.icon = off

func _on_vibration_pressed() -> void:
	GlobalVars.vibracao_ativa = not GlobalVars.vibracao_ativa
	if GlobalVars.vibracao_ativa:
		botao_vibracao.icon = on
		GlobalVars.vibrar(120, 0.5)
	else:
		botao_vibracao.icon = off
	
func _on_x_pressed() -> void:
	visible = false


func _on_joystick_pressed() -> void:
	GlobalVars.joystick_ativo = not GlobalVars.joystick_ativo
	botao_joystick.icon = on if GlobalVars.joystick_ativo else off
	get_tree().call_group("joystick_hud", "set_visible", GlobalVars.joystick_ativo)
	
