class_name Player_Camera extends Camera3D

var player : Player
var sans : float

const _sans_mod : float = 0.1

var look_dir : Vector2

func _Run() -> void:
	_cam_rotate()

func _cam_rotate() -> void:
	player.rotation.y -= look_dir.x * _sans_mod * sans
	player.rotation.y = wrapf(player.rotation.y, -PI, PI)

	rotation.x = clamp(rotation.x - look_dir.y * _sans_mod * sans, -1.5, 1.5)
	look_dir = Vector2.ZERO

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion :
		look_dir += event.relative * 0.1
