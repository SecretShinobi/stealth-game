class_name Guard
extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5

@export var patrol: Path3D

var direction = Vector3.ZERO
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var jump_velocity = 5
var air_lerp_speed = 2.5


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	print(str(patrol))
	move_and_slide()
