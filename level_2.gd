extends Node2D


func _on_bomb_active_body_entered(body):
	if body.name == "Player":
		get_tree().change_scene_to_file("res://game_over.tscn")

	if body.name == "Ground":
		$BombActive.queue_free()


func _on_bomb_active2_body_entered(body):
	if body.name == "Player":
		get_tree().change_scene_to_file("res://game_over.tscn")

	if body.name == "Ground":
		$BombActive2.queue_free()


func _on_bomb_active3_body_entered(body):
	if body.name == "Player":
		get_tree().change_scene_to_file("res://game_over.tscn")

	if body.name == "Ground":
		$BombActive3.queue_free()


func _on_bomb_active4_body_entered(body):
	if body.name == "Player":
		get_tree().change_scene_to_file("res://game_over.tscn")

	if body.name == "Ground":
		$BombActive4.queue_free()


func _on_bomb_active_2_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		get_tree().change_scene_to_file("res://game_over.tscn")

	if body.name == "Ground":
		$BombActive2.queue_free()


func _on_bomb_active_3_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		get_tree().change_scene_to_file("res://game_over.tscn")

	if body.name == "Ground":
		$BombActive2.queue_free()
