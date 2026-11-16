extends Node3D
@onready var timer = $Timer
@export var myType = 0
var shoot = preload("res://Scenes/shoot.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = GlobalVars.shootersWaitTime
		

func _on_timer_timeout() -> void:
	if myType <= GlobalVars.howManyShooters:
		var shootinstance = shoot.instantiate()
		add_sibling(shootinstance)
		shootinstance.global_position  = self.global_position
		shootinstance.rotation = self.rotation
		if GlobalVars.LockAim == true:
			var direction = shootinstance.global_position.direction_to($"../Aim".global_position)
			shootinstance.direction = direction
		
		
