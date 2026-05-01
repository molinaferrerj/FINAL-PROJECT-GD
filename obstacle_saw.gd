extends StaticBody2D

@export var speed = 150
@export var distance = 200

var start_position
var moving_right = true

func _ready():
	start_position = position

func _process(delta):
	if moving_right:
		position.x += speed * delta
	else:
		position.x -= speed * delta

	if position.x > start_position.x + distance:
		moving_right = false

	if position.x < start_position.x - distance:
		moving_right = true
