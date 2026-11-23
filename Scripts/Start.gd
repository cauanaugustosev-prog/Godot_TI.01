extends Control

@onready var popup_creditos: Control = $Creditos
@onready var popup_options: Control = $Options2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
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
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://Scenes/normal/game scene.tscn")
	pass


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

func _on_credits_pressed() -> void:
	if popup_creditos.visible:
		popup_creditos.visible = false
	else:
		popup_creditos.visible = true
		popup_options.visible = false


func _on_x_creditos_pressed() -> void:
	popup_creditos.visible = false
