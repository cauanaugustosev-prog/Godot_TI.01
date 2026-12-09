extends Node

@onready var player: AudioStreamPlayer = $MusicPlayer
var tween_volume: Tween

func baixar_volume_partida(db_alvo: float = -10, duracao: float = 1.0) -> void:
	if tween_volume and tween_volume.is_valid():
		tween_volume.kill()
	tween_volume = create_tween()
	tween_volume.tween_property(player, "volume_db", db_alvo, duracao)

func restaurar_volume_normal(duracao: float = 1.0) -> void:
	if tween_volume and tween_volume.is_valid():
		tween_volume.kill()
	tween_volume = create_tween()
	tween_volume.tween_property(player, "volume_db", 0.0, duracao)
