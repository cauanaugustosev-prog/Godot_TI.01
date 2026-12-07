extends RigidBody3D
var direction = 0
var attacking = false
var lives = int(7 * GlobalVars.dificuty)
var attackpreload = preload("res://Objects/Enemys/maige/maige_attack.tscn")
@export var coin_amount: int = 3
@onready var wait = $wait
@onready var timeattack = $timeforattack
@onready var lifebar = $SubViewport/ProgressBar
func _ready() -> void:
	var animation = $AnimationPlayer
	animation.play("entrace")
	await animation.animation_finished
	var rand = [1,-1]
	direction = rand.pick_random()
	lifebar.max_value = lives
	lifebar.value = lives

	
func _physics_process(delta: float) -> void:
	var Lef = $Lef
	var Rig = $Rig
	if attacking == true:
		direction = 0
		return
	if Rig.is_colliding() and Lef.is_colliding():
		direction = 0
	elif Lef.is_colliding():
		direction = 1
	elif Rig.is_colliding():
		direction = -1
	position.x += (delta * 3) * direction
	if position.y < 15:
		linear_velocity.y = 2
	else:
		linear_velocity.y = 0 
	
	if position.x > 29 or position.x < -15:
		$AnimationPlayer.play("entrace")
		position = Vector3(0,14,-19)

	


	



func _on_timeforattack_timeout() -> void:
	attacking = true
	var attackscene = attackpreload.instantiate()
	add_sibling(attackscene)
	attackscene.global_position = $"attack position".global_position
	wait.start()
	timeattack.stop()
	
	


func _on_wait_timeout() -> void:
	attacking = false
	wait.stop()
	timeattack.wait_time = 9
	timeattack.start()
	var rand = [1,-1]
	direction = rand.pick_random()
	pass # Replace with function body.




func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.has_method("explodir"):
		area.explodir()
		lives -= 3
	else:
		area.queue_free()
		lives -= 1
	if lives > 0:
		lifebar.value = lives
		var anim = $Mago/hitanimator
		anim.play("hit")
	else:
		$Mago/hitanimator.play("hit")
		GlobalScript.DieMonster -= 1
		GlobalScript.howmanyHards -= 1
		var animator = $AnimationPlayer
		wait.stop()
		timeattack.stop()
		animator.play("out")
		await animator.animation_finished
		GlobalVars.score += 100
		spawn_coins()
		self.queue_free()
	if lives == 0:
		var anim = $SubViewport/ProgressBar/bar
		anim.play("random")
			
		
		
	pass # Replace with function body.

func spawn_coins() -> void:
	for i in coin_amount:
		var coin = GlobalVars.coin_scene.instantiate()
		get_tree().current_scene.add_child(coin)
		coin.global_position = global_position + Vector3(i * 1, 0, 0)
