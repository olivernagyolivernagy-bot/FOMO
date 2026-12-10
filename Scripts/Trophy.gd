extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		await get_tree().create_timer(.5).timeout
		get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
		Engine.max_fps = false
