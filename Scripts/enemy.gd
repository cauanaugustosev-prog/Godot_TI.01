extends AnimatableBody3D
var shootloader = preload("res://Scenes/enemy_shoot.tscn")

func _on_timer_shoot_timeout() -> void:
	var EnemyShoot = shootloader.instantiate()
	add_child(EnemyShoot)
	pass # Replace with function body.


func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.is_in_group("shot"):
		area.queue_free() # remove o tiro
		queue_free() # remove o inimigo
	pass # Replace with function body.
