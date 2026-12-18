extends CharacterBody3D


const SPEED := 5.0
const GROUND_ACCEL := 10.0
const JUMP_IMPULSE := 6.5


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= ProjectSettings.get_setting("physics/3d/default_gravity") * delta
	else:
		if Input.is_action_just_pressed("Jump"):
			velocity.y += JUMP_IMPULSE

		var input_dir := Input.get_vector("Left", "Right", "Up", "Down")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		
		var wish_vel := direction * SPEED
		
		
		#framerate independent movement smoothing
		velocity = wish_vel + (velocity - wish_vel) * exp(-GROUND_ACCEL * delta)

	move_and_slide()
