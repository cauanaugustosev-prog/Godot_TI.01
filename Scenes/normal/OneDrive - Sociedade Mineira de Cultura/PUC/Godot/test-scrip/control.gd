extends Control
@onready var a = $TextEdit
@onready var b = $TextEdit2
@onready var label = $Label

func _on_button_pressed() -> void:
	var total = a + b
	label.text = total
	pass # Replace with function body.
