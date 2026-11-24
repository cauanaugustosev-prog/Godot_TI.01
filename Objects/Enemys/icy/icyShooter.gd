extends Node3D
var shootdirection: Vector3
var shoot = preload("res://Objects/Enemys/icy/icy_shoot.tscn")
@onready var mymarker = $Marker
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not $"../../../Timer".timeout.is_connected(_on_timer_timeout):
		$"../../../Timer".timeout.connect(_on_timer_timeout)

	shootdirection = mymarker.global_rotation



func _on_timer_timeout() -> void:
	shootFunc()
func shootFunc():
	var shoot1 = shoot.instantiate()
	var shoot2 = shoot.instantiate()
	var shoot3 = shoot.instantiate()
	var shoot4 = shoot.instantiate()
	var shoot5 = shoot.instantiate()
	add_sibling(shoot1)
	
	shoot1.direction = shoot1.global_position - mymarker.global_position
	await get_tree().create_timer(0.2).timeout
	add_sibling(shoot2)
	
	shoot2.direction = shoot2.global_position - mymarker.global_position
	await get_tree().create_timer(0.2).timeout
	add_sibling(shoot3)

	shoot3.direction = shoot3.global_position - mymarker.global_position
	await get_tree().create_timer(0.2).timeout
	add_sibling(shoot4)
	
	shoot4.direction = shoot4.global_position - mymarker.global_position
	await get_tree().create_timer(0.2).timeout
	
	add_sibling(shoot5)
	shoot5.direction = shoot5.global_position - mymarker.global_position
	
