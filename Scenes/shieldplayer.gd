extends Area3D

var lives: int = 3

func _ready() -> void:
	visible = false
	monitoring = false

func ativar() -> void:
	lives = 15
	visible = true
	monitoring = true

func _on_area_entered(area: Area3D) -> void:
	if area.is_in_group("enemy") or area.is_in_group("enemy shoot"):
		lives -= 1
		$AnimationPlayer.play("hit")

		if lives <= 0:
			visible = false
			monitoring = false
	pass # Replace with function body.
