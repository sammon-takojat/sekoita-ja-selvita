extends CharacterBody3D


const SPEED := 5.0
const GROUND_ACCEL := 10.0
const JUMP_IMPULSE := 4.5


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_IMPULSE

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("Left", "Right", "Up", "Down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	var wish_vel := direction * SPEED
	
	velocity = wish_vel + (velocity - wish_vel) * exp(-GROUND_ACCEL * delta)

	move_and_slide()
