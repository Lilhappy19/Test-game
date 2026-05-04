class_name Player extends RigidBody3D

@export_category("player movment settings")
@export var speed : float = 5
@export var speed_M : float = 2
@export var jump : float = 10
@export_category("collision checks")
@export var ground_check : ShapeCast3D
@export_category("Camera")
@export var sans : float = 1

@onready var _player_camera : Player_Camera = $Camera3D

var _Movement : Movement

func _ready() -> void:
	#ignore player body
	ground_check.add_exception(self)
	
	#_init camera
	_player_camera.player = self
	_player_camera.sans = sans
	
	#temp hide mouse coursur
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	_Movement = Movement.new(speed,jump,self,speed_M)

func _physics_process(_delta: float) -> void:
	_Movement._Run()
	_player_camera._Run()
