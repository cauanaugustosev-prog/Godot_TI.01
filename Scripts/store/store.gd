extends Node3D
var opAValue = 100
var opDValue = 100
@export var game: PackedScene 
var Exit = false
var wait = false
func _ready() -> void:
	GlobalVars.money += int(GlobalVars.score)
	updateStore()
	update()
	GlobalVars.score = 0
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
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
		
	
	
func opA():
	if checkRecurses(opAValue) == true:
		if GlobalVars.howManyShooters < 4:
			GlobalVars.howManyShooters += 1
			GlobalVars.dificuty += 0.1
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
	pass
func opC():
	pass
func opD():
	if checkRecurses(opDValue) == true:
		if GlobalVars.lives < 3:
			GlobalVars.lives += 1
			GlobalVars.livesbuy += 1
			GlobalVars.dificuty += 0.2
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
	
func update():
	opAValue = int(150 * GlobalVars.dificuty / GlobalVars.shootersWaitTime * (GlobalVars.howManyShooters + 1))
	$CanvasLayer/Panel/Option1/price1.text = str(opAValue)
	opDValue = int(100 * (GlobalVars.livesbuy + 1 * GlobalVars.dificuty))
	$CanvasLayer/Panel/Option4/price4.text = str(opDValue)
	


func _on_option_1_button_down() -> void:
	opA()
	


func _on_option_2_button_down() -> void:
	opB()
	


func _on_option_3_button_down() -> void:
	opC()
	pass # Replace with function body.


func _on_option_4_button_down() -> void:
	opD()
	pass # Replace with function body.


func _on_return_game_button_down() -> void:
	out(game)
func out(Game: PackedScene):
	GlobalVars.dificuty += 0.3
	print(GlobalVars.dificuty)
	$CanvasLayer/FadeIn/AnimationPlayer.play("fade out")
	await $CanvasLayer/FadeIn/AnimationPlayer.animation_finished
	get_tree().change_scene_to_packed(Game)
	pass # Replace with function body.


func _on_delay_timeout() -> void:
	wait = false
	$delay.stop()
	pass # Replace with function body.
