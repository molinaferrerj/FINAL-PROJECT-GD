extends CharacterBody2D

signal died

var gravity = 1200
var flap = -500
var alive = true

func _physics_process(delta):
	if not alive:
		return

	velocity.y += gravity * delta

	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = flap

	move_and_slide()

	if is_on_floor() or position.y < -50:
		_die()

func _die():
	if alive:
		alive = false
		died.emit()
