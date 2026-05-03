class_name Movement extends Node

var speed : float
var speed_M : float
var jump : float

@onready var player : Player

func _init(_speed : float , _jump : float,_player : Player,_speed_M : float) -> void:
	speed = _speed
	jump = _jump
	player = _player
	speed_M = _speed_M

func _Run(_delta : float):
	_Move(_delta)
	_Jump(_delta)

func _Jump(_delta : float):
	if player.ground_check.is_colliding() and Input.is_action_just_pressed("Move_Jump"):
		player.linear_velocity.y = jump * _delta

func _get_dir() -> Vector3:
	var dir : Vector3 = Vector3.ZERO
	
	if Input.is_action_pressed("Move_Forward"):
		dir.x += 1
	if Input.is_action_pressed("Move_Backwards"):
		dir.x -= 1
	if Input.is_action_pressed("Move_Left"):
		dir.z -= 1
	if Input.is_action_pressed("Move_Right"):
		dir.z += 1
	
	dir = dir.normalized().rotated(Vector3.UP,player.rotation.y)
	
	return dir

func _Move(_delta : float):
	var dir = _get_dir()
	
	#apply velocity
	if Input.is_action_pressed("Move_Sprint"):
		player.linear_velocity.x = dir.x * speed * speed_M * _delta
		player.linear_velocity.z = dir.z * speed * speed_M  * _delta
	else:
		player.linear_velocity.x = dir.x * speed * _delta
		player.linear_velocity.z = dir.z * speed * _delta
