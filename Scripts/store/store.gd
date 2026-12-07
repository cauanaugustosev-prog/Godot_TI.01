extends Node3D

@onready var botao_voltar: BaseButton = $"CanvasLayer/return game"
var tamanho_original_voltar: Vector2
var posicao_original_voltar: Vector2
@export var textura_balas: Texture2D
@export var textura_bomba: Texture2D
@export var textura_recarga: Texture2D
@export var textura_vida: Texture2D
@onready var popup_confirmar: TextureRect = $Buy_confirmation
@onready var popup_comprado: TextureRect = $Buy
@onready var popup_sem_moedas: TextureRect = $insufficient_coins
@onready var sim: BaseButton = $Yes
@onready var nao: BaseButton = $No
@onready var ok: BaseButton = $OK
@onready var ok2: BaseButton = $OK2
@onready var item_comprado: TextureRect = $you_buy
@onready var saldo_atual: Label = $current_balance
@onready var saldo_futuro: Label = $future_balance
@onready var saldo_futuro2: Label = $future_balance2
@onready var popup_limite_vidas: TextureRect = $max_lives
@onready var popup_limite_balas: TextureRect = $max_balas2
@onready var popup_limite_recarga: TextureRect = $max_recharge
@onready var popup_limite_bombs: TextureRect = $max_bombs
var opBValue: int = 250
var posicao_original: Vector2
var item_pendente: String = ""
var opAValue = 100
var opDValue = 100
var opCValue = 150
@export var game: PackedScene 
var Exit = false
var wait = false
var canBuy = false
func _ready() -> void:
	Music.restaurar_volume_normal(0.3)
	posicao_original = ok.position
	fechar_popups()
	if GlobalVars.dificuty >= 1:
		canBuy = true
		var ganho_na_etapa: int = int(GlobalVars.score) - GlobalVars.last_score
		GlobalVars.money += ganho_na_etapa
		GlobalVars.last_score = int(GlobalVars.score)
		updateStore()
		update()
		
	else:
		cantbuy()
	print(GlobalVars.money)
	$CanvasLayer/Panel/Option1.grab_focus()
	tamanho_original_voltar = botao_voltar.size
	posicao_original_voltar = botao_voltar.position
# Called every frame. 'delta' is the elapsed time since the previous frame.

func _process(delta: float) -> void:
	var mouse: Vector2 = get_viewport().get_mouse_position()
	var area_botao: Rect2 = Rect2(posicao_original_voltar, tamanho_original_voltar)
	var escala_desejada: Vector2 = Vector2.ONE

	if botao_voltar.is_visible_in_tree() and area_botao.has_point(mouse):
		escala_desejada = Vector2(1.08, 1.08)
	if botao_voltar.scale.distance_to(escala_desejada) > 0.001:
		botao_voltar.scale = botao_voltar.scale.lerp(escala_desejada, 12.0 * delta)
	else:
		botao_voltar.scale = escala_desejada
	var deslocamento: Vector2 = tamanho_original_voltar * (botao_voltar.scale - Vector2.ONE)
	botao_voltar.position = posicao_original_voltar - (deslocamento / 2.0)
	animar_botao(sim, delta)
	animar_botao(nao, delta)
	animar_botao(ok, delta)
	animar_botao(ok2, delta)
	
	updateStore()
	if wait == false:
		wait = true
		if Exit == false:
			if Input.is_action_pressed("A"):
				opA()
			if Input.is_action_pressed("B"):
				opB()
			if Input.is_action_pressed("C"):
				opC()
			if Input.is_action_pressed("D"):
				opD()
			$delay.start()
	if Exit == false:			
		if Input.is_action_pressed("ui_accept"):
			Exit = true
			out(game)
		
func fechar_popups() -> void:
	popup_confirmar.visible = false
	popup_comprado.visible = false
	popup_sem_moedas.visible = false
	popup_limite_balas.visible = false
	popup_limite_vidas.visible = false
	popup_limite_recarga.visible = false
	sim.visible = false
	nao.visible = false
	ok.visible = false
	ok.position = posicao_original
	ok2.visible = false
	item_comprado.visible = false
	saldo_atual.visible = false
	saldo_futuro.visible = false
	saldo_futuro2.visible = false
	popup_limite_bombs.visible = false
	item_pendente = ""

func tem_popup_aberto() -> bool:
	return (
		popup_confirmar.visible
		or popup_comprado.visible 
		or popup_sem_moedas.visible
		or popup_limite_balas.visible
		or popup_limite_vidas.visible
		or popup_limite_recarga.visible
		or popup_limite_bombs.visible
	)
func pedir_confirmacao(tipo_item: String) -> void:
	if not canBuy or tem_popup_aberto():
		return
	var preco: int = 0
	var pode_evoluir: bool = true
	
	if tipo_item == "balas":
		preco = opAValue
		if GlobalVars.howManyShooters >= 4 and GlobalVars.shootersWaitTime <= 0.15:
			fechar_popups()
			popup_limite_balas.visible = true
			ok.position = posicao_original + Vector2(0, -20.0)
			ok.visible = true
			return
	elif tipo_item == "vida":
		preco = opDValue
		if GlobalVars.lives >= GlobalVars.limitlives:
			fechar_popups()
			popup_limite_vidas.visible = true
			
			ok.position = posicao_original + Vector2(0,-20.0)
			ok.visible = true
			return
	elif tipo_item == "bomba":
		preco = opBValue
		if GlobalVars.bombs >= GlobalVars.max_bombs:
			fechar_popups()
			popup_limite_bombs.visible = true
			ok.position = posicao_original + Vector2(0, -20.0)
			ok.visible = true
			return
	elif tipo_item == "recarga":
		preco = opCValue
		if GlobalVars.fuel_atual >= GlobalVars.max_fuel:
			fechar_popups()
			popup_limite_recarga.visible = true
			ok.position = posicao_original + Vector2(0, -20.0)
			ok.visible = true
			return
	if not pode_evoluir:
		return
	
	fechar_popups()
	
	var foco_atual: Control = get_viewport().gui_get_focus_owner()
	if foco_atual:
		foco_atual.release_focus()
	if GlobalVars.money < preco:
		popup_sem_moedas.visible = true
		ok2.visible = true
		return 
		
	item_pendente = tipo_item
	saldo_atual.text = str(GlobalVars.money)
	saldo_futuro.text = str(GlobalVars.money - preco)
	popup_confirmar.visible = true
	sim.visible = true
	nao.visible = true
	saldo_atual.visible = true
	saldo_futuro.visible = true
func mostrar_compra_realizada(tipo_item: String) -> void:
	fechar_popups()
	
	if tipo_item == "balas":
		item_comprado.texture = textura_balas
	elif tipo_item == "bomba":
		item_comprado.texture = textura_bomba
	elif tipo_item == "recarga":
		item_comprado.texture = textura_recarga
	elif tipo_item == "vida":
		item_comprado.texture = textura_vida
	saldo_futuro2.text = str(GlobalVars.money)
	popup_comprado.visible = true
	item_comprado.visible = true
	saldo_futuro2.visible = true
	ok.visible = true
	
func opA():
	if tem_popup_aberto():
		return
	if canBuy == true:
		if checkRecurses(opAValue) == true:
			if GlobalVars.howManyShooters < 4:
				GlobalVars.howManyShooters += 2
				GlobalVars.dificuty += 0.2
				buy(opAValue)
				update()
				print(GlobalVars.howManyShooters)
			elif GlobalVars.shootersWaitTime > 0.15:
				GlobalVars.shootersWaitTime -= 0.1
				GlobalVars.dificuty += 0.1
				update()
				buy(opAValue)
				print(GlobalVars.shootersWaitTime)
			else:
				$CanvasLayer/Panel/Option1/Label.text = "Max"
	
func opB():
	if tem_popup_aberto():
		return
	if checkRecurses(opBValue):
		if GlobalVars.bombs < GlobalVars.max_bombs:
			GlobalVars.bombs += 1
			buy(opBValue)
			update()
	pass
func opC():
	if tem_popup_aberto():
		return
	if checkRecurses(opCValue):
		if GlobalVars.fuel_atual < GlobalVars.max_fuel:
			GlobalVars.fuel_atual = min(GlobalVars.fuel_atual + 1.0, GlobalVars.max_fuel)
			buy(opCValue)
			update()
	pass
func opD():
	if tem_popup_aberto():
		return
	if checkRecurses(opDValue) == true:
		if GlobalVars.lives < GlobalVars.limitlives:
			GlobalVars.lives += 3
			GlobalVars.livesbuy += 1
			GlobalVars.dificuty += 0.3
			buy(opDValue)
			update()
		else:
			$CanvasLayer/Panel/Option4/Label.text = "Max"
		pass


func checkRecurses(value: int):
	if GlobalVars.money < value:
		print_rich("[color=red]insuficiente[/color]")
		return false
	else:
		return true
		
func buy(value: int):
	GlobalVars.money -= value
	updateStore()

func updateStore():
	$CanvasLayer/money.text = str(GlobalVars.money)
	var barra_vida: Range = $"HUD_life_points_pause/panel R/lives"
	barra_vida.max_value = GlobalVars.limitlives
	barra_vida.value = GlobalVars.lives
	
	$"HUD_life_points_pause/panel R/points".text = "PONTOS: " + str(GlobalVars.score)
	$Nivel.text = str(GlobalVars.HUD_nivel)
	
	var barra_progresso: Range = $ProgressBar
	barra_progresso.value = barra_progresso.max_value
	
func update():
	opAValue = int(50 * GlobalVars.dificuty * 1.5 / GlobalVars.shootersWaitTime * (GlobalVars.howManyShooters + 1))
	if GlobalVars.howManyShooters >= 4 and GlobalVars.shootersWaitTime <= 0.15:
		$CanvasLayer/Panel/Option1/price1.text = "MAX"
	else:
		$CanvasLayer/Panel/Option1/price1.text = str(opAValue)
	opDValue = int(150 * ((GlobalVars.livesbuy + 1) * GlobalVars.dificuty))
	if GlobalVars.lives >= GlobalVars.limitlives:
		$CanvasLayer/Panel/Option4/price4.text = "MAX"
	else:
		$CanvasLayer/Panel/Option4/price4.text = str(opDValue)
	var cargas_cheias: int = int(ceil(GlobalVars.fuel_atual))
	opCValue = int(200 * GlobalVars.dificuty * max(1, cargas_cheias))
	if GlobalVars.fuel_atual >= GlobalVars.max_fuel:
		$CanvasLayer/Panel/Option3/price3.text = "MAX"
	else:
		$CanvasLayer/Panel/Option3/price3.text = str(opCValue)
	opBValue = int(250 * GlobalVars.dificuty * max(1, GlobalVars.bombs))
	if GlobalVars.bombs >= GlobalVars.max_bombs:
		$CanvasLayer/Panel/Option2/price2.text = "MAX"
	else:
		$CanvasLayer/Panel/Option2/price2.text = str(opBValue)
func _on_option_1_button_down() -> void:
	pedir_confirmacao("balas")
	


func _on_option_2_button_down() -> void:
	pedir_confirmacao("bomba")
	


func _on_option_3_button_down() -> void:
	pedir_confirmacao("recarga")
	pass # Replace with function body.


func _on_option_4_button_down() -> void:
	pedir_confirmacao("vida")
	pass # Replace with function body.


func _on_return_game_button_down() -> void:
	out(game)
func out(Game: PackedScene):
	if tem_popup_aberto():
		return
	if Exit == false:
		Exit = true
		GlobalVars.dificuty += 0.3
		GlobalVars.HUD_nivel += 1
		print(GlobalVars.dificuty)
		$CanvasLayer/FadeIn/AnimationPlayer.play("fade out")
		await $CanvasLayer/FadeIn/AnimationPlayer.animation_finished
		get_tree().change_scene_to_file("res://Scenes/normal/game scene.tscn")
	pass # Replace with function body.

func cantbuy():
	$CanvasLayer/Panel/Option1/price1.text = "sem estoque"
	$CanvasLayer/Panel/Option2/price2.text = "sem estoque"
	$CanvasLayer/Panel/Option3/price3.text = "sem estoque"
func _on_delay_timeout() -> void:
	wait = false
	$delay.stop()
	pass # Replace with function body.


func _on_yes_pressed() -> void:
	var comprar: String = item_pendente
	fechar_popups()
	if comprar == "balas":
		opA()
	elif comprar == "vida":
		opD()
	elif comprar == "bomba":
		opB()
	elif comprar == "recarga":
		opC()
	mostrar_compra_realizada(comprar)
	

func _on_no_pressed() -> void:
	fechar_popups()

func _on_ok_pressed() -> void:
	fechar_popups()

func _on_ok_2_pressed() -> void:
	fechar_popups()
	
func animar_botao(botao: BaseButton, delta: float) -> void:
	var escala_alvo: Vector2 = Vector2.ONE
	if botao.visible and botao.is_hovered():
		escala_alvo = Vector2(1.08, 1.08)
	botao.scale = botao.scale.lerp(escala_alvo, 12.0 * delta)
