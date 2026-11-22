extends MeshInstance3D
var direction = 0
var choose = [-1, 1]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	direction = choose.pick_random()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation.z += deg_to_rad(delta * 35 * direction)
	pass
