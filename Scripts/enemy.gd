extends RigidBody3D
var life:int = int(3 * GlobalVars.dificuty)
var morrendo: bool = false
var shootloader = preload("res://Scenes/enemy_shoot.tscn")
@export var coin_amount: int = 1
@export var ScoreValue: int
@onready var progresslive = $SubViewport/ProgressBar
func _ready() -> void:
	$TimerShoot.wait_time = 1.2
	var animation = $Animation
	animation.play("Entrada")
	progresslive.max_value = life
	progresslive.value = life
	$TimerShoot.start()
func _on_timer_shoot_timeout() -> void:
	if morrendo:
		return
	var EnemyShoot = shootloader.instantiate()
	add_child(EnemyShoot)
	EnemyShoot.top_level = true
	EnemyShoot.global_position = $Fire.global_position
	$TimerShoot.wait_time = 2
	

	pass # Replace with function body.

func _on_area_3d_area_entered(area: Area3D) -> void:
	if morrendo:
		return
	if area.is_in_group("shot"):
		life -= 1
		area.queue_free() # remove o tiro
		
	elif area.is_in_group("bomb"):
		life -= 2
		
	progresslive.value = life
	$huts.play("hurt")
	if life <= 0:
		morrer() 
			
			
	pass # Replace with function body.


func morrer() -> void:
	morrendo = true	
	GlobalScript.DieMonster -= 1
	var animator = $Animation
	animator.play("Dead")
	GlobalVars.score += ScoreValue
	spawn_coins()
	linear_velocity = Vector3(0, -16, 0)
	
	await $Animation.animation_finished
	queue_free()
	
pass

func spawn_coins() -> void:
	for i in coin_amount:
		var coin = GlobalVars.coin_scene.instantiate()
		get_tree().current_scene.add_child(coin)
		coin.global_position = global_position + Vector3(i * 1, 0, 0)
