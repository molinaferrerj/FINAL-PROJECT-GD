extends Area2D

@export var speed = 150
@export var direction = Vector2.LEFT

func _process(delta):
	position += direction * speed * delta

func _on_obstacle_body_entered(body):
	if body.name == "Player":
		get_tree().change_scene_to_file("res://game_over.tscn")
