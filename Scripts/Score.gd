extends Node
@export var score:int = 0
var oldvalue:int = 0
var lives = 0
var oldlive = 0
var oldlimit = 0

func _ready() -> void:
	liveschange()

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
