extends AudioListener2D
@onready var Audio = $AudioStreamPlayer2D
var Song = preload("res://Audio/Music/aldioJogo (2).wav")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Audio.stream = Song
	Audio.autoplay = true
	




func _on_audio_stream_player_2d_finished() -> void:
	Audio.play(Song)
	
	pass # Replace with function body.
