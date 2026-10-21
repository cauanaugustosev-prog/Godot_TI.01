extends Marker3D


@export var max_inimigos = 0
var score_for_boss = randi_range(100,150)
var score_spawn = 0
@export var listEasy: Array[PackedScene]
@export var listMid: Array[PackedScene] 
@export var listHard: Array[PackedScene]
var HowMuchEnemys = 0 


func _ready():
	GlobalScript.signal_func.connect(_on_signal_func)

func _on_timer_timeout() -> void:
	var type = randi_range(1,7)
	var timer = $Timer
	timer.wait_time = randi_range(2,5)
	
	
	if type == 1 or type == 2 or type == 3:
		score_spawn += 2
		timer.wait_time -= 1
		what_enemy(1)
		
		pass
		
	if type == 4 or type == 5:
		score_spawn += 4
		timer.wait_time += 0.5
		what_enemy(2)
		
		pass
		
	if type == 6:
		what_enemy(3)
		score_spawn += 7
		print()
		timer.wait_time += 2
		pass

	change_place()

	
	
		
func what_enemy(numb: int):
	var Enemy
	if score_spawn < score_for_boss:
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
				Enemy = listMid[numbenemy]
				spawn_enemy_type(Enemy)
	else:
		
		pass
		
	
	
func spawn_enemy_type(Enemyname: PackedScene):
	if HowMuchEnemys < max_inimigos:
		var Enemyloader = Enemyname.instantiate()
		add_sibling(Enemyloader)
		Enemyloader.position = self.position
		HowMuchEnemys += 1
	pass
	
func change_place():
	position.x = randi_range(-2,11)
	
func kill_Everyone():
	var enemys_Object = $"../enemys"
	enemys_Object.queue_free()
	pass

func _on_signal_func():
	HowMuchEnemys -= 1
	
	print(HowMuchEnemys)
