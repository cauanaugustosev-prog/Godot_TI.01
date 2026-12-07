extends Marker3D


@export var max_inimigos = 0
var score_for_boss = randi_range(75 * GlobalVars.dificuty,25 + (75 * GlobalVars.dificuty))
var score_spawn = 0
@export var listEasy: Array[PackedScene]
@export var listMid: Array[PackedScene] 
@export var listHard: Array[PackedScene]
@export var boss: Array[PackedScene]
@onready var timer = $Timer
@onready var progress = $"../../CanvasLayer/ProgressBar"
var parts = 0
var out = false
func _ready() -> void:
	timer.start()
	GlobalScript.DieMonster = 0
	GlobalScript.TimerMinTimeWait = 4
	GlobalScript.howmanyHards = 0
	progress.max_value = score_for_boss
	@warning_ignore("integer_division")
	parts = int(score_for_boss / 4)




func _process(delta: float) -> void:
	if progress.value < score_spawn:
		progress.value += delta * 5


func _on_timer_timeout() -> void:
	if GlobalScript.DieMonster <= 0:
		if GlobalScript.TimerMinTimeWait > 2:
			GlobalScript.TimerMinTimeWait -= 0.5
	summon(randi_range(1,6))
	if randi_range(0,10) == 5 and GlobalScript.DieMonster < 3 and GlobalScript.howmanyHards <= 1:
		timerTimeChoose(7)
		await get_tree().create_timer(2).timeout
		summon(1)
		await get_tree().create_timer(0.2).timeout
		summon(1)
		await get_tree().create_timer(0.2).timeout
		summon(4)
		score_spawn += 15
		timerTimeChoose(10)

func summon(type: int):
	change_place()
	if score_spawn > parts:
		if GlobalScript.TimerMinTimeWait > 2:
			GlobalScript.TimerMinTimeWait -= 1
			parts *= 2
	
	if score_spawn < score_for_boss:
		if GlobalScript.DieMonster < max_inimigos:
			if type <= 3:
				score_spawn += 3
				timerTimeChoose(1)
				what_enemy(1)
			elif type <= 5:
				score_spawn += 5
				timerTimeChoose(2)
				what_enemy(2)
			else:
				if GlobalScript.howmanyHards < 2:
					what_enemy(3)
					score_spawn += 8
					GlobalScript.howmanyHards += 1
					timerTimeChoose(4)
				else:
					summon(randi_range(2,5))
		if score_spawn >= score_for_boss:
			summonBoss()
			pass




func summonBoss():
	await get_tree().create_timer(7).timeout
	timer.stop()

	var cycle: AnimationPlayer = $"../../change time"

	if GlobalVars.is_night():
		cycle.play("get day")      # night level: sun rises
	else:
		cycle.play("get night")    # day level: sun sets
	await cycle.animation_finished

	if not boss.is_empty() and GlobalVars.dificuty > 2:
		spawn_enemy_type(boss.pick_random())
	else:
		if out == false:
			out = true
			$"../../fade in/fade in anim".play("fade out")
			await $"../../fade in/fade in anim".animation_finished
			get_tree().change_scene_to_file("res://Scenes/normal/store.tscn")
	pass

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




func spawn_enemy_type(Enemyname: PackedScene):
	if GlobalScript.DieMonster < max_inimigos:
		var Enemyloader = Enemyname.instantiate()
		add_sibling(Enemyloader)
		Enemyloader.position = self.position
		GlobalScript.DieMonster += 1
	
func change_place():
	position.x = randi_range(-9,14)
	position.y = randi_range(10,14)

func SpecifitPlace(x: float, y: float):
	position.x = x
	position.y = y


func timerTimeChoose(time: float):
	@warning_ignore("integer_division")
	timer.wait_time = randf_range(GlobalScript.TimerMinTimeWait * (GlobalScript.DieMonster / 2) + time,GlobalScript.TimerMinTimeWait * (GlobalScript.DieMonster / 2) + 1.5 + time)
	print(timer.wait_time)
	print(GlobalScript.TimerMinTimeWait)
	timer.start()
	pass
