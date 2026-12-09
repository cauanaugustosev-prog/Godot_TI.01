extends Camera3D
@export var anim: AnimationPlayer  
@export var score:int = 0
var oldvalue:int = 0
var lives = 0
var oldlive = 0
var oldlimit = 0
var rng = RandomNumberGenerator.new()
var tween: Tween
var initial_position: Vector3

func _ready() -> void:
	Music.baixar_volume_partida(-10.0, 1.0)
	apply_day_night()
	get_tree().call_group("joystick_hud", "set_visible", GlobalVars.joystick_ativo)
	liveschange()
	initial_position = position 

	
func shake(strength: float = 10, duration: float = 0.3) -> void:
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween()
	tween.tween_method(func(value: float):
		position = initial_position + Vector3(
			rng.randf_range(-value,value),rng.randf_range(-value,value), 0), strength, 0.0, duration)
	tween.tween_callback(func():position = initial_position)
	
func _process(delta: float) -> void:
	score = GlobalVars.score
	if score > oldvalue:
		changepoint()
	lives = GlobalVars.lives
	if lives != oldlive or GlobalVars.limitlives != oldlimit:
		liveschange()
		pass
	pass

func changepoint():
	oldvalue = score
	var LebalPoints = $"CanvasLayer/panel R/points"
	LebalPoints.text = "Pontos: " + str(score)
func liveschange():
	var labellive = $"CanvasLayer/panel R/lives"
	lives = GlobalVars.lives
	labellive.max_value = GlobalVars.limitlives
	labellive.value = lives
	oldlive = lives
	oldlimit = GlobalVars.limitlives
	

func _on_pause_buttom_pressed() -> void:
	pass # Replace with function body.
	

func apply_day_night() -> void:
	print("night? ", GlobalVars.is_night(), " | level: ", GlobalVars.HUD_nivel, " | anim: ", anim)


	if anim == null or not GlobalVars.is_night():
		return

	anim.play("get night")
	anim.seek(anim.current_animation_length, true)
	anim.pause()
