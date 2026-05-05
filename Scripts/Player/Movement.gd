class_name Movement extends Node

var speed : float
var speed_M : float
var jump : float

var player : Player

enum speed_modes {
	walk,
	run
	}

var current_speed_mode : speed_modes = speed_modes.walk

func _init(_speed : float , _jump : float,_player : Player,_speed_M : float) -> void:
	speed = _speed
	jump = _jump
	player = _player
	speed_M = _speed_M

func _Run():
	_Move()
	_Jump()

func _get_dir() -> Vector3:
	var dir : Vector3 = Vector3.ZERO
	
	if Input.is_action_pressed("Move_Forward"):
		dir.z = -1
	if Input.is_action_pressed("Move_Backwards"):
		dir.z = 1
	if Input.is_action_pressed("Move_Left"):
		dir.x = -1
	if Input.is_action_pressed("Move_Right"):
		dir.x = 1
	
	dir = dir.normalized().rotated(Vector3.UP,player.rotation.y)
	
	return dir

func _get_speed_mode() -> speed_modes :
	var is_on_ground : bool = player.ground_check.is_colliding()
	
	if is_on_ground and Input.is_action_pressed("Move_Sprint"):
		return speed_modes.run
	elif is_on_ground and not Input.is_action_pressed("Move_Sprint"):
		return speed_modes.walk
	
	return current_speed_mode

func _Jump() -> void:
	if player.ground_check.is_colliding() and Input.is_action_just_pressed("Move_Jump"):
		player.linear_velocity.y = jump

func _Move() -> void:
	var dir = _get_dir()
	current_speed_mode = _get_speed_mode()
	
	#apply velocity
	if current_speed_mode == speed_modes.run:
		player.linear_velocity.x = dir.x * speed * speed_M
		player.linear_velocity.z = dir.z * speed * speed_M
	elif current_speed_mode == speed_modes.walk:
		player.linear_velocity.x = dir.x * speed
		player.linear_velocity.z = dir.z * speed
