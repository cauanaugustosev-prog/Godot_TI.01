extends Control

@onready var popup_options: Control = $Options
@onready var popup_ajuda: Control = $Ajuda

func _ready() -> void:
	visible = false
	popup_options.visible = false
	popup_ajuda.visible = false
	get_tree().paused = false
	var resolucao_base := Vector2(1152.0, 648.0)
	var viewport_atual := get_viewport().get_visible_rect().size
	scale = viewport_atual / resolucao_base
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		alternar_pausa()

func alternar_pausa() -> void:
	var novo_estado: bool = not get_tree().paused
	get_tree().paused = novo_estado
	visible = novo_estado
	if not novo_estado:
		popup_options.visible = false
		popup_ajuda.visible = false
func _on_voltar_pressed() -> void:
	alternar_pausa()

func _on_opçoes_pressed() -> void:
	popup_options.visible = not popup_options.visible
	if popup_options.visible:
		popup_ajuda.visible = false
	
func _on_reiniciar_pressed() -> void:
	GlobalVars.lives = GlobalVars.limitlives
	GlobalVars.score = 0
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_fechar_pressed() -> void:
	GlobalVars.lives = GlobalVars.limitlives
	GlobalVars.score = 0
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/normal/StartGame.tscn")

func _on_pause_buttom_pressed() -> void:
	alternar_pausa()

func _on_ajuda_pause_pressed() -> void:
	popup_ajuda.visible = not popup_ajuda.visible
	if popup_ajuda.visible:
		popup_options.visible = false
	
func _on_x_3_pressed() -> void:
	popup_ajuda.visible = false
