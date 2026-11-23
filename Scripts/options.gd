extends Control

@export var janela: Texture2D
@export var tela_cheia: Texture2D
@export var graficos: Array[Texture2D] = []
var vibracao: float = 1.0
@onready var visual_graficos: TextureButton = $Graficos
@onready var botao: TextureButton = $TextureButton
@onready var popup_contato: Control = $Contato_popup
@onready var popup_ajuda: Control = $Ajuda

var saturacao: Environment = preload("res://arts/Assets_godot/environment.tres")
var indice_grafico: int = 2
var em_tela_cheia: bool = false

func _ready() -> void:
	popup_contato.visible = false
	popup_ajuda.visible = false
	
func _on_texture_button_pressed() -> void:
	em_tela_cheia = not em_tela_cheia
	if em_tela_cheia:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		botao.texture_normal = tela_cheia
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		botao.texture_normal = janela


func _on_graficos_pressed() -> void:
	indice_grafico = (indice_grafico + 1) % graficos.size()
	visual_graficos.texture_normal = graficos[indice_grafico]
	
	if indice_grafico == 0:
		get_viewport().msaa_3d = Viewport.MSAA_DISABLED
		get_viewport().scaling_3d_scale = 0.75
	elif indice_grafico == 1:
		get_viewport().msaa_3d = Viewport.MSAA_2X
		get_viewport().scaling_3d_scale = 1.0
	elif indice_grafico == 2:
		get_viewport().msaa_3d = Viewport.MSAA_4X
		get_viewport().scaling_3d_scale = 1.0
	
	print("Índice: ", indice_grafico, "MSAA: ", get_viewport().msaa_3d, "Escala: ", get_viewport().scaling_3d_scale)


func _on_h_slider_value_changed(value: float) -> void:
	var bus = AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_db(bus, linear_to_db(value))


func _on_music_value_changed(value: float) -> void:
	var bus_index = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(bus_index, linear_to_db(value))
	print("Volume: ", AudioServer.get_bus_volume_db(bus_index))


func _on_vibration_value_changed(value: float) -> void:
	vibracao = value
	if vibracao > 0:
		Input.start_joy_vibration(0, vibracao * 0.5, vibracao * 0.5, 0.1)
		print("Intensidade vibração: ", vibracao)

func _on_saturacao_value_changed(value: float) -> void:
	saturacao.adjustment_saturation = value 
	print("Saturação atual: ", saturacao.adjustment_saturation)

func _on_x_pressed() -> void:
	visible = false
	popup_contato.visible = false
	popup_ajuda.visible = false

func _on_contato_pressed() -> void:
	if popup_contato.visible:
		popup_contato.visible = false
	else:
		popup_contato.visible = true
	if popup_ajuda.visible:
		popup_ajuda.visible = false

func _on_x_2_pressed() -> void:
	popup_contato.visible = false


func _on_ajuda_buttom_pressed() -> void:
	if popup_ajuda.visible:
		popup_ajuda.visible = false
	else:
		popup_ajuda.visible = true
	if popup_contato.visible:
		popup_contato.visible = false

func _on_x_3_pressed() -> void:
	popup_ajuda.visible = false
	
