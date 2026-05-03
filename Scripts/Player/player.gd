class_name Player extends RigidBody3D

@export_category("player movment settings")
@export var speed : float = 100
@export var speed_M : float = 2
@export var jump : float = 500
@export_category("collision checks")
@export var ground_check : ShapeCast3D

var _Movement : Movement

func _ready() -> void:
	#ignore player body
	ground_check.add_exception(self)
	
	_Movement = Movement.new(speed,jump,self,speed_M)

func _physics_process(delta: float) -> void:
	_Movement._Run(delta)
