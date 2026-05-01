extends StaticBody2D

var start_y
var time = 0.0
@export var height = 100
@export var speed = 3.0

func _ready():
	start_y = position.y

func _process(delta):
	time += delta
	position.y = start_y + sin(time * speed) * height
