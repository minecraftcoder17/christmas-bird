extends CharacterBody2D

signal died

const SPEED = 200.0
const FLAP_VELOCITY = -400.0
var started = false
#we're gonna wait for the very first jump before anything moves, so you have time to get ready

var alive = true

func _physics_process(delta: float) -> void:

	if not alive:
		return
		#if we're dead, don't do anything at all

	if Input.is_action_just_pressed("Jump"):
		velocity.y = FLAP_VELOCITY
		started = true
		#we SET the y velocity here instead of adding to it, so all of the jumps seem the same

	if not started:
		return
		
	velocity.x = SPEED
	# Add the gravity.

	if not is_on_floor():
		velocity += get_gravity() * delta

	$Sprite2D.rotation = move_toward($Sprite2D.rotation, clampf(velocity.y / 1000.0, -0.5, 0.8), delta*10)
	move_and_slide()


	if get_slide_collision_count() > 0:
		die()
		#move_and_slide keeps count of everything santa bumped into this frame.
		#if that number isn't zero, he hit something

func die() -> void:
	alive = false
	died.emit()
