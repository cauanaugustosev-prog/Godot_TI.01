extends Marker3D

@export var powerup_scenes: Array[PackedScene]

@export var spawn_delay_min: float = 15.0
@export var spawn_delay_max: float = 20.0

@export var spawn_height: float = 8.0
@export var fall_time: float = 2.0

@onready var timer: Timer = $Timer

var active_powerup: Node3D
var game_active: bool = true


func _ready() -> void:
	timer.one_shot = true
	timer.timeout.connect(summon)
	schedule_spawn()


func schedule_spawn() -> void:
	if game_active and not is_instance_valid(active_powerup):
		timer.wait_time = randf_range(
			spawn_delay_min,
			spawn_delay_max
		)
		timer.start()


func summon() -> void:
	if not game_active:
		return

	if powerup_scenes.is_empty():
		return

	var chosen_scene = powerup_scenes.pick_random()
	active_powerup = chosen_scene.instantiate() as Node3D

	if active_powerup == null:
		return

	get_tree().current_scene.add_child(active_powerup)

	# Escolhe uma posição aleatória no eixo X e y
	var target_position = global_position + Vector3(
	randf_range(-9.0, 14.0),
	randf_range(-5.0, 5.0),
	0
)

	# Nasce acima da posição final no eixo Z
	active_powerup.global_position = target_position + Vector3(0, 0, spawn_height)

	active_powerup.tree_exited.connect(_on_powerup_removed)

	var tween = create_tween()

	tween.tween_property(
		active_powerup,
		"global_position",
		target_position,
		fall_time
	)


func _on_powerup_removed() -> void:
	active_powerup = null
	schedule_spawn()


func stop_spawning() -> void:
	game_active = false
	timer.stop()
