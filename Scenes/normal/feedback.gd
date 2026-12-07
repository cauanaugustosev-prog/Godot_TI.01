extends Control

@onready var wait_bomb: TextureRect= $wait_bomb
@onready var no_bombs: TextureRect = $no_bombs
@onready var no_recharge: TextureRect = $no_recharge

var tween_atual: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	esconder_todos()
	GlobalVars.mostrar_alerta_hud.connect(_on_mostrar_alerta)

func esconder_todos() -> void:
	wait_bomb.visible = false
	no_bombs.visible = false
	no_recharge.visible = false

func _on_mostrar_alerta(tipo: String) -> void:
	if tween_atual and tween_atual.is_valid():
		tween_atual.kill()
	esconder_todos()
	var alvo: TextureRect = null
	if tipo == "wait_bomb":
		alvo = wait_bomb
	elif tipo == "no_bombs":
		alvo = no_bombs
	elif tipo == "no_recharge":
		alvo = no_recharge
	if alvo == null:
		return
	alvo.visible = true
	alvo.modulate.a = 0.0
	alvo.scale = Vector2(0.85, 0.85)
	tween_atual = create_tween()
	tween_atual.set_parallel(true)
	tween_atual.tween_property(alvo, "modulate:a", 1.0, 0.18)
	tween_atual.tween_property(alvo, "scale", Vector2.ONE, 0.18).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
	tween_atual.set_parallel(false)
	tween_atual.tween_interval(1.6)
	tween_atual.tween_property(alvo, "modulate:a", 0.0, 0.25)
	tween_atual.tween_callback(esconder_todos)
