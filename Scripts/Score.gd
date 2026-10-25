extends Node
@export var score:int = 0
var oldvalue:int = 0
var lives = 0
var oldlive = 0
func _process(delta: float) -> void:
	score = GlobalVars.score
	if score > oldvalue:
		changepoint()
	lives = GlobalVars.lives
	if lives != oldlive:
		liveschange()
		pass
	pass

func changepoint():
	oldvalue = score
	var LebalPoints = $"CanvasLayer/panel R/points"
	LebalPoints.text = "Points: " + str(score)
func liveschange():
	var labellive = $"CanvasLayer/panel R/lives"
	labellive.text = "Vidas: " + str(GlobalVars.lives)
	oldlive = lives
