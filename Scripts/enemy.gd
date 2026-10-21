
extends AnimatableBody3D
var life:int = 1
var morrendo: bool = false
var shootloader = preload("res://Scenes/enemy_shoot.tscn")
@export var ScoreValue: int
func _ready() -> void:
	var animation = $Animation
	animation.play("Entrada")


func _on_timer_shoot_timeout() -> void:
	if morrendo:
		return
	var EnemyShoot = shootloader.instantiate()
	add_child(EnemyShoot)
	EnemyShoot.top_level = true
	EnemyShoot.global_position = $Fire.global_position
	$TimerShoot.wait_time = 6

	pass # Replace with function body.

func _on_area_3d_area_entered(area: Area3D) -> void:
	if morrendo:
		return
	if area.is_in_group("shot"):
		area.queue_free() # remove o tiro
		life = life + 1
		if life > 3:
			morrer() 
			
			pass
	pass # Replace with function body.


func morrer() -> void:
	morrendo = true
	var animator = $Animation
	animator.play("Dead")
	GlobalScript.DieMonster += 1
	Score.score += ScoreValue
	GlobalScript.signal_func.emit()
	$Smoke.restart()
	await $Animation.animation_finished
	queue_free()
	
	pass
