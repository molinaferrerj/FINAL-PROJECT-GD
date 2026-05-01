extends Node2D

signal hit_player
signal passed

var speed = 280
var color = 0
var scored = false

func _ready():
	var textures = [
		preload("res://kenney_new-platformer-pack-1.1 (1)/Sprites/Tiles/Default/block_green.png"),
		preload("res://kenney_new-platformer-pack-1.1 (1)/Sprites/Tiles/Default/block_blue.png"),
		preload("res://kenney_new-platformer-pack-1.1 (1)/Sprites/Tiles/Default/block_red.png")
	]
	$TopPipe/Sprite2D.texture = textures[color]
	$BottomPipe/Sprite2D.texture = textures[color]

func _process(delta):
	position.x -= speed * delta

	if not scored and position.x < 200:
		scored = true
		passed.emit()

	if position.x < -200:
		queue_free()

func _on_top_body_entered(body):
	if body.name == "Bird":
		hit_player.emit()

func _on_bottom_body_entered(body):
	if body.name == "Bird":
		hit_player.emit()
