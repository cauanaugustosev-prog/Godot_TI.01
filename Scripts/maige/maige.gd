extends RigidBody3D
var direction = 0
var attacking = false
var lives = 700000000000000000
var attackpreload = preload("res://Objects/Enemys/maige/maige_attack.tscn")
@onready var wait = $wait
@onready var timeattack = $timeforattack

func _ready() -> void:
	var animation = $AnimationPlayer
	animation.play("entrace")
	await animation.animation_finished
	var rand = [1,-1]
	direction = rand.pick_random()

	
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
	timeattack.start()
	var rand = [1,-1]
	direction = rand.pick_random()
	pass # Replace with function body.




func _on_area_3d_area_entered(area: Area3D) -> void:
	area.queue_free()
	if lives > 0:
		lives -= 1
	else:
		GlobalVars.score += 100
		GlobalScript.DieMonster -= 1
		var animator = $AnimationPlayer
		wait.stop()
		timeattack.stop()
		animator.play("out")
		await animator.animation_finished
		self.queue_free()
			
			
		
		
	pass # Replace with function body.
