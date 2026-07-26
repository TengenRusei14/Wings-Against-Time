extends Area2D

func _on_body_entered(body):
	if body.name == "Bird":
		get_tree().current_scene.show_game_over()
