extends Marker3D


@export var max_inimigos = 0
var score_for_boss = randi_range(75 * GlobalVars.dificuty,25 + (75 * GlobalVars.dificuty))
var score_spawn = 0
@export var listEasy: Array[PackedScene]
@export var listMid: Array[PackedScene] 
@export var listHard: Array[PackedScene]
@onready var timer = $Timer
var timerMinWait = GlobalScript.TimerMinTimeWait

func _ready() -> void:
	if timerMinWait < 0.3:
		timerMinWait = 0.3
	timer.start()
	GlobalScript.DieMonster = 1
	GlobalScript.TimerMinTimeWait = 3

func _on_timer_timeout() -> void:
	if GlobalScript.DieMonster <= 0:
		GlobalScript.TimerMinTimeWait -= 1
	summon()

func summon():
	var type = randi_range(1,6)
	change_place()
	if score_spawn < score_for_boss:
		if GlobalScript.DieMonster <= max_inimigos:
			GlobalScript.DieMonster += 1		
			print("type " + str(type))
			if type <= 3:
				score_spawn += 3
				timerTimeChoose(-0.5)
				what_enemy(1)
			elif type <= 5:
				score_spawn += 5
				timerTimeChoose(0.5)
				what_enemy(2)
			else:
				what_enemy(3)
				score_spawn += 8
				timerTimeChoose(1.5)
		else:
			pass
	timer.start()
	
	
		
func what_enemy(numb: int):
	var Enemy
	if numb == 1:
		var numbenemy = randi_range(0,listEasy.size() - 1)
		if listEasy[numbenemy] != null:
			Enemy = listEasy[numbenemy]
			spawn_enemy_type(Enemy)
				
	elif numb == 2:
		var numbenemy = randi_range(0,listMid.size() - 1)
		if listEasy[numbenemy] != null:
			Enemy = listMid[numbenemy]
			spawn_enemy_type(Enemy)
	elif numb == 3:
		var numbenemy = randi_range(0,listHard.size() - 1)
		if listHard[numbenemy] != null:
			Enemy = listHard[numbenemy]
			spawn_enemy_type(Enemy)
			timer.start()
		
		pass
		
	
	
func spawn_enemy_type(Enemyname: PackedScene):
		var Enemyloader = Enemyname.instantiate()
		add_sibling(Enemyloader)
		Enemyloader.position = self.position
	
func change_place():
	position.x = randi_range(-10,17)
	position.y = randi_range(10,14)
	
func timerTimeChoose(time: float):
	timer.wait_time = randf_range(timerMinWait,timerMinWait + 1.5 + time)
	pass
