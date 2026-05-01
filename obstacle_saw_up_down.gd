extends StaticBody2D

@export var speed = 150
@export var distance = 80

var start_y
var moving_down = true

func _ready():
	start_y = position.y

func _process(delta):
	if moving_down:
		position.y += speed * delta
	else:
		position.y -= speed * delta

	if position.y > start_y + distance:
		moving_down = false

	if position.y < start_y - distance:
		moving_down = true
