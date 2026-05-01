extends Area2D

@export var fall_speed = 350
@export var start_distance = 110

var falling = false

func _process(delta):
	var player = get_node("../Player")

	if not falling and player.position.x > position.x - start_distance:
		falling = true

	if falling:
		position.y += fall_speed * delta
