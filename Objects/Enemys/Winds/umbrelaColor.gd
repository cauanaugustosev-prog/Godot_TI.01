extends MeshInstance3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var albedo = get_active_material(0).duplicate() as StandardMaterial3D
	var coloroptions = [
		Color.DARK_SEA_GREEN,
		Color.CORNFLOWER_BLUE,
		Color.DARK_ORANGE,
		Color.MAROON,
		Color.DARK_BLUE,
		Color.DARK_SLATE_BLUE,
		Color.DEEP_PINK,
		Color.DARK_TURQUOISE,
		Color.INDIAN_RED,
		Color.PURPLE,
		Color.BLACK,
		Color.MEDIUM_SLATE_BLUE,
		Color.DARK_OLIVE_GREEN
		]
	albedo.albedo_color = coloroptions.pick_random()
	albedo.roughness = 0
	self.set_surface_override_material(0, albedo)
