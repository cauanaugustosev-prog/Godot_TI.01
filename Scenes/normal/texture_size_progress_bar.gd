extends TextureProgressBar

func _ready() -> void:
	var resolucao_base := Vector2(1152.0, 648.0)
	var offset_base := Vector2(22.0, 22.0)
	var proporcao := get_viewport_rect().size / resolucao_base
	
	texture_progress_offset = offset_base * proporcao
