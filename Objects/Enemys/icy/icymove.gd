extends RigidBody3D
var live = int(8 * GlobalVars.dificuty)
var die = false
@export var coin_amount: int = 3
@onready var progress = $SubViewport/ProgressBar
func _ready() -> void:
	progress.max_value = live
	progress.value = live

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if global_position.x < 3.5:
		global_position.x += delta * 1
	if global_position.x > 4:
		global_position.x -= delta * 1



@warning_ignore("unused_parameter")
func _on_bullet_collisor_area_entered(area: Area3D) -> void:
	if die == false:
		if area.has_method("explodir"):
			area.explodir()
			live -= 3
		else:
			area.queue_free()
			live -= 1

		$AnimationPlayer.play("hurt")
		progress.value = live
		if live <= 0:
			die = true
			spawn_coins()
			GlobalScript.DieMonster -= 1
			GlobalScript.howmanyHards -= 1
			$AnimationPlayer.play("die")			
			for child in $IceEnemy2/IceEnemy.get_children():
				child.queue_free()
			await $AnimationPlayer.animation_finished
			GlobalVars.score += 100
			$AnimationPlayer.play("wait")
			await $AnimationPlayer.animation_finished			
			queue_free()
		
	pass # Replace with function body.
	
func spawn_coins() -> void:
	for i in coin_amount:
		var coin = GlobalVars.coin_scene.instantiate()
		get_tree().current_scene.add_child(coin)
		coin.global_position = global_position + Vector3(i * 1, 0, 0)
