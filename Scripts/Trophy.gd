extends Area2D

@export var Tutorial = false
@export var Ending = false 

@onready var Fade = $FadeRect

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" and !Tutorial:
		var FadeTweenOut = create_tween()
		FadeTweenOut.tween_property(Fade, "color", Color(0.0, 0.0, 0.0, 1.0), .25)
		FadeTweenOut.play()
		await FadeTweenOut.finished
		await get_tree().create_timer(.2).timeout
		get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
		Engine.max_fps = false
	if body.name == "Player" and Tutorial:
		var FadeTweenOut = create_tween()
		FadeTweenOut.tween_property(Fade, "color", Color(0.0, 0.0, 0.0, 1.0), .25)
		FadeTweenOut.play()
		await FadeTweenOut.finished
		await get_tree().create_timer(.2).timeout
		get_tree().change_scene_to_file("res://Scenes/Dialouge.tscn")
		Engine.max_fps = false
	elif  body.name == "Player" and Ending:
		var FadeTweenOut = create_tween()
		FadeTweenOut.tween_property(Fade, "color", Color(0.0, 0.0, 0.0, 1.0), .25)
		FadeTweenOut.play()
		await FadeTweenOut.finished
		await get_tree().create_timer(.2).timeout
		get_tree().change_scene_to_file("res://Scenes/Dialouge2.tscn")
		Engine.max_fps = false
