extends Area2D

@export var spring_power = -700

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "Player":
		body.velocity.y = spring_power
