extends AnimatableBody3D
var life:int = 1
var shootloader = preload("res://Scenes/enemy_shoot.tscn")

func _on_timer_shoot_timeout() -> void:
	var EnemyShoot = shootloader.instantiate()
	add_child(EnemyShoot)
	pass # Replace with function body.

func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("shot"):
		area.queue_free() # remove o tiro
		life = life + 1
		if life > 3:
			$".".queue_free() # remove o inimigo
			
			pass
	pass # Replace with function body.
