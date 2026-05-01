extends CharacterBody2D

@export var speed = 350
@export var direction = 1
@export var jump_force = 450
@export var gravity = 1200
@export var fall_gravity = 2200

func _physics_process(delta):
	velocity.x = direction * speed

	if not is_on_floor():
		if velocity.y > 0:
			velocity.y += fall_gravity * delta
		else:
			velocity.y += gravity * delta

	if Input.is_key_pressed(KEY_SPACE) and is_on_floor():
		velocity.y = -jump_force

	move_and_slide()

	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)

		if collision.get_collider().name.begins_with("Obstacle"):
			get_tree().change_scene_to_file("res://game_over.tscn")
