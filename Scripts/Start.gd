extends Control

@onready var popup_creditos: Control = $Creditos
@onready var popup_options: Control = $Options2
@onready var popup_contato: Control = $TextureRect/Contato_popup
@onready var popup_ajuda: Control = $TextureRect/Ajuda

var botoes: Array = []
var tamanho_original: Array[Vector2] = []
var posicoes_originais: Array[Vector2] = []

func _ready() -> void:
	Music.restaurar_volume_normal(0.8)
	popup_contato.visible = false
	popup_ajuda.visible = false
	var proporcao_tela: Vector2 = get_viewport_rect().size / Vector2(1152.0, 648.0)
	popup_options.scale = proporcao_tela
	popup_creditos.scale = proporcao_tela
	for filho in get_children():
		if filho is BaseButton:
			botoes.append(filho)
			tamanho_original.append(filho.size)
			posicoes_originais.append(filho.position)
	popup_options.visible = false
	popup_creditos.visible = false
	modulate.a = 0.0
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "modulate:a", 1.0, 0.35)
	GlobalVars.dificuty = 1
	GlobalVars.score = 0
	GlobalVars.limitlives = 15
	GlobalVars.howManyShooters = 0
	GlobalVars.lives = 15
	GlobalVars.LockAim = false
	GlobalVars.money = 0
	GlobalVars.shootersWaitTime = 0.6
	GlobalVars.livesbuy = 0
	GlobalScript.TimerMinTimeWait = 3
	GlobalVars.max_fuel = 2
	GlobalVars.fuel_atual = 0
	$Play.grab_focus.call_deferred()
	pass

func _process(delta: float) -> void:
	var mouse: Vector2 = get_local_mouse_position()
	
	for i in range(botoes.size()):
		var botao: BaseButton = botoes[i]
		var escala_alvo: Vector2 = Vector2(1.0, 1.0)
		
		var area_original: Rect2 = Rect2(posicoes_originais[i], tamanho_original[i])
		
		if botao.is_visible_in_tree() and area_original.has_point(mouse):
			escala_alvo = Vector2(1.08, 1.08)

		if botao.scale.distance_to(escala_alvo) > 0.001:
			botao.scale = botao.scale.lerp(escala_alvo, 12.0 * delta)
		else:
			botao.scale = escala_alvo
		
		var diferenca: Vector2 = tamanho_original[i] * (botao.scale - Vector2.ONE)
		botao.position = posicoes_originais[i] - (diferenca / 2.0)
	if Input.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://Scenes/normal/game scene.tscn")
	


func _on_button_button_down() -> void:
	get_tree().change_scene_to_file("res://Scenes/normal/game scene.tscn")
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_options_pressed() -> void:
	if popup_options.visible:
		popup_options.visible = false
	else:
		popup_options.visible = true
		popup_creditos.visible = false
		popup_contato.visible = false
		popup_ajuda.visible = false
		

func _on_credits_pressed() -> void:
	if popup_creditos.visible:
		popup_creditos.visible = false
	else:
		popup_creditos.visible = true
		popup_options.visible = false
		popup_contato.visible = false
		popup_ajuda.visible = false


func _on_x_creditos_pressed() -> void:
	popup_creditos.visible = false

func _on_contato_pressed() -> void:
	if popup_contato.visible:
		popup_contato.visible = false
	else:
		popup_contato.visible = true
		popup_options.visible = false
		popup_creditos.visible = false
	if popup_ajuda.visible:
		popup_ajuda.visible = false

func _on_x_2_pressed() -> void:
	popup_contato.visible = false


func _on_ajuda_buttom_pressed() -> void:
	if popup_ajuda.visible:
		popup_ajuda.visible = false
	else:
		popup_ajuda.visible = true
		popup_options.visible = false
		popup_creditos.visible = false
		popup_contato.visible = false
	if popup_contato.visible:
		popup_contato.visible = false

func _on_x_3_pressed() -> void:
	popup_ajuda.visible = false
