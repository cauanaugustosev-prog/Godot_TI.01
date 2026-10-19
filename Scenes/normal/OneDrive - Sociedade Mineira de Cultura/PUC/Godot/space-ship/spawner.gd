extends Marker3D

@export var obj:PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("ui_accept")):
		var clone = obj.instantiate()
		clone.position = position
		get_parent().add_child(clone)
	pass
