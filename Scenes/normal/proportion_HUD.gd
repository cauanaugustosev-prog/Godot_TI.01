extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var resolucao_base := Vector2(1152.0, 648.0)
	var viewport_atual := get_viewport().get_visible_rect().size
	scale = viewport_atual / resolucao_base
