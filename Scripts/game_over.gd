extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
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
	pass # Replace with function body.
	$Button2.grab_focus()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://Scenes/normal/StartGame.tscn")
	pass


func _on_button_2_button_down() -> void:
	get_tree().change_scene_to_file("res://Scenes/normal/StartGame.tscn")
	pass # Replace with function body.
