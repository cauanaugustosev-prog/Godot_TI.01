extends CharacterBody3D
@export var coin_amount: int = 2
@onready var R = $R
@onready var L = $L
var lives = int(4 * GlobalVars.dificuty)
const SPEED = 3.0

var isfalling = false
var isreturning = false


var direction = 0
var Myhome
var die = false

@onready var progress = $SubViewport/ProgressBar

func _ready() -> void:
	if global_position.x < 0:
		direction = 1
	else:
		direction = -1
	progress.max_value = lives
	progress.value = lives

@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	if R.is_colliding():
		startFall()
		direction = -1
	if L.is_colliding():
		startFall()
		direction = 1
	if $Up.is_colliding():
		startFall()
		stopReturn()
	if $Down.is_colliding():
		Return()
	if global_position.y < 6:
		Return()
		
		
		
func _physics_process(delta: float) -> void:
	if isfalling == false:
		position.x += SPEED * delta * direction
	else:
		position.y += delta * SPEED * -1
		position.x += delta * SPEED * direction
	if isreturning == true:
		position.y += delta * SPEED * 3.5
		$"Goin up/winds move".play("moves winds")
	
func stopReturn():
	isreturning = false

func Return():
	isreturning = true
	isfalling = false


func startFall():
	isfalling = true
	



func _on_area_3d_area_entered(area: Area3D) -> void:
	if die == false:
		if area.has_method("explodir"):
			area.explodir()
			lives -= 3
		else:
			area.queue_free()
			lives -= 1

		$Area3D/hurt.play("hurt")
		progress.value = lives
		if lives <= 0:
			die = true
			Return()
			spawn_coins()
			$CollisionShape3D.disabled = true
			$attack.stop()
			$stat.play("die already")
			await $stat.animation_finished
			GlobalScript.DieMonster -= 1
			GlobalVars.score += 50
			queue_free()
	
	
func spawn_coins() -> void:
	for i in coin_amount:
		var coin = GlobalVars.coin_scene.instantiate()
		get_tree().current_scene.add_child(coin)
		coin.global_position = global_position + Vector3(i * 1, 0, 0)
