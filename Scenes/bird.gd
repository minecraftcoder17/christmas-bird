extends CharacterBody2D


const SPEED = 300.0
const FLAP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	velocity.x = SPEED
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump"):
		velocity.y = FLAP_VELOCITY

	$Sprite2D.rotation = move_toward($Sprite2D.rotation, clampf(velocity.y / 1000.0, -0.5, 0.8), delta*10)
	move_and_slide()
