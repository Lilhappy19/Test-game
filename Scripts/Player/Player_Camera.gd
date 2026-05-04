class_name Player_Camera extends Camera3D

var player : Player
var sans : float

var look_dir : Vector2
	
func _Run() -> void:
	_cam_rotate()

func _cam_rotate(_sans_mod : float = 0.1) -> void:
	player.rotation.y -= look_dir.x * _sans_mod * sans
	rotation.x = clamp(rotation.x - look_dir.y * _sans_mod * sans, -1.5, 1.5)
	look_dir = Vector2.ZERO
	
	rotation.y = wrapf(rotation.y,-PI,PI)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion :
		look_dir += event.relative * 0.1
