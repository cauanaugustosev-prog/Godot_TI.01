extends Node3D
@onready var shoot = preload("res://Objects/Enemys/Winds/HappyGuyShoot.tscn")
@onready var mymarker2 = $Marker3D/Marker3D2
@onready var mymarker = $Marker3D
@onready var mymarker3 = $Marker3D/Marker3D3
func _ready() -> void:
	$"../../attack".timeout.connect(_on_attack_timeout)
func _on_attack_timeout() -> void:
	$attack.wait_time = 5
	var shoot1 = shoot.instantiate()
	get_parent().get_parent().add_sibling(shoot1)
	shoot1.global_position = global_position
	shoot1.speed = 7
	shoot1.direction = shoot1.global_position - mymarker.global_position
	
	var shoot3 = shoot.instantiate()
	get_parent().get_parent().add_sibling(shoot3)
	shoot3.global_position = global_position
	shoot3.speed = 7
	shoot3.direction = shoot3.global_position - mymarker2.global_position
	
	var shoot5 = shoot.instantiate()
	get_parent().get_parent().add_sibling(shoot5)
	shoot5.global_position = global_position
	shoot5.speed = 7
	shoot5.direction = shoot5.global_position - mymarker3.global_position
	
	await get_tree().create_timer(0.5).timeout
	
	var shoot2 = shoot.instantiate()
	get_parent().get_parent().add_sibling(shoot2)
	shoot2.global_position = global_position
	shoot2.direction = shoot2.global_position - mymarker.global_position
	shoot2.speed = 14
	
	var shoot4 = shoot.instantiate()
	get_parent().get_parent().add_sibling(shoot4)
	shoot4.global_position = global_position
	shoot4.direction = shoot4.global_position - mymarker2.global_position
	shoot4.speed = 14
	

	var shoot6 = shoot.instantiate()
	get_parent().get_parent().add_sibling(shoot6)
	shoot6.global_position = global_position
	shoot6.direction = shoot6.global_position - mymarker3.global_position
	shoot6.speed = 14
