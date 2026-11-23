extends Control

@onready var popup_options: Control = $Options

func _ready() -> void:
	visible = false
	popup_options.visible = false
	get_tree().paused = false
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		alternar_pausa()

func alternar_pausa() -> void:
	var novo_estado: bool = not get_tree().paused
	get_tree().paused = novo_estado
	visible = novo_estado
	if not novo_estado:
		popup_options.visible = false

func _on_voltar_pressed() -> void:
	alternar_pausa()

func _on_opçoes_pressed() -> void:
	popup_options.visible = not popup_options.visible

func _on_reiniciar_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_fechar_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/normal/StartGame.tscn")

func _on_pause_buttom_pressed() -> void:
	alternar_pausa()
